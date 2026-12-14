# Clinical Examination — Complete Platform Guide & Architecture Reference

> **Clinical Skills Learning & Assessment Platform** — An offline-first clinical physical examination platform built for 4th-year medical students, paired with a dedicated web-based Staff CMS and a shared Supabase backend.

---

## 1. Core Philosophy & Vision

### The Problem We Are Solving
Medical students preparing for ward rounds and **OSCE (Objective Structured Clinical Examination)** stations typically struggle with three things:
1. **Fragmented, passive textbooks** — Long walls of prose that don't reflect the step-by-step bedside sequence or what to actually *do* and *look for*.
2. **Poor hospital connectivity** — Teaching hospitals and wards often have weak or restricted internet, breaking web-only study platforms.
3. **Slow content iteration** — Medical faculty need to refine steps, add diagrams/videos, and correct clinical nuances without waiting for app-store releases.

### Our Core Principles
1. **Offline-First Always**: Every examination, framework step, and clinical sign lives locally in an embedded SQLite database on the student's device (mobile or browser). Learning **never requires sign-in** and **never deletes local study data** when offline.
2. **Visual-First, Action-Oriented Bedside Learning**: Every step opens with visuals (zoomable illustrations, MP4 demos, YouTube videos, or interactive slide guides), followed by clear **Patient & Doctor Positioning**, numbered **How to perform** actions, **Why it matters**, **Expected normal finding**, expandable **Explore abnormalities** (linked to Clinical Signs), and collapsible **Common mistakes to avoid**.
3. **Clinical Safety & Editorial Integrity**: All unreviewed educational content carries a `pendingClinicalReview` status with visible review notices until faculty approve it (`approved`). No copyrighted textbook text or images are copied.
4. **Right Tool for Each Audience (Dual-Frontend Architecture)**:
   - **Students** get a rich, offline-first **Flutter** application (deployed as a fast Wasm Web App for early mobile/browser testing, and ready for Android/iOS).
   - **Faculty / Staff** get a lightweight, instant-loading native HTML/CSS **Jaspr** Web Dashboard dedicated strictly to authoring, media uploading, and publishing—keeping zero admin code inside the student app.
5. **Clean Architecture & Separation of Concerns**: Every feature is cleanly split into `data`, `domain`, and `presentation` layers, with single-responsibility services, repositories, cubits, and UI components.

---

## 2. Technology Stack

| Layer | Technology | Why It Was Chosen |
| :--- | :--- | :--- |
| **Student App** | **Flutter** (Dart 3.12+, Web Wasm + Mobile) | Single codebase for Web pilot and native Android/iOS; smooth Material 3 UI and offline capabilities. |
| **State Management** | `flutter_bloc` (`Cubit`) | Predictable, lightweight, testable state transitions (`ViewState<T>`). |
| **Dependency Injection** | `get_it` (`service_locator.dart`) | Clean decoupling of datasources, repositories, use cases, and cubits. |
| **Navigation** | `go_router` | Declarative URL-friendly routing with `StatefulShellRoute` bottom tabs and deep links. |
| **Local Database** | **Drift (SQLite)** + `sqlite3.wasm` / OPFS on Web | True relational SQLite on mobile AND in the browser (persisted in OPFS), enabling instant offline search, reactive progress streams, and transactional bundle imports. |
| **Code Generation** | `freezed`, `json_serializable`, `drift_dev` | Immutable domain entities, type-safe JSON DTOs, and compile-time checked SQL queries. |
| **Media Rendering** | `cached_network_image`, `video_player`, YouTube privacy-enhanced `<iframe>` (`youtube-nocookie.com`) | Pinch-to-zoom illustrations, inline MP4 playback, interactive slide guides, and \$0-bandwidth YouTube video embeds. |
| **Staff CMS Dashboard** | **Jaspr** (`mode: client`, pure Dart → native HTML/CSS/JS) | Instant page loads, crisp native web forms, drag-and-drop & `Ctrl+V` paste uploads, and zero Canvas/Wasm overhead for desktop/mobile staff authoring. |
| **Backend & Storage** | **Supabase** (PostgreSQL + Auth + Storage + RLS) | Versioned `content_bundles` JSONB storage, role-based access control (`student` / `staff` / `admin`), and public `clinical-media` object storage. |
| **Web Hosting** | **Cloudflare Pages** (`wrangler`) | Free unlimited static bandwidth, automatic HTTPS, native `_headers` (`COOP`/`COEP` for Drift Wasm + `no-cache` for instant updates), and affordable scaling. |

---

## 3. High-Level System Architecture

```mermaid
flowchart LR
  subgraph Staff["Staff CMS (Jaspr Web App · web_app/)"]
    CMS["DashboardPage + Hierarchy Tree\nExam / Section / Step / Sign Editors"]
  end

  subgraph Backend["Supabase Backend (supabase/)"]
    Auth["Supabase Auth + user_profiles (RLS)"]
    DB["PostgreSQL: public.content_bundles\n(id, system_id, version, payload jsonb)"]
    Storage["Storage Bucket: clinical-media\n(images & MP4 videos)"]
  end

  subgraph External["External Video"]
    YT["YouTube (youtube-nocookie.com)"]
  end

  subgraph Student["Student App (Flutter Wasm Web / Mobile · lib/)"]
    Sync["2-Step Manifest Sync\n(id, version -> selective payload fetch)"]
    Drift["Local Drift SQLite\n(Content + Student Progress)"]
    UI["Home · Library · Step Detail\nClinical Signs · Progress · Profile"]
  end

  CMS -->|"Sign in (staff/admin)"| Auth
  CMS -->|"Publish (auto-bump version)"| DB
  CMS -->|"Drop / Paste / Browse upload"| Storage
  DB -->|"1. Tiny manifest check\n2. Fetch only outdated bundles"| Sync
  Sync -->|"Atomic transaction\n(prunes deleted exams/signs)"| Drift
  Drift --> UI
  Storage -->|"Cached images / MP4"| UI
  YT -->|"Inline YouTube embed"| UI
```

---

## 4. Repository Structure

```text
clinical_examination/
├── assets/content/                  # Slim per-system offline baseline JSON bundles
│   ├── cardiovascular.json
│   ├── respiratory.json
│   ├── abdominal.json
│   ├── neurological.json
│   ├── musculoskeletal.json
│   └── endocrine.json
├── docs/
│   ├── ARCHITECTURE.md              # Clean Architecture notes
│   ├── CONTENT_AUTHORING_GUIDE.md   # Exact slim JSON schema & publishing guide
│   └── PROJECT_OVERVIEW.md          # This complete platform reference
├── lib/                             # Flutter Student App
│   ├── main.dart                    # App bootstrap, Supabase init, seed & background sync
│   ├── app.dart                     # MaterialApp.router + Light/Dark theme
│   ├── core/
│   │   ├── config/                  # SupabaseConfig (--dart-define + local defaults)
│   │   ├── constants/               # AppConstants, AppSpacing, AppRadius
│   │   ├── content/                 # ContentSeeder, ContentImporter, ContentSyncService,
│   │   │                            # SupabaseContentBundleSource, ContentBundleRegistry, DTOs
│   │   ├── database/                # Drift AppDatabase (v4), content & student tables, converters
│   │   ├── di/                      # get_it ServiceLocator
│   │   ├── errors/                  # Failure, Result<T>, guardLocal
│   │   ├── routing/                 # go_router AppRouter & AppRoutes
│   │   ├── state/                   # ViewState<T> (Loading / Loaded / Empty / Failure)
│   │   ├── theme/                   # Navy/Teal clinical Light & Dark themes
│   │   ├── utils/                   # AppClock, youtube_utils.dart
│   │   └── widgets/                 # AppCard, LabeledContentBlock, MediaViewerCard,
│   │                                # YouTubeVideoPlayer, InlineVideoPlayer, FullScreenImageViewer
│   └── features/
│       ├── auth/                    # Optional Student Supabase Sign-In / Sign-Out
│       ├── clinical_signs/          # Clinical Signs Library + Detail + Linked Exams
│       ├── examination_detail/      # 4-tab Examination Detail (Overview, Framework, Findings, Quick Revision)
│       ├── examination_framework/   # Hierarchical section/subsection tree + Completion node
│       ├── examination_library/     # Search, scope filters, Systems list, System Detail
│       ├── examination_steps/       # Step Detail reading experience + Complete & Next
│       ├── home/                    # Reactive Home Dashboard + Continue Studying
│       ├── practice/                # Planned Practice & OSCE Mode placeholder
│       ├── progress/                # Study progress tracking & reactive overall metrics
│       └── settings/                # Profile, Theme switcher, Offline storage & manual Sync Now
├── supabase/
│   ├── migrations/                  # Initial SQL schema, user_profiles trigger, is_staff(), RLS, Storage bucket
│   └── seed.sql                     # Generated SQL seed from assets/content/*.json
├── test/
│   ├── core/content_seeder_test.dart # Seeder, 2-step sync, pruning, FK safety, orphan-progress tests
│   └── widget_test.dart             # End-to-end UI navigation & Clinical Signs cross-link tests
├── tool/
│   ├── deploy_cloudflare.ps1        # One-command build & Cloudflare Pages deploy for both apps
│   ├── generate_supabase_seed.dart  # Converts assets/content/*.json -> supabase/seed.sql
│   └── serve_web.dart               # Local COOP/COEP HTTP server for testing Wasm release builds
├── web/                             # Flutter Web shell, sqlite3.wasm, drift_worker.js, _headers
└── web_app/                         # Dedicated Jaspr Staff CMS Dashboard
    ├── lib/
    │   ├── app.dart                 # Auth gate (StaffLoginPage vs DashboardPage)
    │   ├── config/supabase_config.dart
    │   ├── controllers/dashboard_controller.dart
    │   ├── models/clinical_models.dart
    │   ├── services/
    │   │   ├── supabase_staff_service.dart
    │   │   └── browser_file_service.dart
    │   ├── pages/
    │   │   ├── staff_login_page.dart
    │   │   └── dashboard_page.dart
    │   └── components/
    │       ├── top_nav.dart
    │       ├── common/form_fields.dart
    │       ├── dashboard/           # SystemsSidebar (hierarchy tree), BreadcrumbBar,
    │       │                        # WorkspaceHeader, ExamsListPanel, JsonExportPanel
    │       └── editors/             # SystemEditor, ExamEditor, SectionEditor, StepEditor,
    │                                # SignEditor, MediaListEditor, StringListEditor
    └── web/                         # index.html, styles.css, _headers, offline JSON fallback
```

---

## 5. Current Features & Functionalities

### A. Flutter Student App (`lib/`)
1. **Home Dashboard**:
   - Reactive overall study progress powered by Drift streams (`watchOverallProgress`).
   - Quick resume ("Continue studying") and fast entry into clinical systems.
2. **Examination Library & System Detail**:
   - Instant offline search across systems and examinations.
   - Scope filters: **All**, **Ready to study**, **Comprehensive**, and **Focused**.
   - Direct access to the **Clinical Signs Library**.
3. **Examination Detail (4 Tabs)**:
   - **Overview**: Description, clinical purpose, estimated duration, difficulty, review-status notice, required equipment (authored once at exam level), and learning objectives.
   - **Framework**: Color-coded, numbered hierarchical tree (`Sections → Subsections → Steps`) with completion indicators and a final **Completion** checklist node.
   - **Findings**: Normal vs. abnormal key findings with clinical significance and 1-tap links directly to the relevant **Clinical Sign**.
   - **Quick Revision**: High-yield scannable summary of cues and key points for rapid pre-OSCE review.
4. **Step Detail (Visual-First Learning Screen)**:
   - **Visual Media** first: Pinch-to-zoom illustrations, inline MP4 player, YouTube thumbnail + inline `youtube-nocookie.com` embed, and interactive slide-deck guides—each with a clean borderless editorial title header.
   - **Positioning & Setup**: Prominent, color-coded **Patient Position** (teal) and **Doctor Position** (navy) cards that inherit automatically from parent sections unless overridden.
   - **How to perform**: Numbered bedside action steps (`techniqueSteps`) or concise technique prose.
   - **Why it matters**: Clinical rationale.
   - **Expected normal finding**: Highlighted baseline card.
   - **Explore abnormalities**: Expandable structured abnormality cards (`features`, `significance`, and 1-tap link to full Clinical Sign).
   - **Avoid**: Collapsible list of common bedside / OSCE mistakes.
   - **Text Selection** (`SelectionArea`) and **Complete & Next** bottom navigation bar.
5. **Clinical Signs Library & Detail**:
   - Dedicated searchable library of physical signs (`definition`, `howToIdentify`, `examinationTechnique`, `normalVsAbnormal`, `clinicalSignificance`, `commonAssociations`, `media`, and clickable links back to related examinations).
6. **Progress & Profile**:
   - Tracks completed steps and recently studied examinations locally in SQLite (automatically ignoring orphaned completions if a step is later removed).
   - Light / Dark / System theme switcher.
   - Offline storage status + manual **Sync now** button.
   - Optional Student Sign-In / Sign-Out via Supabase Auth.

### B. Jaspr Staff Dashboard (`web_app/`)
1. **Role-Protected Staff Authentication**:
   - Clean Email + Password login (Supabase URL & Publishable Key managed via `SupabaseConfig` / `--dart-define` / `.env`).
   - Verifies `role IN ('staff', 'admin')` against `public.user_profiles`; includes an **Offline JSON Preview** mode for local inspection/export.
2. **Visual Content Hierarchy Tree & Navigation**:
   - Sticky collapsible left sidebar showing the full tree: **System → Examination → Section / Subsection → Step** with independent `▸`/`▾` arrow toggles at every level.
   - Sticky **BreadcrumbBar** with clickable path segments, one-click **← Back**, and **← Prev / Next →** step navigation.
   - Automatic scroll-to-top on every navigation transition.
3. **Complete CRUD Across Every Entity**:
   - **Systems**: Add, edit (`name`, `summary`, `iconKey`, `sortOrder`), delete, and reload.
   - **Examinations**: Add, reorder, delete, and edit across 4 sub-tabs (**Overview & Setup**, **Framework & Steps**, **Findings**, **Completion**).
   - **Sections & Subsections**: Recursive add, edit, reorder, delete, and inherited positioning.
   - **Steps**: Edit every field including numbered `techniqueSteps`, structured `abnormal` findings with `linkedSignId` dropdowns, `mistakes`, and media.
   - **Clinical Signs**: Full CRUD with `linkedExaminationIds` checkboxes, `commonAssociations`, and media.
4. **Multi-Mode Media Authoring**:
   - **Browse**, **Drag & Drop**, or **Click & `Ctrl+V` paste** images/screenshots/MP4s directly to Supabase Storage (`clinical-media`) with instant previews.
   - **`+ YouTube / Video URL`** with automatic YouTube link detection and live inline `<iframe>` preview.
   - **`+ Guide slides`** for interactive step-by-step visual cues.
5. **One-Click Publishing & JSON Export**:
   - **Publish to Supabase** auto-increments the bundle `version` and upserts `public.content_bundles`.
   - **Export JSON** tab with formatted preview, **Copy JSON**, and **Download `.json`**.

---

## 6. End-to-End Application Flows

### Flow 1 — Student App Startup & 2-Step Offline-First Sync
```mermaid
sequenceDiagram
  participant App as Flutter Student App
  participant SQLite as Local Drift SQLite
  participant SB as Supabase (content_bundles)

  App->>SQLite: 1. Seed bundled assets/content/*.json (only if newer than installed)
  App-->>App: 2. Launch UI immediately (works 100% offline)
  App->>SB: 3. Background sync: SELECT id, version (~200 bytes)
  SB-->>App: Return manifest [(id, version), ...]
  App->>SQLite: Compare remote version vs local ContentBundles
  alt All versions up to date
    App-->>App: Stop (0 payloads downloaded!)
  else One or more bundles outdated
    App->>SB: SELECT id, version, payload WHERE id IN (staleIds)
    SB-->>App: Return only changed system bundles
    App->>SQLite: Atomic transaction: upsert system, prune removed exams/signs, import steps/media
    App-->>App: Emit onContentUpdated -> Home / Library / Signs refresh live
  end
```

### Flow 2 — Student Bedside Study Journey
1. Open **Home** (or **Library**) → pick a **Clinical System** (e.g. *Cardiovascular*) or search/filter by *Ready to study / Comprehensive / Focused*.
2. Open an **Examination** → review **Overview** (purpose, equipment, objectives) → switch to **Framework**.
3. Tap **Step 1** → inspect **Visual Media** (zoom illustration or play YouTube/MP4 demo) → check **Patient & Doctor Positioning** → follow numbered **How to perform** actions → read **Why it matters**, **Normal finding**, and expand **Abnormalities** (tapping through to **Clinical Signs** whenever needed).
4. Tap **Complete & Next** to progress sequentially through the examination, finishing at the **Completion** checklist node.

### Flow 3 — Staff Authoring & Live Content Delivery
1. Staff sign in to the **Jaspr Staff Dashboard** (hosted on Cloudflare Pages or run locally via `jaspr serve --port 8081 --dart-define-from-file=.env`).
2. Navigate the left hierarchy tree to any System, Examination, Section, Step, or Clinical Sign.
3. Edit text, reorder steps, drop/paste illustrations or paste YouTube links.
4. Click **Publish to Supabase** → bundle `version` increments and `public.content_bundles` updates immediately.
5. Students receive the update automatically on next app launch (or via **Profile → Sync now**) with **no app redeploy required**.

### Flow 4 — Web Deployment & Zero-Stale-Cache Delivery
- **Deployment script**: [deploy_cloudflare.ps1](file:///c:/Users/master/Documents/programming/flutter_projects/clinical_examination/tool/deploy_cloudflare.ps1) builds both the Flutter Wasm Student App (`--pwa-strategy=none`) and the Jaspr Staff Dashboard with production `--dart-define` Supabase keys and deploys both to Cloudflare Pages (`--branch main`).
- **Fresh updates guaranteed**: `web/_headers` and `web_app/web/_headers` enforce `Cache-Control: no-cache, no-store, must-revalidate` on app entry assets (plus `COOP`/`COEP` headers for Drift Wasm), and `web/index.html` automatically unregisters any legacy service workers.

---

## 7. Current Status & Roadmap

| Phase | Scope | Status |
| :--- | :--- | :--- |
| **Stages 1–3** | Clean Architecture, Drift SQLite v4, Slim JSON pipeline, Student Study UI, Clinical Signs Library, Supabase Backend & 2-Step Sync, Jaspr Staff Dashboard, YouTube embeds, Cloudflare Pages deployment | **Complete** |
| **Content Authoring** | Complete remaining 5 clinical systems (Respiratory, Abdominal, Neurological, Musculoskeletal, Endocrine) + illustrations/videos | **In Progress** |
| **Stage 4** | Practice Section (Sequence Ordering, Guided Active Recall, OSCE Timer & Checklist, and/or Clinical Case Practice) | **Planned** |
| **Stage 5** | Full Student Authentication (verification, password reset, cross-device progress sync) | **Planned** |
| **Stage 6** | Subscriptions & Free Trial (e.g. 1 system free + Pro unlock for all systems & practice) | **Planned** |
| **Stage 7** | Mobile Packaging (Android / iOS) & Marketing Launch (Instagram clinical carousels & beta cohort) | **Planned** |
