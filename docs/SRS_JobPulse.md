# Software Requirements Specification

## JobPulse — Job Alert Aggregation Platform

| | |
|---|---|
| **Version** | 1.0 |
| **Date** | 13 August 2026 |
| **Author** | Aadarsh Gupta |
| **Repository** | [github.com/Aadarsh-gupta0/JobPulse](https://github.com/Aadarsh-gupta0/JobPulse) |
| **Standard** | Structured after IEEE Std 830-1998 |
| **Companion to** | `AadarshGupta_SWE_Resume.pdf` |

---

## Table of Contents

1. [Introduction](#1-introduction)
2. [Overall Description](#2-overall-description)
3. [Specific Requirements](#3-specific-requirements)
4. [Data Requirements](#4-data-requirements)
5. [Verification and Traceability](#5-verification-and-traceability)
6. [Known Gaps and Future Requirements](#6-known-gaps-and-future-requirements)
7. [Appendices](#7-appendices)

---

## 1. Introduction

### 1.1 Purpose

This document specifies the functional and non-functional requirements for **JobPulse**, a
system that aggregates job and internship listings from public job boards, scores them
against declared interest profiles, and delivers matches to an iOS client as grouped push
notifications.

The intended audience is engineers implementing or reviewing the system, and reviewers
assessing the author's requirements-engineering work.

> ### Implementation status
>
> The backend and iOS client are written and run locally. **Nothing is deployed to
> production, and there are no production users, so this document contains no usage or
> performance telemetry** — only the budgets and guarantees the design commits to. Push
> delivery additionally requires an Apple Developer account; every other capability (feed,
> grouping, detail, saved) works without one. Development is ongoing.

### 1.2 Scope

JobPulse consists of three deployable parts:

| Component | Responsibility |
|---|---|
| **Ingestion & scoring backend** (Python) | Scrape sources, normalise, deduplicate, score against profiles, persist |
| **REST API** (FastAPI) | Serve the feed, job details, saved state, and device settings |
| **iOS client** (SwiftUI, iOS 17+) | Browse the feed, receive and group push notifications, save roles |

**In scope:** listing ingestion from documented public APIs and feeds; content-based
deduplication; explainable interest matching; APNs delivery with per-company grouping;
per-device notification preferences; a native browsing client.

**Out of scope for v1.0:** user accounts and authentication across devices; in-app
application submission; resume parsing or match scoring against a resume; recruiter-side
functionality; Android client; web client.

**Benefits.** The system exists to solve a specific delivery problem: the same opening
listed on three boards should interrupt the user *once*, and five openings at one employer
should arrive as one collapsible stack rather than five separate buzzes.

### 1.3 Definitions, Acronyms and Abbreviations

| Term | Definition |
|---|---|
| **APNs** | Apple Push Notification service |
| **Fingerprint** | SHA-256 content hash identifying a logically distinct job posting |
| **Interest profile** | A named set of weighted terms, anchor terms and hard negatives (e.g. *Flutter*, *UI/UX*, *Product Design*) |
| **Anchor gate** | A precondition term that must be present for a profile to score at all |
| **Hard negative** | A term that disqualifies (in the title) or dampens (elsewhere) a match |
| **Match threshold** | Minimum score for a job to appear in the feed (0.35) |
| **Notify threshold** | Minimum score for a job to generate a push (0.55, per-device adjustable) |
| **Pass** | One complete execution of the ingestion pipeline across all enabled sources |
| **`thread-id`** | APNs field causing iOS to collapse notifications sharing a value into one stack |
| **`collapse-id`** | APNs field causing a new notification to replace a prior one with the same value |
| **PoliteClient** | Shared HTTP client enforcing per-host pacing, backoff and robots.txt checks |

### 1.4 References

1. IEEE Std 830-1998, *Recommended Practice for Software Requirements Specifications*.
2. Apple Developer Documentation — *Sending notification requests to APNs*; *UNNotificationServiceExtension*; *Observation* framework.
3. `docs/ARCHITECTURE.md` in the JobPulse repository — design rationale.
4. `docs/SETUP.md` in the JobPulse repository — deployment procedure.
5. Public source documentation: RemoteOK, Arbeitnow, Himalayas, We Work Remotely, Greenhouse Job Board API, Lever Postings API, Algolia HN Search API.

### 1.5 Overview

Section 2 describes the product context and the constraints it operates under. Section 3
states testable requirements, identified `FR-n` (functional) and `NFR-n` (non-functional).
Section 4 specifies the data model. Section 5 maps requirements to verification. Section 6
records known gaps honestly rather than omitting them.

---

## 2. Overall Description

### 2.1 Product Perspective

JobPulse is a self-contained system with no dependency on a proprietary backend service. It
consumes third-party public APIs and feeds, and depends on APNs for delivery.

```
┌──────────────┐   scrape    ┌──────────────┐   score    ┌──────────────┐
│ 8 job boards │ ──────────▶ │  normalise   │ ─────────▶ │   matching   │
│ (JSON / RSS) │             │  + dedupe    │            │  3 profiles  │
└──────────────┘             └──────────────┘            └──────┬───────┘
                                                                │
                              ┌─────────────────────────────────┤
                              ▼                                 ▼
                       ┌─────────────┐                  ┌──────────────┐
                       │  REST feed  │                  │  APNs push   │
                       │  (FastAPI)  │                  │  thread-id = │
                       └──────┬──────┘                  │   company    │
                              │                         └──────┬───────┘
                              ▼                                ▼
                       ┌────────────────────────────────────────────┐
                       │        SwiftUI app (iOS 17+)               │
                       │  Home · Incoming stacks · Detail · Saved   │
                       └────────────────────────────────────────────┘
```

**Pipeline stages:** `scrape → normalise → dedupe → score → store → notify`

### 2.2 Product Functions

| # | Function |
|---|---|
| F1 | Ingest listings concurrently from enabled sources |
| F2 | Normalise heterogeneous payloads into a common job record |
| F3 | Deduplicate across sources on content, not URL |
| F4 | Score each job against each interest profile, retaining the evidence |
| F5 | Persist jobs, companies, matches and run outcomes |
| F6 | Serve a filterable, searchable feed over REST |
| F7 | Deliver push notifications grouped by company, at most once per device per job |
| F8 | Let a device configure profiles, notify threshold and quiet hours |
| F9 | Let a user save and unsave roles, with optimistic local feedback |

### 2.3 User Characteristics

A single primary class: **an individual job seeker** in Flutter development, UI/UX or
product design. Assumed to own an iOS 17+ device, to be comfortable granting notification
permission, and to be intolerant of notification noise — the system is judged on whether
they leave notifications *on*.

A secondary class, **the operator**, runs the ingestion backend. Assumed to be technically
capable (CLI, `.env` configuration, optional Apple Developer account for push).

### 2.4 Constraints

| ID | Constraint |
|---|---|
| C-1 | Push notifications require an Apple Developer account. All other functionality must work without one. |
| C-2 | Third-party sources may change payload shape without notice. |
| C-3 | Sources must be accessed within their terms; requests are rate-paced and robots.txt is respected. |
| C-4 | iOS enforces a hard memory ceiling on notification service extensions. |
| C-5 | The client targets iOS 17+ and uses the `@Observable` macro; it must not rely on `didSet` on tracked properties. |
| C-6 | Ingestion runs as a batch pass, not a streaming subscription. Latency is bounded by pass frequency. |

### 2.5 Assumptions and Dependencies

- Sources continue to expose documented public APIs or feeds.
- The device clock and timezone are accurate enough to evaluate quiet hours.
- SQLite is sufficient at single-user scale; the schema does not preclude migration.
- The Internshala HTML scraper is **disabled by default** and only runs if explicitly added
  to `JOBPULSE_ENABLED_SCRAPERS`, because it is an HTML scrape rather than a documented API.

---

## 3. Specific Requirements

### 3.1 External Interface Requirements

#### 3.1.1 User interfaces

| Screen | Requirement |
|---|---|
| **Home** | Chronological feed of matched jobs; filter and search; cards compress and dim approaching the viewport edge |
| **Incoming** | Matches grouped into per-company stacks, collapsed by default, expandable in place |
| **Detail** | Full posting, company block, and a *"Why you're seeing this"* block naming the terms that produced the match |
| **Saved** | Saved roles, with swipe-to-unsave |
| **Settings** | Profile subscriptions, notify threshold, quiet hours |

#### 3.1.2 Software interfaces

| Source | Access | Notes |
|---|---|---|
| RemoteOK | Public JSON API | Remote roles |
| Arbeitnow | Public JSON API | EU-heavy, paginated |
| Himalayas | Public JSON API | Remote roles |
| We Work Remotely | RSS | Design / programming / product feeds |
| Hacker News "Who is hiring" | Algolia API | Parses the `Company \| Role \| Location` convention |
| Greenhouse | Official board API | Per-company; configured in `.env` |
| Lever | Official board API | Per-company; configured in `.env` |
| Internshala | HTML scrape | **Off by default** |

**Outbound:** APNs over HTTP/2 for delivery.

#### 3.1.3 Communication interfaces

REST over HTTP, JSON payloads. The API serves an OpenAPI document at `/docs`. Default base
URL `http://127.0.0.1:8000`, overridden per client by `JOBPULSE_API_BASE_URL`.

---

### 3.2 Functional Requirements

#### 3.2.1 Ingestion

| ID | Requirement |
|---|---|
| **FR-1** | The system shall execute all enabled sources concurrently within a single pass using `asyncio.gather`. |
| **FR-2** | All outbound requests shall pass through a shared client enforcing **per-host** request pacing, so concurrency across sources never becomes hammering of one source. |
| **FR-3** | The client shall retry failed requests with exponential backoff, and shall check robots.txt before scraping. |
| **FR-4** | A source raising an exception shall be caught, recorded in `scrape_runs`, and the pass shall continue. One broken board must not cost the user the other seven. |
| **FR-5** | Each source shall implement `parse()` as a **pure function** from payload to `[RawJob]`, separate from `fetch()`, which performs network I/O. |
| **FR-6** | Parsers shall be lenient: a malformed row is skipped, not fatal. |
| **FR-7** | Parsers shall **not** filter for relevance. Relevance is the scoring stage's responsibility. |
| **FR-8** | Sources shall be enabled or disabled via the `JOBPULSE_ENABLED_SCRAPERS` environment variable. |

#### 3.2.2 Normalisation and deduplication

| ID | Requirement |
|---|---|
| **FR-9** | The system shall normalise every source payload into a common job record before deduplication. |
| **FR-10** | The system shall compute a fingerprint as `sha256(slug(company) ǀ normalised(title) ǀ slug(location))`. Deduplication shall be on this fingerprint, **not** on URL, because each board issues its own URL for the same opening. |
| **FR-11** | Title normalisation shall strip board-specific decoration — including but not limited to `"- Remote"`, `"(Full-time)"`, `"m/f/d"` — before hashing. |
| **FR-12** | Deduplication shall occur **before** scoring. |
| **FR-13** | On collision, the system shall merge field by field, preferring the richer value: a longer description replaces a thinner one, a salary fills a blank, and **no known value is ever overwritten with a less complete one**. |

#### 3.2.3 Scoring

| ID | Requirement |
|---|---|
| **FR-14** | Each interest profile shall be defined as a set of weighted terms, anchor terms and hard negatives. |
| **FR-15** | Score shall be computed as `Σ(term.weight × best_field_weight) × penalty / saturation`. |
| **FR-16** | Field weights shall be `title 3.0`, `tags 1.6`, `description 1.0`, `company 0.4`. A term shall count **once**, at the best field in which it appears. |
| **FR-17** | A profile shall score only if its **anchor gate** is satisfied — the posting must be in the right universe at all. Without this, any backend role mentioning Firebase scores as Flutter. |
| **FR-18** | A hard negative appearing in the **title** shall disqualify the match outright. Appearing elsewhere it shall dampen the score by ×0.45 — because a genuine Product Designer posting legitimately mentions working with a PM. |
| **FR-19** | Only the first **2500 characters** of a description shall be scored, since company boilerplate drifts to the bottom of long posts. |
| **FR-20** | The system shall persist, on each match row, the **exact terms the job hit**. |
| **FR-21** | A job shall appear in the feed if its score ≥ `match_threshold` (default 0.35). |
| **FR-22** | A job shall be eligible for push if its score ≥ `notify_threshold` (default 0.55), adjustable per device. |
| **FR-23** | Scoring shall produce one row per `(job, profile)` pair — one posting can legitimately be both a UI/UX and a Product Design match. |

#### 3.2.4 Notification delivery

| ID | Requirement |
|---|---|
| **FR-24** | The APNs payload `thread-id` shall be set to `company-<slug>`, so iOS collapses roles at one employer into a single stack. |
| **FR-25** | `apns-collapse-id` shall be **per job**, so re-sending a job replaces its alert rather than adding another. |
| **FR-26** | `relevance-score` shall carry the match score, so iOS leads a summarised stack with the strongest match. |
| **FR-27** | `mutable-content` shall be set, so the notification service extension can substitute the company logo before the banner draws. |
| **FR-28** | The system shall enforce a per-run cap `max_pushes_per_device_per_run`. |
| **FR-29** | The system shall evaluate quiet hours in the **device's own timezone**, not the server's. |
| **FR-30** | The `deliveries` table shall carry a unique constraint on `(device_id, job_id)`, guaranteeing a job is **never pushed to the same device twice, even across restarts**. |
| **FR-31** | The app's Incoming screen shall group by the same key as `thread-id`, so the lock screen and the in-app feed are the same object at two levels of zoom. |

#### 3.2.5 API and client

| ID | Requirement |
|---|---|
| **FR-32** | The API shall expose the matched feed with filter and search parameters, job detail, company detail, saved-state mutation, and device settings. |
| **FR-33** | The client shall apply saves **optimistically** — updating the card immediately and rolling back only if the server rejects — so swipe gestures feel instant. |
| **FR-34** | `PreferencesStore` shall persist settings to `UserDefaults` immediately and debounce a `PATCH` to the server by 600 ms. |
| **FR-35** | Because the Observation macro rewrites tracked stored properties into computed ones, stores shall **not** use `didSet`; views shall drive change via `onChange` handlers calling explicit methods. |
| **FR-36** | The detail screen shall render a *"Why you're seeing this"* block from the persisted match terms (FR-20). |
| **FR-37** | The CLI shall provide `seed`, `serve`, `ingest` and `match` subcommands; `ingest --no-notify` shall populate without sending pushes. |

---

### 3.3 Performance Requirements

> The figures below are **design budgets and guarantees, not measurements**. Nothing is
> deployed, so no number here is backed by production telemetry.

| ID | Requirement |
|---|---|
| **NFR-1** | A full ingestion pass across all enabled sources shall complete without any single host receiving requests faster than its configured pace. |
| **NFR-2** | Feed queries shall return within interactive latency at single-user scale (order 10³–10⁴ jobs). |
| **NFR-3** | Expanding or collapsing a notification stack shall animate a single interpolated value, preserving view identity so cards slide rather than cross-fade. |

### 3.4 Design Constraints

| ID | Constraint |
|---|---|
| **NFR-4** | `parse()` must remain pure and side-effect free, so each source's real payload shape can be recorded as a fixture and asserted against. |
| **NFR-5** | Every scraper shall have a recorded fixture in `tests/fixtures/`, so an upstream schema change **fails a test rather than silently emptying the feed**. |
| **NFR-6** | Sources accessed by HTML scraping shall be opt-in only and documented as the most fragile modules in the project. |

### 3.5 Software System Attributes

#### 3.5.1 Reliability

- **NFR-7** — Partial failure shall be the normal case: a pass with one failed source is a
  successful pass with a recorded failure, not an aborted run.
- **NFR-8** — Delivery de-duplication shall survive process restarts, enforced at the
  database level rather than in memory.

#### 3.5.2 Usability

- **NFR-9** — Every alert shall be explainable. *An alert the user cannot explain is an
  alert the user turns off.* Explainability is a reliability property of the product, not a
  cosmetic one.
- **NFR-10** — Notification volume shall be bounded by three independent mechanisms
  (per-run cap, quiet hours, delivery uniqueness), so no single failure produces a flood.

#### 3.5.3 Maintainability

- **NFR-11** — Scoring shall remain **rule-based and inspectable**, not statistical. Any
  score must be traceable to the terms that produced it.
- **NFR-12** — `companies` shall be modelled separately from `jobs`, so the company blurb,
  stats and links are shared across every role at that employer and `open_roles` is a count
  rather than a query.

#### 3.5.4 Security and privacy

- **NFR-13** — Per-company board credentials (Greenhouse, Lever) shall be supplied via
  `.env` and never committed.
- **NFR-14** — The system shall store no user credentials; a device is identified by its
  APNs device token alone.

#### 3.5.5 Portability

- **NFR-15** — The backend shall run on any POSIX host with Python 3 and shall not depend on
  macOS. Only the client build requires Xcode.

---

## 4. Data Requirements

### 4.1 Logical data model

| Entity | Purpose | Key fields |
|---|---|---|
| `companies` | One row per employer; shared across roles | `id`, `slug`, `name`, `industry`, `hq`, `size`, `founded`, `open_roles` |
| `jobs` | One row per **deduplicated** posting | `id`, `fingerprint`, `company_id`, `title`, `location`, `description`, `salary`, `url`, `source`, `posted_at`, `is_active` |
| `job_matches` | One row per `(job, profile)` | `job_id`, `profile`, `score`, `matched_terms` |
| `devices` | Registered clients | `id`, `apns_token`, `timezone`, `notify_threshold`, `quiet_hours` |
| `deliveries` | Push audit and de-duplication | `device_id`, `job_id`, `sent_at` — **UNIQUE(device_id, job_id)** |
| `saved_jobs` | User-saved roles | `device_id`, `job_id`, `saved_at` |
| `scrape_runs` | Per-source outcome per pass | `id`, `source`, `started_at`, `status`, `error`, `jobs_seen` |

### 4.2 Key integrity rules

1. `jobs.fingerprint` is unique — it *is* the deduplication mechanism (FR-10).
2. `deliveries` is unique on `(device_id, job_id)` — it *is* the at-most-once guarantee (FR-30).
3. `job_matches` is deliberately **not** unique on `job_id` — multi-profile matching is intended (FR-23).

---

## 5. Verification and Traceability

| Requirement group | Verification method |
|---|---|
| FR-1 – FR-8 (ingestion) | Fixture tests per source; fault injection confirming a raising source is recorded and the pass continues |
| FR-9 – FR-13 (dedupe) | Unit tests over crafted multi-board payloads for one logical opening; assertion that merge never degrades a populated field |
| FR-14 – FR-23 (scoring) | `python -m app.cli match "<title>" --description "<body>"` reproduces a score and prints the terms hit; regression cases for anchor gates and hard negatives |
| FR-24 – FR-31 (delivery) | Payload assertions on `thread-id`, `collapse-id`, `relevance-score`, `mutable-content`; DB-level test that a repeated push is rejected |
| FR-32 – FR-37 (API/client) | OpenAPI contract at `/docs`; manual verification of optimistic save and rollback |
| NFR-4, NFR-5 | Presence of a fixture per source; deliberate fixture mutation must fail the suite |

**Worked example of FR-20 verification:**

```
$ .venv/bin/python -m app.cli match "Flutter Developer Intern" \
    --description "Dart, Firebase, BLoC. A 6 month internship."
 1.000  flutter          Flutter, Dart, BLoC, Firebase
```

The score and the evidence are returned together — which is precisely the property FR-20
and NFR-9 require.

---

## 6. Known Gaps and Future Requirements

Recorded deliberately. A specification that omits its own gaps is less useful than one that
names them.

| ID | Gap | Proposed resolution |
|---|---|---|
| **G-1** | Company metadata (industry, HQ, size, founded) has no source populating it. Columns and UI exist and degrade to hiding empty rows. | An enrichment step, or a hand-maintained YAML. |
| **G-2** | Job expiry is not detected. `is_active` exists but nothing flips it when a posting disappears from its source. | A sweep marking jobs absent for *N* consecutive passes as inactive. |
| **G-3** | The feed paginates by offset. Correct at current scale, incorrect under heavy insert load. | A keyset cursor on `(posted_at, id)`. |
| **G-4** | The iOS app has no test target. The logic worth testing (scoring, dedupe) is server-side, but display helpers are untested. | Add a test target covering relative-date and salary formatting. |
| **G-5** | Notification effectiveness is unmeasured — no open or dismissal telemetry, and nothing is deployed to gather it from. | Instrument delivery outcomes to tune `notify_threshold` empirically rather than by feel. |

---

## 7. Appendices

### Appendix A — Configuration

| Variable | Purpose |
|---|---|
| `JOBPULSE_API_BASE_URL` | Client's API base; set to the host's LAN address for physical devices |
| `JOBPULSE_ENABLED_SCRAPERS` | Comma-separated enabled sources; Internshala must be added explicitly |
| Greenhouse / Lever board tokens | Per-company board identifiers, supplied via `.env` |

### Appendix B — Operational commands

```bash
# One-time setup
python3 -m venv .venv && .venv/bin/pip install -e ".[dev]"

# Seed sample data and serve
.venv/bin/python -m app.cli seed
.venv/bin/python -m app.cli serve --reload      # http://127.0.0.1:8000/docs

# Pull real listings without sending pushes
.venv/bin/python -m app.cli ingest --no-notify
```

### Appendix C — Requirements index

- **Functional:** FR-1 … FR-37
- **Non-functional:** NFR-1 … NFR-15
- **Constraints:** C-1 … C-6
- **Known gaps:** G-1 … G-5

---

*This SRS documents a personal project and is maintained alongside the implementation. Where
this document and `docs/ARCHITECTURE.md` differ in emphasis, ARCHITECTURE.md records the
reasoning and this document records the obligation.*
