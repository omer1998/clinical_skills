# Clinical Skills — Physical Examination Learning & Assessment Platform

> An offline-first clinical physical examination platform built for **medical students transitioning to hospital wards and OSCEs**, paired with a dedicated **Staff CMS Web Dashboard** and a shared **Supabase** backend.

---

## 1. Purpose of This App

**Clinical Skills** exists to turn clinical physical examination from a heavy textbook memorization chore into a clear, structured, visual, and real-world bedside skill.

Guided by a four-stage learning loop — **Understand → Visualize → Perform → Assess** — the platform takes the core clinical value of dense medical textbooks, simplifies and standardizes it into ready-to-use step-by-step frameworks, pairs every maneuver and abnormality with immediate visuals, and prepares students for real patients through active-recall bedside simulation.

---

## 2. The Problems We Are Solving

Medical students preparing for hospital ward rounds and **OSCE (Objective Structured Clinical Examination)** stations face four persistent barriers with traditional study materials:

1. **Unstructured walls of text that are hard to remember**  
   Traditional textbooks present massive blocks of prose that students must re-read, decode, and manually reorganize just to retain. **Clinical Skills** delivers a structured clinical framework *out of the box* — breaking every examination into clear, logical steps that are easy to read, easy to understand, and easy to recall.
2. **Missing the "Why" and disconnected abnormal visuals**  
   Textbooks often list normal and abnormal findings without clearly emphasizing *why* a maneuver is performed. Worse, when an abnormality is mentioned, students have to flip through multiple pages (or search online) just to see what it looks like. Here, every step shows **how to perform it**, **why it matters**, **what normal looks like**, and **immediate visual illustrations of abnormalities** right in place.
3. **Lack of standardization across learners**  
   Dense textbooks are intimidating and inaccessible for many students, leaving comprehension uneven across a class. By distilling and simplifying core textbook knowledge into one standardized, structured clinical approach, every student can master the same reliable bedside foundation.
4. **Passive MCQs don't replicate real-world medicine**  
   When a real patient walks in and says, *"I'm feeling discomfort in my chest,"* they never hand the doctor four multiple-choice options. Passive quizzes test recognition, not bedside reasoning. Students need a safe, realistic practice environment where they must **actively recall** which examination steps to perform, interpret normal and abnormal findings as they uncover them, and work their way to the diagnosis — just like in real clinical life.
5. **Hospital connectivity & slow content updates**  
   Teaching hospitals often have unreliable Wi-Fi, and educators need to refine clinical steps and visuals immediately without waiting for app-store cycles. Our offline-first architecture and dedicated Staff CMS solve both.

---

## 3. The Creator's Philosophy

> **Understand → Visualize → Perform → Assess**

This platform is built on six convictions about how clinical medicine should be taught and practiced:

1. **Structure Matters as Much as the Content Itself**  
   When medical knowledge is well-structured, students can first *understand* it, then *apply* it, and finally *recall* it under exam and ward pressure. Organization is not decoration — it is the engine of memory.
2. **Simplify Without Losing Clinical Rigor**  
   Dense textbooks are hard for many students to navigate. Our goal is to extract the essential clinical truth from textbooks and present it in a concise, organized, bedside-ready form.
3. **Visualize Every Step and Every Abnormality Immediately**  
   Physical examination is visual and tactile. Crisp scalable diagrams (`.svg`), zoomable clinical illustrations, demonstration clips, and embedded YouTube walkthroughs belong right beside the step and its abnormalities — never hidden pages away.
4. **Train the Hard Way to Perform With Confidence**  
   Practicing in an environment that faithfully replicates real-world medicine shapes stronger clinicians. That is why our assessment system avoids passive MCQs in favor of **open-ended active recall**: given a patient complaint (such as chest discomfort), the student freely chooses any examination step, receives the corresponding normal or abnormal finding from the case, and reasons through to the diagnosis.

5. **Clean Engineering & Separation of Concerns**  
   - **Students** get a fast, offline-first **Flutter** app (Web Wasm + Android/iOS ready).
   - **Faculty / Staff** get a dedicated, instant-loading native HTML/CSS **Jaspr** CMS web app — keeping zero admin code inside the student app.
   - Every feature follows Clean Architecture (`data` / `domain` / `presentation`) with single-responsibility services, repositories, cubits, and UI components.

---

## 4. Platform Overview & Key Features

### Flutter Student App (`lib/`)
- **Home Dashboard:** Personalized overview with *Continue Studying*, quick system access, and overall completion metrics.
- **Examination Library:** Full system hierarchy (`System → Examination → Section / Subsection → Step`), instant local search, and scope filtering.
- **Rich Step Detail View:** Dedicated **Patient & Doctor Positioning** cards, numbered action steps, *Why it matters*, *Expected normal finding*, expandable *Explore abnormalities* cross-linked to Clinical Signs, and collapsible *Common mistakes*.
- **Full Media Support:** Crisp `.svg` rendering (`flutter_svg`), zoomable raster illustrations, MP4 clips, interactive slide guides, and privacy-enhanced YouTube embeds (`youtube-nocookie.com`).
- **Clinical Signs Library:** Dedicated reference of abnormal physical signs cross-linked directly to the examinations where they are elicited.
- **Smart 2-Step Offline Sync:** Checks a lightweight `id, version` manifest (~200 bytes) against Supabase and only downloads/imports outdated system bundles in a single atomic Drift batch.
- **Progress & Profile:** Reactive local study progress tracking, light/dark clinical theme, optional student authentication, and manual sync controls.

### Jaspr Staff CMS Dashboard (`web_app/`)
- **Role-Protected Authoring:** Authenticated via Supabase (`staff` / `admin` RLS policies).
- **Visual Hierarchy Tree:** Collapsible `System → Exam → Section / Subsection → Step` sidebar with sticky breadcrumbs and Prev/Next step navigation.
- **Fast Media Workflow:** Browse, drag-and-drop, or `Ctrl+V` clipboard paste uploads directly to Supabase Storage (`.svg`, `.png`, `.jpg`, `.webp`, `.mp4`), plus YouTube URL embeds and strict cascading media deletion from Storage.
- **One-Click Publishing:** Automatically bumps bundle versions so student apps pick up updates cleanly on next sync.

### Roadmap — Practice & Assessment
- **Interactive Bedside Simulator (v1):** Real-world active-recall patient encounters — no passive MCQs. Given a presenting complaint (e.g., chest discomfort), students freely choose examination maneuvers from a global master catalog, receive realistic abnormal findings (with visuals) or normal fallbacks, and earn a 0–100 clinical score with peer case statistics and learning points.
- **Daily Cases Challenge (v1.1):** progressive-clue diagnosis challenges arranged in history, bedside examination and investigations order.

---

## 5. Technical Architecture & Stack

```mermaid
flowchart LR
  Staff["Jaspr Staff CMS\n(web_app/)"] -->|"Auth + Publish\n(auto-bump version)"| Supa[("Supabase\nPostgreSQL + Auth + Storage")]
  Supa -->|"1. Manifest check (id, version)\n2. Selective bundle fetch"| App["Flutter Student App\n(lib/)"]
  App <-->|"Batched atomic writes\n& offline reads"| Drift[("Local Drift SQLite\n(OPFS Wasm / Mobile)")]
```

| Layer | Technology | Role |
| :--- | :--- | :--- |
| **Student App** | **Flutter** (Dart 3.12+, Web Wasm + Mobile) | Cross-platform offline-first student experience |
| **State & Routing** | `flutter_bloc` (`Cubit`), `go_router`, `get_it` | Predictable state, deep-link routing, dependency injection |
| **Local Database** | **Drift (SQLite)** + `sqlite3.wasm` / OPFS | Relational local cache & progress persistence on mobile and web |
| **Models & Media** | `freezed`, `json_serializable`, `flutter_svg`, `cached_network_image`, `video_player` | Type-safe immutable models and multi-format clinical media |
| **Staff CMS** | **Jaspr** (pure Dart → native HTML/CSS/JS) | Fast, zero-Wasm authoring dashboard for faculty & staff |
| **Backend** | **Supabase** (PostgreSQL, Auth, Storage, RLS) | Single source of truth for versioned `content_bundles` and `clinical-media` |
| **Hosting** | **Cloudflare Pages** (GitHub CI + `_headers`) | Automated deployments with `COOP`/`COEP` headers for Drift Wasm and `no-cache` entrypoints |

---

## 6. Repository Structure

```text
clinical_examination/
├── lib/                    # Flutter Student App (Clean Architecture)
│   ├── core/               # Config, Drift DB, 2-step Supabase sync, DI, router, theme, shared widgets
│   └── features/           # home, examination_library, examination_detail, examination_framework,
│                           # examination_steps, clinical_signs, practice, progress, auth, settings
├── web_app/                # Jaspr Staff CMS Dashboard (pure Dart web app)
│   ├── lib/                # Controllers, models, Supabase staff service, modular editors & sidebar
│   └── web/                # HTML shell, styles, icons, Cloudflare _headers
├── supabase/               # SQL migrations (RLS, roles, content_bundles, clinical-media bucket)
├── docs/                   # Architecture notes, Content Authoring Guide, Project Overview
├── tool/                   # Cloudflare deploy & local Wasm preview scripts
└── test/                   # Unit, sync, and widget tests
```

---

### Further Documentation
- [docs/PROJECT_OVERVIEW.md](docs/PROJECT_OVERVIEW.md) — Detailed platform architecture and data flows
- [docs/CONTENT_AUTHORING_GUIDE.md](docs/CONTENT_AUTHORING_GUIDE.md) — Clinical content schema and authoring guidelines
