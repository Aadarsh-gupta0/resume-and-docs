# Aadarsh Gupta — Application Kit

Three role-targeted resumes plus the supporting documentation, built 13 August 2026 from
the previous resume, GitHub (`Aadarsh-gupta0`), Behance, and the Drive design archive.

---

## What's here

```
resumes/
  AadarshGupta_SWE_Resume.pdf              ← SDE / SWE internships
  AadarshGupta_Design_Resume.pdf           ← Product / UI-UX / graphic design internships
  AadarshGupta_ProductEngineer_Resume.pdf  ← design-engineering hybrid roles
  *.html                                   ← editable source for each
  resume.css                               ← shared stylesheet (one file drives all three)
  build.sh                                 ← re-exports every PDF

docs/
  DESIGN_PROCESS_DOCUMENTATION.md          ← companion to the design resume
  design-process.html                      ← same, as a shareable web page
  SRS_JobPulse.md                          ← companion to the tech resume
  srs-jobpulse.html                        ← same, as a shareable web page
```

**Published pages** (private until you share them from each page's share menu):

| Page | Send with |
|---|---|
| [Design process documentation](https://claude.ai/code/artifact/d3f93d29-541a-4704-ae90-ec84aa873f8e) | The design resume |
| [SRS — JobPulse](https://claude.ai/code/artifact/50ff7832-09ad-469d-84d8-528aa374baeb) | The SWE resume |

Both are self-contained single HTML files with their fonts inlined. Edit the file, republish to the same URL.

## Which resume to send

| Applying for | Send | Attach |
|---|---|---|
| SDE / SWE / backend / full-stack internship | `SWE_Resume` | `SRS_JobPulse.md` if they ask for a work sample |
| Product design, UI/UX, graphic design, branding | `Design_Resume` | `DESIGN_PROCESS_DOCUMENTATION.md` |
| Product engineer, design engineer, mobile (Flutter/iOS) | `ProductEngineer_Resume` | either, depending on which side the role leans |

All three are **one page**, real selectable text, standard section headings, single-column
flow — so they parse cleanly through ATS.

## Send the ones in `resumes/private/`

This repo is public, so the committed HTML and PDFs carry **no phone number** — a
`<!--PHONE-->` marker sits where it belongs. The versions you actually send to employers
live in `resumes/private/`, which is gitignored.

```bash
./resumes/build.sh --private
```

That writes `resumes/private/*.pdf` with the phone injected. Plain `./resumes/build.sh`
writes the public copies. The number is read from `resumes/contact.local` (one line, also
gitignored) — if you ever clone this fresh, recreate it:

```bash
echo '+91 XXXXX XXXXX' > resumes/contact.local
```

Email, GitHub, LinkedIn, Behance and CodeChef appear on both builds; those are already
public identifiers. Only the phone is held back, because a scraped phone number is the one
that turns into spam calls.

## Editing

Edit the HTML, then re-run the build. Page count is the thing to watch — every resume is
tuned to fill exactly one page, so adding a bullet will usually push it to two. Check with:

```bash
python3 -c "import re;d=open('resumes/AadarshGupta_SWE_Resume.pdf','rb').read();print(len(re.findall(rb'/Type\s*/Page[^s]',d)),'pages')"
```

Typography lives in `resumes/resume.css` — changing `font-size` on `body` (currently
`8.75pt`) is the quickest lever if you need room.

---

## Credentials on file

| Credential | Where it appears | Notes |
|---|---|---|
| **To-Let Globe — UI/UX Design Intern**, 6 Oct 2025, 99 days | Top of Experience on all three | Your only industry experience — it now leads the Experience section everywhere, above the club roles |
| **IQAC Summer Training Programme 2026**, KIIT (5 May – 5 Jul 2026) | Roll-up line, all three | Cert no. KIIT-DU/IQAC/006/26 |
| **CodeChef — 529 problems solved** | SWE + Product Engineer | Profile URL replaces Behance in the SWE contact line |
| **Apna College Sigma** — DSA & full-stack | SWE + Product Engineer | Listed by name only; see below |

Two judgement calls worth knowing about:

- **No CodeChef rating or star level is claimed.** Your profile shows 529 problems solved across **0 contests**, so you're unrated — "529 problems solved" is the honest and still-strong version. If you rate in a few contests, tell me and I'll add the star.
- **The Apna College link is not on the resumes.** The URL you sent is a course-*player* page that only works when you're logged in — it 404s or redirects for anyone else. A dead link on a resume costs more than the credential earns, so the course is named without a hyperlink.

## What To-Let Globe now says

Written from your own account of the work — the property listing page, the filter system and the enquiry form flow, framed as the **core discovery path** (browse → narrow → contact) rather than three unrelated screens, because that framing is what shows you understood the product and not just the tickets.

The prototyping, responsive specification and developer collaboration are on all three resumes too. That last one matters more than it looks: "worked with developers through implementation to resolve design issues at build time" is the line that separates a designer who hands off files from one who gets things shipped, and it's the single most useful sentence on the design resume for a hiring manager.

There is also a dedicated section in the design documentation and on the published page, including the honest framing that this is the one project where you did **not** control the brief.

**Still worth adding if you have it:** anything countable — number of screens, whether you ran or sat in on user research, whether the designs went live. Send those and I'll work them in.

## Nothing claims deployment any more

You said no app has gone to production, so I swept all three resumes and both documents for wording that implied otherwise. Zero remaining hits on "shipped", "deployed" or "production".

Changed: *"Built and shipped the case-study site"* → *"Built"*; *"Designed and shipped the chapter website"* → *"delivered"*; and on the Product Engineer resume, *"the part of the job that turns a file into something shipped"* → *"the part of the job a handoff alone does not cover."* Both documents now carry an explicit implementation-status note stating that the figures in them are design budgets, not measurements.

**Your Indore Pathfinder demo links are broken and I removed them.** I tested all three from your README:

| URL | Result |
|---|---|
| `indore-route.vercel.app` | **404** |
| `indore-metro.vercel.app` | 200, but serves only an empty React shell |
| `indore-metro.onrender.com` | **Dead** — no response after 90 seconds |

The Render backend is gone, so the live frontend loads a page that cannot fetch stations or compute a route. A recruiter clicking that gets a blank app, which is worse than no link at all. The resume now describes the project without pointing anyone at it. If you redeploy the backend, tell me and I'll put the link back.

## Three things to fix on your side

**1. Your old resume links to a dead GitHub account.**
It printed `github.com/Always-gupta0`, which returns 404. Your real account is
**`github.com/Aadarsh-gupta0`**. Anyone who clicked that link on the old resume saw nothing.
All three new resumes use the correct URL. (The old resume's *project* links pointed at
`Aadarsh-gupta0` and `Always-imperfect0`, so only the profile link was broken — but that's
the one recruiters click.)

**2. The Drive folder you sent me isn't reachable.**
`drive/folders/1T-Tn0OwudFKT1ZkSpQCUGmXEwq3Tl1Ns` returns "not found" even against your own
account. The folder linked from your old resume —
`1Bm8wFQmiAcVPQXQ-qUJe0Kt04CRsB2sZ` — works, and that's what I pulled the graphic design
work from (Odyssey and Pixel Rush event posters, Harry Potter themed ID cards, The Salad
Society menu system, Blinkit doodle bag, Onam/Dussehra posts). Either re-share the first
folder or drop it.

**3. To-Let Globe was real work, and your old resume didn't say so.**
It appeared only as a Behance project, indistinguishable from a self-directed concept piece. It was a 99-day internship at a live company. That's the single biggest upgrade in this pass — a recruiter reads "UI/UX Design Intern at a rental marketplace" very differently from "property listing platform UI".

**4. Two projects on your old resume are team projects.**
*Indore Pathfinder* originates from `harshitsingh4321/indore-route-planner` and *Kinesis /
E-Summit* from `HiteshSingh21/E-Summit`. Both new resumes label Kinesis as a team project
and describe only the parts you can speak to in an interview. Worth confirming the Indore
Pathfinder attribution too — if you led it, say so; if you contributed, the current wording
already holds up.

---

## Claims that carry a caveat

These are stated carefully on the resumes on purpose. Keep them that way — an interviewer
who catches an overstatement discounts everything else.

- **Insta_killer** is written but has **not been run on device**. Its own README says so.
  Both resumes say *"on-device validation pending"* and lead with the architecture and
  decision-log work, which is the genuinely impressive part and is fully real.
- **OMFED final mockups are AI-generated concept visualisations** with placeholder label
  copy — the case study itself states this. The research, audit, form derivation, concept
  ranking and the shipped case-study site are all your own work, and that's what the
  resumes claim.
- **OMFED survey percentages are transcription-pending** against the original handwritten
  worksheets. If an interviewer digs into 67.5%, say it's directional pending verification —
  that answer is stronger than the number.
- **CampusFeed** is an open-source project you contributed to, not one you built. Described
  as a contribution.

---

## Source material used

| Source | What came from it |
|---|---|
| `AadarshGupta_Resume.pdf` | Education, roles, contact details, embedded links |
| GitHub `Aadarsh-gupta0` | 18 repos; deep detail from `JobPulse`, `job_app`, `Insta_killer`, `omfed`, `Indore-Pathfinder-`, `E-SUMMIT`, `Zerodha-Clone`, `campusfeed-master` |
| Repo docs | `JobPulse/docs/ARCHITECTURE.md`, `job_app/docs/01-14`, `Insta_killer/docs/DECISIONS.md` + `LIMITATIONS.md`, `omfed/site/` |
| Behance | 7 projects — To-Let Globe, Joyalukkas, stock trading app, bento news UI, newspaper design, 2 animation series |
| Google Drive | Graphic design archive (event posters, ID cards, menu systems, illustrations) |
