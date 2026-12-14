# Clinical Skills — Architecture

> Status: Stage 1 (Foundation) + first deliverable (Home, Library, Examination
> detail, one functional cardiovascular module).

## 1. Guiding decisions

| Decision | Choice | Why |
|---|---|---|
| Source of truth | **Drift (SQLite)** | Offline-first. Every screen reads from the local DB; remote is only a feeder. |
| Content delivery | **Versioned JSON content bundles** (`assets/content/*.json`) imported by `ContentSeeder` | The same bundle shape will be produced by Supabase (Stage 7) and by the future faculty dashboard. No educational text lives in widgets. |
| Sync safety | **Upsert-only import, keyed by content ID + version** | A bundle is applied only when its version is newer than the stored one. Rows are never deleted because a fetch failed or the device is offline. |
| State management | **Cubit** (flutter_bloc) | One cubit per screen concern; UI only renders states and forwards intents. |
| States & models | **Freezed** sealed unions for states/entities, **json_serializable** for DTOs | Immutable, exhaustive `switch` in UI (loading / empty / error / success). |
| Error handling | `Result<T>` (`Success` / `Failure`) returned by repositories | No exceptions cross the domain boundary. |
| DI | **get_it** (`core/di/service_locator.dart`) | Each feature registers itself via its own `registerXFeature()` function. |
| Navigation | **GoRouter** + `StatefulShellRoute.indexedStack` | Five bottom-navigation branches that preserve their own stacks. |
| Deferred deps | Supabase, video_player, cached_network_image | Added in the stage that first needs them (Stage 3 media / Stage 7 remote) to avoid unused dependencies. |

## 2. Layering (per feature)

```
presentation (pages, widgets, cubits)  ──▶  domain (entities, repository interfaces, use cases)
                                                   ▲
data (datasources → Drift DAOs, repository impls) ─┘
```

* Widgets never touch Drift or repositories – only cubits.
* Cubits depend on **use cases**; each use case does one business action.
* Repository implementations map Drift rows → domain entities.
* A feature may compose another feature's *presentation widget* (e.g. the
  examination detail page embeds the framework tab) but never another
  feature's data layer.

## 3. Folder structure

```
lib/
  app.dart                     MaterialApp.router + theme wiring
  main.dart                    bootstrap: DI, seeding, runApp
  core/
    constants/                 spacing, durations, asset paths
    content/                   content-bundle DTOs + ContentSeeder (shared pipeline)
    database/                  Drift AppDatabase, tables, converters
    di/                        get_it service locator
    errors/                    Failure, Result
    extensions/                BuildContext helpers
    routing/                   AppRouter, route names, shell scaffold
    theme/                     colors, typography, ThemeData
    utils/                     small pure helpers
    widgets/                   genuinely shared UI (cards, state views, chips)
  features/
    home/                      dashboard composed from library + progress
    examination_library/       systems, examination lists, search/filter
    examination_detail/        overview, objectives, interpretation, completion
    examination_framework/     hierarchical framework + quick revision
    examination_steps/         single step detail
    progress/                  study tracking (minimal now, full in Stage 6)
    settings/                  theme & preferences (Profile tab)
    practice/  assessment/  osce/  clinical_signs/  bookmarks/   (later stages)
```

## 4. Navigation flow

```mermaid
flowchart TD
  Shell["Bottom navigation shell"] --> Home
  Shell --> Library
  Shell --> Practice["Practice (Stage 4)"]
  Shell --> Progress["Progress (Stage 6)"]
  Shell --> Profile
  Home --> ExamDetail["Examination detail"]
  Home --> SystemDetail["System examinations"]
  Library --> SystemDetail
  Library --> ExamDetail
  SystemDetail --> ExamDetail
  ExamDetail -->|"Overview / Framework / Revision tabs"| StepDetail["Step detail"]
  StepDetail -->|"previous / next"| StepDetail
```

Routes: `/home`, `/library`, `/library/system/:systemId`,
`/examination/:examinationId`, `/examination/:examinationId/step/:stepId`,
`/practice`, `/progress`, `/profile`.

## 5. Database entity relationships

```mermaid
erDiagram
  CLINICAL_SYSTEMS ||--o{ EXAMINATIONS : contains
  EXAMINATIONS ||--o{ LEARNING_OBJECTIVES : has
  EXAMINATIONS ||--o{ EXAMINATION_SECTIONS : "framework root"
  EXAMINATION_SECTIONS ||--o{ EXAMINATION_SECTIONS : "subsections (parentSectionId)"
  EXAMINATION_SECTIONS ||--o{ EXAMINATION_STEPS : contains
  EXAMINATION_STEPS ||--o{ MEDIA_ASSETS : illustrated_by
  EXAMINATIONS ||--o{ INTERPRETATION_FINDINGS : interprets
  EXAMINATIONS ||--o{ EXAMINATION_VISITS : "progress"
  EXAMINATION_STEPS ||--o{ STEP_COMPLETIONS : "progress"
  CONTENT_BUNDLES ||--o{ EXAMINATIONS : "versioned by"
```

* Every content row carries `id` (stable string), `version` and
  `reviewStatus` (`draft`, `pendingClinicalReview`, `approved`).
* Student data (visits, completions, settings) lives in separate tables and is
  never overwritten by content imports.
* Future tables (Stages 3–8): `clinical_signs`, `sign_examination_links`,
  `questions`, `question_options`, `quiz_attempts`, `osce_stations`,
  `osce_rubric_items`, `bookmarks`, `downloaded_media`.

## 6. Design system

* Light theme default, optional dark; navy (`#1B2A4A`) primary, teal
  (`#0F8B8D`) secondary, neutral slate backgrounds.
* Spacing scale 4/8/12/16/24/32 (`AppSpacing`).
* Section indicators: each framework section gets an index badge and a
  consistent colour from `AppColors.sectionPalette` so a section looks the same
  in the framework, revision, and step screens.
* Shared widgets: `AppCard`, `SectionHeader`, `LoadingView`, `ErrorView`,
  `EmptyView`, `InfoChip`, `ReviewStatusBanner`, `BulletList`,
  `MediaPlaceholder`, `ResponsiveCenter` (caps content width on tablets).

## 7. Clinical content disclaimer

All bundled content is **original placeholder text** flagged
`pendingClinicalReview` and rendered with a visible banner. It must be reviewed
by clinical faculty before educational publication.
