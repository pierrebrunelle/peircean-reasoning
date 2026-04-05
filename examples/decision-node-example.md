# Worked Example: Choosing a Caching Strategy

A web application's API response times have degraded from ~50ms to ~400ms after adding a new data aggregation endpoint. The team needs to decide how to fix it.

---

## Phase 1: Abduction

**Observe (Doubt):**
The `/analytics/summary` endpoint, which joins data across 3 tables, responds in ~400ms. All other endpoints remain at ~50ms. The anomaly is isolated to this aggregation query.

**Abduce:**
The simplest explanation: the multi-table join executes on every request with no caching, and the query plan is O(n) on the largest table (~2M rows). No assumption about infrastructure failure is needed.

**Pragmatic Maxim:**
If the hypothesis is correct, caching the aggregation result should restore sub-100ms responses. The observable habit: introduce a cache layer for expensive computed results.

---

## Phase 2: Decision Node

**DN-1: Analytics_Cache_Strategy**

| | E1: Read-heavy traffic (95% reads) | E2: Mixed traffic (60/40 read/write) |
|---|---|---|
| **A1: In-memory cache (LRU, 60s TTL)** | ~5ms reads, stale up to 60s, zero infra | ~5ms reads, stale up to 60s, zero infra |
| **A2: Redis cache with invalidation** | ~15ms reads, near-real-time freshness, Redis dependency | ~15ms reads, fresh on write, Redis dependency |
| **A3: Materialized view in DB** | ~20ms reads, refresh lag, no app-layer change | ~20ms reads, refresh lag, DB load on refresh |

**Payoffs:**
- Current traffic pattern is E1 (read-heavy). Analytics data tolerates 60s staleness per product requirements.
- A1 maximizes EU: lowest latency, zero new infrastructure, acceptable staleness, simplest to implement and revert.

---

## Phase 3: Inversion

**Falsify A1 if:**
1. Traffic shifts to E2 (write-heavy) AND freshness requirements tighten below 60s — staleness becomes a user-facing bug.
2. The application scales to multiple server instances — each has its own LRU, causing inconsistent responses across nodes.

**Tail Risk:**
Worst case: users see 60-second-stale analytics. This is not ruin — analytics are advisory, not transactional. No data loss, no corruption, fully reversible by removing the cache.

---

## Phase 4: Execution and In-Action Reflection

**Ground:**
- Confirmed: product spec allows 60s staleness for analytics. Checked with PM.
- Confirmed: single-server deployment (no multi-node inconsistency risk today).
- Confirmed: no existing caching middleware in the codebase that this would conflict with.

**Bad Lot (ABD2):**
A1 is objectively satisfactory — it directly addresses the root cause (repeated expensive query) with minimal complexity. It is not just "least bad"; it is the proportional response.

**Execute:**
Implemented `functools.lru_cache` with `maxsize=128` on the aggregation function, with a 60s TTL wrapper. Added a cache-hit header for observability.

**Circuit Breaker:**
After deployment, monitored for 24 hours:
- P95 latency dropped from 390ms to 8ms. Within expectations.
- Cache hit rate: 94%. Consistent with read-heavy traffic assumption.
- No divergence detected. Execution continues.

---

## Phase 5: Post-Mortem

**Delta:**
Predicted: sub-100ms. Actual: 8ms P95. Outcome exceeded prediction — the cache is more effective than estimated because the same aggregation is requested by multiple dashboard widgets within the TTL window.

**Bayesian Update:**
Prior: "caching saves one redundant query per request." Updated: shared caches across concurrent consumers multiply the benefit. For future DNs involving caching, estimate impact per *unique query pattern* rather than per *endpoint*.
