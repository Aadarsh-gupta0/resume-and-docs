# Design Process Documentation

**Aadarsh Gupta** — Product Design, UI/UX & Brand Systems
Companion to `AadarshGupta_Design_Resume.pdf`
Compiled 13 August 2026

---

## How to read this document

A resume asserts. This document shows the work behind each assertion — the research that
produced a decision, the flows that structure a product, the systems that keep it
consistent, and the places where something went wrong and what I did about it.

Four projects are documented — three self-directed, one in industry:

| Project | Discipline | Why it is here |
|---|---|---|
| [OMFED Cow Ghee 500 ml](#1-omfed-cow-ghee-500-ml) | Packaging, brand system, field research | Real client brief, real shoppers, a finding that reframed the project |
| [Career Discovery Platform](#2-career-discovery-platform) | Mobile product design, design system | Full specification: personas → IA → flows → tokens → components |
| [JobPulse iOS](#3-jobpulse--ios-interface--notification-design) | Interface & interaction design | Notification behaviour designed as the product, not decoration |
| [To-Let Globe](#4-to-let-globe--property-rental-marketplace) | Industry UI/UX internship | The one where I did not control the brief |

Section 5 collects [challenges and how I tackled them](#5-challenges-and-how-i-tackled-them).
Section 6 states [what is unfinished](#6-what-is-unfinished) — deliberately, because a
portfolio that only shows resolved work is not showing the process.

---

## 1. OMFED Cow Ghee 500 ml

**Client** OMFED — Odisha State Cooperative Milk Producers' Federation Ltd.
**Programme** Mission OMFED, Odisha Design Council · Odisha Design Week
**Role** Research, packaging design, art direction, visual system
**Tools** Figma, Illustrator, Photoshop, Blender
**Duration** Four-week branding and packaging workshop

> **The one-line version:** Odisha's state dairy sells ghee at a premium price in a pack
> that reads like a value brand. I redesigned the container, not the graphics.

### 1.1 The brief and its constraints

OMFED sells cow ghee across **thirteen formats**, from a 15 ml sachet to a 15 L tin. I was
given one — the 500 ml. Three constraints could not be designed around:

| Constraint | What it forces |
|---|---|
| **Thumbnail** | Sold on Swiggy Instamart and Blinkit. The pack is judged at roughly 200 px before anyone holds it. |
| **Bilingual** | English and Odia together. Script parity is a layout constraint, not decoration. |
| **Scale** | Whatever I drew had to hold from a 15 ml sachet to a 15 L tin. |

### 1.2 Process

```mermaid
flowchart LR
    A[Context<br/>13-format family] --> B[Research<br/>survey + aisle]
    B --> C[Audit<br/>own pack + 11 competitors]
    C --> D{The pivot}
    D --> E[Problem<br/>statement]
    E --> F[Direction<br/>palette + type]
    F --> G[Form derivation<br/>diya + temple]
    G --> H[Review<br/>MIT Institute of Design]
    H --> I[Three concepts<br/>ranked]
    I --> J[Applied identity]
```

### 1.3 Research — two tracks that disagreed usefully

**Track 1 — Questionnaire, 40 respondents.** Mostly students and working professionals in
the 18–24 and 25–34 bands. Over half cook with ghee daily.

**Track 2 — Intercept interviews.** I stood in Bhubaneswar supermarkets and asked shoppers
why they had picked the ghee already in their basket.

Key quantitative findings:

| Question | Result |
|---|---|
| What decides the purchase | **Quality and purity 67.5%**, taste 46%, brand/health belief 23% |
| Packaging preferred | Glass jar 43%, tin 30%, plastic jar 17.5% |
| Complaints | Greasy lid 40%, leakage 32.5%, no issues 22.5% |
| Asked for | Eco-friendly material 65%, spill-proof 55% |
| Brand actually in the kitchen | Homemade 25%, **Amul 25%**, local dairy 12%, **OMFED 2.5%** |

Three shopper profiles came out of the aisle interviews:

- **The pooja buyer** — a homemaker buying ghee for ritual use, not eating. Wants it cheap
  precisely because it is offered rather than consumed.
- **The nutrition buyer** — 25–30, health-aware. Buys Govardhan because it meets a
  nutritional need.
- **The trust buyer** — around 45. Buys Amul because Amul is the brand he trusts. The brand
  name is the entire decision.

> ⚠️ **Integrity note.** Every percentage above was transcribed from handwritten worksheets
> and has not yet been checked back against the original sheets. I have kept the figures
> visible and labelled rather than rounding them away. This caveat also ships on the public
> case-study page.

### 1.4 The pivot

> *"Overvalued. There is a better option at that price."*
> — a shopper in Bhubaneswar, asked why he buys Govardhan rather than OMFED

That sentence reframed the project. OMFED sits in **neither the premium nor the affordable
segment**, so it is chosen by neither. No amount of graphic tidying fixes a pack that has
been priced into a gap. This is the moment the work stopped being a relabelling exercise.

### 1.5 Audit — counting what the pack asks a shopper to process

I counted **eleven elements competing on one front panel**: a purity roundel, a 100% Veg
mark, the navy hexagonal wordmark, a "Milk of Odisha" descriptor, GHEE in crimson caps, net
content, a clay matka illustration, vertical Odia script, "Graded at own laboratory", the
AGMARK seal, and a yellow-green polygon background.

**Counting them is the argument.** A shopper resolving a pack in under a second can hold
maybe three.

**The 200 px test.** I built an interactive slider comparing OMFED against Aashirvaad
Svasti — chosen because the audit rates it the strongest pack in the set, which makes it
the fair comparison rather than a straw man. Aashirvaad carries four elements and one
emotion, so at thumbnail it still resolves into a shape, a colour and a word. OMFED carries
eleven, and the polygon background collapses into noise well before the type does.

**Shelf audit, 11 packs.** I photographed the ghee fixture in Bhubaneswar retail and
recorded what each pack was doing and what it cost. Four category-wide failures emerged:

1. Illustration used as filler rather than as a hero device.
2. Yellow is the unowned default across five brands — nobody has taken it, so nobody
   benefits from it.
3. Unverifiable claims, in a category where purity ranks first.
4. Amul's own five sub-lines share no grid.

**And the unsolved problem:** every pack in the category treats a container problem as a
graphics problem. Not one addresses the greasy lid, the leakage, the scooping, or the
product stranded inside — which is exactly what the survey complained about.

**A finding, not a typo.** The pack roundel says the brand has been going since 1980. The
brand's own Instagram says 1981. Public records say 1985. A cooperative selling trust
cannot print three different founding years and expect the fourth claim on the panel to be
believed. I deliberately did not pick one.

### 1.6 Problem statement

> Households in Odisha buying ghee for daily cooking, ritual use or nutrition need to know
> at a glance what they are paying for — because purity is the first purchase driver at
> 67.5% — but OMFED's pack proves nothing, so it reads cheaper than its price and is chosen
> by neither the premium nor the value buyer.

*Draft. This wording is mine and has not been signed off.*

### 1.7 Direction

The category defaults to yellow and nobody owns it. Forest green with cream is available,
reads as food rather than as plastic, and lets one gold rule do the work that eleven
elements were doing before.

| Token | Hex | Meaning |
|---|---|---|
| Warm cream | `#F6F1E6` | Purity |
| Golden yellow | `#DBA32A` | Ghee |
| Deep mustard | `#C4831F` | Richness |
| Earth brown | `#8B5E34` | Farm |
| Forest green | `#3E6A47` | Freshness |
| Off white | `#FFF9EF` | Wholeness |

**Type:** Cormorant Garamond for display and headlines; Inter at 400 and 500 only.
**Rule:** gold is a rule and a mark colour. It never carries text anywhere in the system,
because it does not hold contrast against cream or green.

Eleven brand boards fixed keywords, emotional direction, Odisha culture, ingredient and
packaging inspiration, materials, colour, textures, typography, application and the design
statement — **before any pack drawing started.**

### 1.8 Form derivation — heritage as structure, not surface

I did not want a heritage motif printed onto a generic container. I wanted the heritage to
be structural.

**The diya.** A terracotta lamp is in every Odia home at Kartik Purnima, at Diwali and at
daily puja. It is also, structurally, exactly the object I needed:

| Source feature | Becomes |
|---|---|
| Bowl | The wide scoop mouth |
| Lip | The controlled pour spout |
| Stepped foot | The label registration line |

**Temple architecture.** The stepped mouldings of Odia temples give the grip profile. Same
logic: a form that is recognisably local because of *how it is shaped*, not because of what
is printed on it.

### 1.9 Review — 16 July 2026

The workshop group sat with **Samson Mathai of the MIT Institute of Design**, first for a
session on packaging fundamentals and then for a review of what we had drawn. I held my
form sheet up to the camera and talked through it.

Four parts of that session are load-bearing in the rest of the project:

1. **Rigid to flexible** — framed as the direction the category is already moving. That is
   precisely the jar/tube/pouch question, and it is why the tube is not a novelty here.
2. **Packaging criteria** — appearance, protection, function, cost, disposability. My
   concept comparison is scored on function and disposability rather than on looks.
3. **Stages** — a 500 ml pack is a primary pack inside a secondary carton inside a master
   case. Anything I drew had to survive being *stacked*, not just photographed.
4. **Plastics by recycling number** — the reason the tube's recyclability claim is written
   as conditional on a mono-material HDPE specification instead of claimed outright.

*This is a summary, not a transcript. The teaching material is Samson Mathai's and the MIT
Institute of Design's and is not reproduced.*

### 1.10 Three concepts, ranked — including the one I would not ship

| | Concept | Answers | Left open |
|---|---|---|---|
| **01** | **Wide-mouth jar** — *recommended* | Greasy lid, hard to scoop, hard to hold | Two closures = two seal points; compound curvature complicates labelling |
| **02** | **Inverted squeeze tube** — second | Greasy lid, leakage, scooping, wasted product | Recyclability holds only if specified mono-material HDPE; tip needs widening |
| **03** | **Stand-up pouch** — third | Eco material, spill-proof, resealable | *Cannot be scooped* — and scooping was explicitly asked for |

**The pain-point matrix:**

| Pain point | 01 Jar | 02 Tube | 03 Pouch |
|---|---|---|---|
| Greasy lid (40%) | Solves | Solves | — |
| Leakage (32.5%) | Open — two seal points | Solves | Solves |
| Hard to scoop | Solves | Solves | **Does not** |
| Hard to hold | Solves | — | — |
| Product left inside | — | Solves | — |
| Eco-friendly material (65% asked) | — | Open — needs mono-material HDPE | Solves |

**The deliberate contradiction.** On the six complaints alone the tube scores higher — four
outright, a fifth once the material spec is settled. The jar takes three. *And I still
ranked the jar first.*

Two inputs the table does not measure decide it:

1. Every format people named as preferred was a jar or a tin — glass jar 43%, tin 30%,
   plastic jar 17.5%.
2. A jar goes on being useful once empty, which answers the 65% who asked for less material
   through **reuse** rather than through a thinner laminate.

Rather than quietly re-score the table to agree with the ranking, I published the
disagreement and the reasoning. A shortlist without a loser is not a shortlist, and a
matrix silently edited to match its own conclusion is not evidence.

### 1.11 Applied identity

Deep forest green body, cream panel, a single gold rule. **The existing navy hexagon
stays** — throwing away the one asset with shelf recognition in order to win a redesign is
vanity. Odia line-art of churning and temple silhouettes runs along the base. The cap reads
*easy scoop opening*; the spout closure reads *pour control*. Both say what the part does.

**The differentiating move.** Purity is the top purchase driver at 67.5%, and not one pack
in the competitor set substantiates it. So the pack **publishes its sourcing**: the dairies
the milk comes from, each with its FSSAI licence number, printed on-pack and checkable by
anyone who cares to.

It is the one claim on the panel a shopper can verify without trusting the brand, and it
costs nothing but the willingness to be specific.

Verified so far: Cuttack `12021999000048`, Sambalpur `10019032000373`, Balasore
`10013032000154`. **Three licences, not a full list** — the sourcing panel cannot go to
print until every entry is confirmed, which is the whole point of the idea.

> ⚠️ Every final mockup is a **concept visualisation, generated with AI, and captioned as
> such**. Label copy in them is scrambled — misspelled nutrition terms, invented licence
> numbers, wrong district spellings. They show the intended look, not artwork anyone could
> print.

### 1.12 The case-study site

I built the case study as a single static page — no framework, no CSS library, no build
step to view it.

- **Lighthouse 100** on performance, accessibility, best practices and SEO (mobile and
  desktop presets)
- **LCP 1.7 s · CLS 0 · TBT 0 ms**
- Verified with JavaScript disabled, at a 390 px viewport, and under
  `prefers-reduced-motion: reduce`
- Self-hosted Cormorant Garamond + Inter, latin subsets; AVIF/WebP/JPEG derivatives
  generated from originals; nothing fetched from a third party at runtime

Four interactions, each making an argument the reader could otherwise skip past — and three
of the four work with **no JavaScript at all**:

| Interaction | Needs JS? |
|---|---|
| Eleven-element teardown | No — CSS `:hover` / `:focus-visible` |
| Current vs proposed toggle | No — radio inputs and `:checked` |
| Concept vs pain-point matrix | No — a real `<table>`; JS only isolates a column |
| The 200 px test | Yes, for the slider |

With JS off, the 200 px test renders both packs at 200 px and hides the slider — which is
the state that carries the argument anyway.

---

## 2. Career Discovery Platform

**Type** Student-first career discovery platform — internships, startup hiring, research
opportunities
**Role** Product design, design system, specification
**Stack** Figma · Flutter, Dart, Riverpod, Material 3 · Flask REST API
**Deliverable** A 14-document product specification, built against

### 2.1 Problem

Students miss early-career opportunities because openings are scattered across company
career pages, startup sites, LinkedIn, Unstop, research portals and fragmented job boards.
The fragmentation costs students time and costs resource-constrained startups reach.

**Core values, and their engineering consequences** — the values are not decoration; each
one dictates architecture:

| Value | Engineering implication |
|---|---|
| Fast | Aggressive caching, lightweight Flutter UI |
| Trustworthy | Rigorous backend data validation — no fake jobs, no spam |
| Accessible | Strict WCAG adherence in frontend components |
| Transparent | Clear application requirements surfaced, not buried |

### 2.2 Personas

| Persona | Age | Pain | Primary usage |
|---|---|---|---|
| **The Explorer** — undergraduate | 18–21 | Overwhelmed by portals; relies on word-of-mouth | Daily unified feed, mobile, between classes |
| **The Job Hunter** — fresh graduate | 21–24 | Tired of ATS black holes; wants founder access | Startup hiring; heavy cold-email use |
| **The Researcher** — postgraduate | 22–26 | Academic openings buried in outdated university sites | Niche filtering in research section |

### 2.3 User flow

Designed so a user goes from opening the app to a relevant opportunity in **under three
taps**.

```mermaid
stateDiagram-v2
    [*] --> Splash
    Splash --> Authentication : First time
    Splash --> HomeFeed : Returning user

    state Authentication {
        Login --> Onboarding
        Onboarding --> SetPreferences
    }
    SetPreferences --> HomeFeed

    state MainNavigation {
        HomeFeed --> JobDetails : Tap card
        Discover --> SearchResults : Query / filter
        SearchResults --> JobDetails : Tap card
        Notifications --> JobDetails : Tap alert
    }

    state JobAction {
        JobDetails --> ExternalApplication : Apply now
        JobDetails --> GuidedColdEmail : Contact founder
        GuidedColdEmail --> CopyToClipboard
    }

    ExternalApplication --> HomeFeed
    CopyToClipboard --> HomeFeed
```

**Flow breakdown**

1. **Onboarding** — minimal friction. OAuth sign-in → select interests → land on Home Feed.
2. **The discovery loop** — habit-forming. Open → unified feed (curated mix) → scroll
   horizontally for collections, vertically for chronological updates.
3. **The application action** — get to the actual application fast. Job details → concise
   extracted requirements → *Apply* → either redirect to external ATS, or open a cold-email
   template → copy → mail client.

### 2.4 Information architecture

A flat hierarchy on a five-tab bottom navigation. **Hard rule: a user is never more than
two back-taps from a root view.**

```mermaid
mindmap
  root((App Root))
    Home
      Unified Feed
      Curated Collections
      Quick Filters
    Discover
      Global Search
      Startup Roles
      Research Internships
      Corporate Internships
    Saved
      Bookmarked Roles
      Application Tracker
    Notifications
      New Matches
      Deadline Alerts
    Profile
      Preferences
      Cold Email Templates
      Settings
```

### 2.5 Design system

Aiming for a "premium startup" feel — reference points Linear, Stripe, Vercel. Material 3
used heavily, but **deliberately customised to remove the default Google/Android look**,
pushed towards a flatter, more refined aesthetic.

**Colour — neutral, dark-mode-first, deliberate accents**

| Token | Hex | Usage |
|---|---|---|
| Background | `#0D0E12` | Primary app background |
| Surface | `#16181D` | Cards, bottom sheets, app bars |
| Primary accent | `#5E6AD2` | Indigo. CTAs, active tabs |
| Success | `#2EA043` | Applied, active, verified |
| Warning | `#D29922` | Expiring soon, draft |
| Error | `#F85149` | Destructive actions |
| Text primary | `#FFFFFF` | Headings, body |
| Text secondary | `#8B949E` | Subtitles, metadata, timestamps |

**Type** — Inter or Outfit. Display bold with tight tracking; body regular at 1.5 line
height. Roboto avoided so the app does not read as stock Android.

**Spacing & borders** — 8 pt grid, margins at 16 or 24 pt. Cards 12–16 px radius; buttons
8 px (sharp, professional). **Elevation avoided**: surfaces are defined by subtle 1 px
borders (`#30363D`) rather than drop shadows, because heavy shadows read as cheap in dark
mode.

**Icons** — consistent outline set (Phosphor or Material Symbols Outlined). Filled variants
are used *only* for the active bottom-nav state. Mixing filled and outlined arbitrarily is
banned.

### 2.6 Component library

```mermaid
graph TD
    A[Global Theme] --> B[Atoms]
    A --> C[Molecules]
    A --> D[Organisms]
    B --> B1[Primary Button]
    B --> B2[Badge / Tag]
    B --> B3[Avatar]
    C --> C1[Job List Tile]
    C --> C2[Search Bar]
    C --> C3[Filter Chip Row]
    D --> D1[Unified Feed List]
    D --> D2[Job Details Bottom Sheet]
```

The core component is the **Opportunity Card**: company avatar, title, company, location,
stipend tag, save toggle, quick-apply CTA, timestamp.

- *Save* — toggles with a subtle haptic pop and a constrained snackbar; unsaved is an
  outline icon on transparent, saved is filled on subtle indigo.
- *Quick Apply* — default indigo → loading spinner inside the button → briefly green with a
  checkmark before redirect.

**A rule with teeth:** never hardcode colours or text styles inside business logic or
screen files. Always reference `Theme.of(context)`. This is what keeps the system
single-sourced rather than nominally documented and actually ignored.

### 2.7 Micro-interactions

1. **Button presses** scale to `0.95` on tap-down, back to `1.0` on release.
2. **Feed loading** uses shimmer skeletons *matched to the exact geometry of the Opportunity
   Card* — never a generic spinner, because a spinner tells you nothing about what is
   arriving.
3. **Card expansion** into details uses a Hero animation on the company logo, giving spatial
   continuity between feed and detail.

**Error and edge states are specified, not left to the implementer:** offline shows a
full-screen state with a retry action; an empty filtered feed shows a *Clear Filters*
secondary button so a dead end always has an exit.

### 2.8 Measurable design targets

| Target | Value |
|---|---|
| App launch | < 1.5 s |
| API response | < 200 ms |
| W1 → W4 retention | > 40% |
| In-app usability rating | > 4.5 / 5 |
| Taps to a relevant opportunity | < 3 |

---

## 3. JobPulse — iOS Interface & Notification Design

**Role** Interface, interaction and notification design (and implementation)
**Stack** SwiftUI, iOS 17+, APNs

### 3.1 The design thesis

Grouping is not a feature of this product — **grouping is the product.**

Five openings at one employer should arrive as *one* collapsible lock-screen stack, not five
separate buzzes. The APNs `thread-id` is set to `company-<slug>`, and the app's Incoming
screen groups on the same key. The result: **the lock screen and the feed are the same
object at two levels of zoom.**

Three mechanisms reinforce it:

- `apns-collapse-id` is per job, so re-sending a job *replaces* its alert rather than adding
  another.
- `relevance-score` carries the match score, so iOS leads a summarised stack with the
  strongest match.
- `mutable-content` lets the notification service extension swap in the company logo before
  the banner draws.

### 3.2 The notification stack

The stack is a single `VStack` whose spacing goes **negative** when collapsed:

```swift
VStack(spacing: isExpanded ? 10 : -(cardHeight - peek)) { … }
```

Each card sits behind the one above with `peek` points showing. Expanding animates *one
number* — and because view identity never changes, cards **slide apart instead of
cross-fading**.

Depth comes from three cues applied by index: **scale, opacity, and horizontal inset.** That
combination is what makes a collapsed group read as a *pile* rather than as a list of short
rows.

### 3.3 Glass, specifically

Four layers per panel, in order:

1. A system material, so what is behind is genuinely blurred.
2. A white tint, giving the pane its own body.
3. A top-biased specular highlight, implying a light source.
4. A **directional** hairline border, brightest where that light lands.

Layer 4 is what separates this from a translucent rectangle: a uniform border reads as an
outline; a directional one reads as glass. It also needs something to refract, which is why
an aurora background of three slow-drifting, heavily blurred colour blobs sits behind every
screen.

**The palette is dark-first and the app pins `.preferredColorScheme(.dark)`** — this is a
constraint, not a preference. Glassmorphism depends on saturated light bleeding through a
frosted panel, and that reads as mud on a light ground. Committing to dark was the honest
consequence of choosing the treatment.

### 3.4 Explainability as an interface problem

> An alert you cannot explain is an alert the user turns off.

Every match stores the exact weighted terms it hit, and the detail screen surfaces them in a
**"Why you're seeing this"** block. The scoring engine's transparency is not a backend
detail — it is the feature that earns the right to interrupt someone's phone.

---

## 4. To-Let Globe — Property Rental Marketplace

**Role** UI/UX Design Intern
**Duration** 6 October 2025 — 99-day internship programme
**Company** To-Let Globe, Lucknow

This is the professional context for everything above: a live product, real landlords and
tenants, and a development team on the other side of the handoff.

### 4.1 What I owned

The **core discovery path** — the sequence that carries a tenant from browsing to
contacting a landlord:

| Surface | Job it does |
|---|---|
| **Property listing page** | The primary browse surface — how inventory is presented and compared |
| **Filter system** | How a tenant narrows a large inventory down to a shortlist worth reading |
| **Enquiry form flow** | The conversion path from interest to contact |

Alongside those, I designed and refined UI screens across the wider real-estate workflows,
improving layouts, navigation and overall user experience on surfaces that already existed.

### 4.2 How I worked

- **Interactive prototypes for validation.** Flows were prototyped and reviewed before
  build, so structural problems surfaced while they were still cheap to fix.
- **Responsive by specification.** Layouts were specified across screen sizes rather than
  designed at one width and left for someone else to interpret.
- **Embedded through implementation.** I worked directly with developers during build,
  resolving design issues as they came up instead of handing off files and walking away.

### 4.3 What this taught me that self-directed work cannot

In every other project on this page I set the brief, the timeline and the constraints. Here
I set none of them. Most of the work was refinement *inside* decisions someone else had
already made — an existing product, an existing visual language, an existing codebase, and
a developer who needed an answer today rather than the right answer next week.

That is the ordinary condition of design work, and it is the one thing a self-directed
portfolio project never tests. The OMFED case study demonstrates how I think when I own the
problem; this demonstrates that I can also be useful when I do not.

---

## 5. Challenges and how I tackled them

### 5.1 My research contradicted my own recommendation

**Challenge.** The OMFED pain-point matrix scored the inverted tube higher than the jar —
four of six complaints outright, five once material was settled. My recommendation was the
jar. The evidence and the conclusion disagreed in public.

**What I did.** I published the disagreement rather than resolving it quietly. The
alternatives were both worse: re-scoring the table to agree with my ranking would have been
fabricating evidence, and switching my recommendation to match the table would have ignored
two real inputs the table does not measure — stated format preference (every preferred
format named was a jar or a tin) and post-use reuse, which answers the 65% eco ask through
reuse rather than a thinner laminate.

**What I learned.** A scoring matrix is an input to a decision, not the decision. The
useful output was not the ranking — it was making the reasoning inspectable so a client can
disagree with the judgement without having to re-do the research.

### 5.2 The brief was for graphics; the problem was structural

**Challenge.** I was given a 500 ml pack in a thirteen-format family and an implicit
expectation of a relabelling exercise. Four weeks of research said every complaint people
actually had — greasy lid, leakage, hard to scoop, product stranded inside — was a
*container* problem that no amount of graphic tidying would touch.

**What I did.** I let the workshop brief's own framing authorise the scope change:
*packaging is about solving business, user and communication problems, not making products
look attractive.* Then I derived the container structurally from a diya, so the heritage
argument and the functional argument became the same argument rather than competing for
panel space.

### 5.3 Eleven elements, and every one had an internal owner

**Challenge.** The front panel carried eleven competing elements. Each existed because
someone inside the organisation wanted it there — the AGMARK seal, the laboratory grading
claim, the purity roundel, the 100% Veg mark.

**What I did.** I made removal an evidence problem rather than a taste problem. Counting the
elements produced the argument (a shopper resolving a pack in under a second can hold about
three), and the 200 px test made it *demonstrable* against the strongest competitor rather
than a straw man. And I kept the navy hexagon — the one asset with genuine shelf
recognition. Throwing that away to win a redesign would have been vanity, and keeping it
made the rest of the cuts easier to defend.

### 5.4 The brand could not agree on its own founding year

**Challenge.** The pack says 1980. The brand's Instagram says 1981. Public records say 1985.
I was designing a system whose central promise was verifiable trust.

**What I did.** I presented it as a finding and explicitly declined to pick one. A
cooperative selling trust cannot print three different founding years and expect a fourth
claim on the same panel to be believed. It also directly motivated the sourcing panel:
instead of asserting heritage, publish per-dairy FSSAI licence numbers a shopper can check.

### 5.5 The verifiable claim could not yet be verified

**Challenge.** The differentiating idea was printing FSSAI licence numbers on-pack. I had
verified exactly three. The mockups showed more dairies, with invented numbers.

**What I did.** I called it out in the text beside the mockups rather than cropping it away,
and stated that the sourcing panel cannot go to print until every entry is confirmed —
because a verification feature with unverified data is worse than no feature. Same
discipline applied to the survey figures: transcription-pending is stamped on the section
rather than quietly rounded away.

### 5.6 A 32,000 px page broke the screenshot tool

**Challenge.** The case-study page is roughly 32,000 px tall. Puppeteer's `fullPage: true`
tiles incorrectly past Chrome's ~16,384 px texture limit and silently duplicated whole
sections of the render.

**What I did.** Wrote a capture script that scrolls and stitches by hand instead of trusting
the built-in. The failure mode mattered: it did not error, it produced a *plausible but
wrong* image — which is exactly the kind of bug that ships if you only glance at the output.

### 5.7 Accessibility had to survive the interactions, not be added after

**Challenge.** The page's arguments live inside interactions — a hover teardown, a
comparison toggle, a matrix, a scaling slider. Interaction-dependent arguments are exactly
what breaks for keyboard users, screen readers and anyone with JS disabled.

**What I did.** Built three of the four interactions with **no JavaScript at all** — CSS
`:hover`/`:focus-visible` for the teardown, radio inputs and `:checked` for the toggle, a
real `<table>` for the matrix. The one that needs JS degrades to the state that carries its
argument. Everything marked for scroll-reveal is visible by default under
`prefers-reduced-motion` or if the script never runs. Result: Lighthouse accessibility 100,
verified at 390 px and with JS off.

### 5.8 Publishing a review session without publishing other people

**Challenge.** The most valuable evidence of the review was Google Meet screenshots. The
full frames contained three other participants, their names, the meeting URL, a personal
bookmarks bar, and the professor's ~60-slide deck.

**What I did.** Published **two crops and only crops** — the presenter tile (my own hands,
my own sketch sheet) and the shared board area holding my own photographed sketches. Both
crops are applied by the build script, so the uncropped originals are never copied into the
assets directory and *cannot* be published by accident. The professor's slides are described
by topic, never reproduced, and the takeaways section states plainly that it records
frameworks rather than anyone's words — there is no audio in a screenshot.

### 5.9 Designing a dark system when the treatment forces the choice

**Challenge.** Glassmorphism in JobPulse depends on saturated light bleeding through a
frosted panel. On a light ground it reads as mud. But pinning an app to dark mode is a real
accessibility and preference cost.

**What I did.** Made the constraint explicit and owned it rather than shipping a broken
light mode. The app pins `.preferredColorScheme(.dark)` and the palette is designed dark
first. In the Career Discovery Platform — where no such treatment forces the issue — the
system is dark-*first* but token-based, so a light theme is a token swap rather than a
rewrite.

### 5.10 A design system nobody follows is documentation, not a system

**Challenge.** Writing 14 specification documents is easy. Having the implementation
actually obey them is not.

**What I did.** Wrote enforceable rules instead of aspirational ones: never hardcode colours
or text styles in business logic — always `Theme.of(context)`; extract UI into stateless
widgets wherever possible; never mix filled and outlined icons except for the active nav
state; no screen more than two back-taps from root. Each is a rule you can *fail a review
on*, which is the difference between a system and a mood board.

---

## 6. What is unfinished

Listing this is more useful than pretending the work is further along than it is.

**OMFED**

- Survey percentages need checking back against the original handwritten worksheets.
- The nutrition panel must be rebuilt from the printed-pack values.
- Only three FSSAI licence numbers are verified; the rest must be confirmed before the
  sourcing panel goes anywhere near print.
- Final mockups are AI-generated concept visualisations with scrambled label copy —
  production artwork does not exist yet.
- The standards check (BIS, ISO, ASTM, Indian Institute of Packaging) has not happened. It
  came up in the review and is exactly where a specification like this should be verified
  before anyone quotes a tooling cost.
- The problem statement wording is a draft and has not been signed off.

**Career Discovery Platform**

- The specification is complete; the Flutter implementation is partial.
- Accessibility is specified to WCAG but not yet audited against a real screen reader.

**JobPulse**

- No usability testing with users other than myself.
- Company metadata (industry, HQ, size) has no source populating it; the UI degrades to
  hiding empty rows.

---

## Links

| | |
|---|---|
| Behance portfolio | [behance.net/aadarshgupta13](https://www.behance.net/aadarshgupta13) |
| GitHub | [github.com/Aadarsh-gupta0](https://github.com/Aadarsh-gupta0) |
| LinkedIn | [linkedin.com/in/aadarshgupta01](https://www.linkedin.com/in/aadarshgupta01) |
| OMFED case study source | [github.com/Aadarsh-gupta0/omfed](https://github.com/Aadarsh-gupta0/omfed) |
| Career Discovery Platform docs | [github.com/Aadarsh-gupta0/job_app](https://github.com/Aadarsh-gupta0/job_app) |
| JobPulse | [github.com/Aadarsh-gupta0/JobPulse](https://github.com/Aadarsh-gupta0/JobPulse) |
