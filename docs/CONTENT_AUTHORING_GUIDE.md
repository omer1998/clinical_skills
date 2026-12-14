# Content Authoring Guide (Slim JSON Schema)

This guide documents the exact schema used by:
- The bundled offline JSON files in `assets/content/*.json`
- The shared Supabase `public.content_bundles` table
- The **Jaspr Staff Dashboard** (`web_app/`)
- The **Flutter Student App** (`lib/`)

---

## 1. One bundle per clinical system

Each clinical system lives in its own 2-space-indented JSON file under
`assets/content/` (`cardiovascular.json`, `respiratory.json`, `abdominal.json`,
`neurological.json`, `musculoskeletal.json`, `endocrine.json`) and is registered
in `AppConstants.bundledContentAssets` (`lib/core/constants/app_constants.dart`).

```json
{
  "id": "bundle.respiratory",
  "version": 2,
  "systems": [ ... ],
  "examinations": [ ... ],
  "clinicalSigns": [ ... ]
}
```

> **One version per bundle**: Only bump the top-level `"version"` of the bundle
> you edited (the Staff Dashboard bumps it automatically on publish). On the
> next launch—or when the student taps **Sync now**—`ContentSeeder` /
> `ContentSyncService` detects the newer version and re-imports that system
> inside a single SQLite transaction without touching student progress.

---

## 2. Examination object (`examinations[]`)

```json
{
  "id": "resp_general",
  "systemId": "respiratory",
  "title": "General respiratory examination",
  "description": "Short summary shown on cards and at the top of Overview.",
  "clinicalPurpose": "Why this examination is performed clinically.",
  "estimatedMinutes": 30,
  "difficulty": "intermediate",
  "isFocused": false,
  "sortOrder": 0,
  "reviewStatus": "pendingClinicalReview",
  "equipment": ["Stethoscope", "Peak flow meter"],
  "objectives": [
    { "id": "resp_general.obj.1", "text": "Perform a systematic respiratory exam." }
  ],
  "sections": [ ... ],
  "interpretation": [
    {
      "id": "resp_general.find.1",
      "finding": "Tracheal deviation away from a dull hemithorax",
      "category": "abnormal",
      "significance": "Suggests a large pleural effusion or tension pneumothorax.",
      "linkedSignId": "sign.tracheal_deviation"
    }
  ],
  "completionSteps": [
    "Thank the patient and offer help to re-dress.",
    "Perform hand hygiene."
  ]
}
```

- `equipment` is authored **once per examination** (shown on Overview).
- `completionSteps` renders as the **final node of the Framework** tab.
- `interpretation` renders in the **Findings** tab; set `linkedSignId` to make a finding tap through directly to its Clinical Sign page.
- Allowed enum values (wire format in `lib/core/content/content_enums.dart`):
  - `difficulty`: `"foundation"` | `"intermediate"` | `"advanced"`
  - `reviewStatus`: `"draft"` | `"pendingClinicalReview"` | `"approved"` *(any value other than `"approved"` displays the clinical-review notice)*
  - `interpretation[].category`: `"normal"` | `"abnormal"`

---

## 3. Sections & inherited positioning (`sections[]` → `subsections[]`)

Set `patientPositioning` and `examinerPositioning` **at section level** when
steps share the same setup. Nested `subsections` and `steps` inherit them
automatically and only specify their own positioning when it differs.

```json
{
  "id": "cvs_general.precordium.palpation",
  "title": "Palpation",
  "summary": "Apex beat, heaves and thrills.",
  "patientPositioning": "Reclining at 45 degrees.",
  "examinerPositioning": "Right side.",
  "steps": [ ... ],
  "subsections": [ ... ]
}
```

---

## 4. Examination step object (`steps[]`)

Only **4 fields are required** (`id`, `title`, `cue`, `technique`). Everything
else is optional:

```json
{
  "id": "cvs_general.face_neck.jvp",
  "title": "Jugular venous pressure",
  "cue": "Head turned slightly left, measure vertical height above sternal angle.",
  "technique": "With the patient at 45 degrees and the head turned slightly left, look between the two heads of sternocleidomastoid.",
  "techniqueSteps": [
    "Ask the patient to turn their head slightly to the left and relax their neck.",
    "Shine a tangential light across the neck to spot the internal jugular pulsation.",
    "Measure the vertical height above the sternal angle in centimetres."
  ],
  "patientPositioning": "Optional override if different from section.",
  "examinerPositioning": "Optional override if different from section.",
  "rationale": "Gives a bedside estimate of right atrial pressure.",
  "normal": "JVP visible no more than 3 to 4 cm vertically above the sternal angle.",
  "abnormal": [
    {
      "title": "Raised JVP (> 4 cm)",
      "features": "Venous pulsation visible more than 4 cm vertically above the sternal angle at 45 degrees.",
      "significance": "Indicates elevated right atrial pressure (e.g. right ventricular failure, fluid overload, tricuspid regurgitation).",
      "linkedSignId": "sign.raised_jvp"
    }
  ],
  "mistakes": [
    "Confusing the carotid arterial pulse with the internal jugular venous pulsation."
  ],
  "media": [
    {
      "id": "media.cvs.jvp_photo",
      "type": "illustration",
      "title": "Measuring JVP height",
      "caption": "Vertical height above the sternal angle at 45 degrees.",
      "remoteUrl": "https://<project>.supabase.co/storage/v1/object/public/clinical-media/cardiovascular/jvp.png",
      "isPlaceholder": false
    },
    {
      "id": "media.cvs.jvp_guide",
      "type": "interactiveGuide",
      "title": "Carotid versus venous pulsation",
      "caption": "Step-by-step guide to telling the two pulsations apart.",
      "isPlaceholder": false,
      "guideSteps": [
        "1. Waveform: JVP has a double (biphasic) flicker; carotid has a single thrust.",
        "2. Palpability: JVP is visible but not palpable; carotid is palpable."
      ]
    }
  ]
}
```

### Notes on step fields
- **`techniqueSteps`**: Optional numbered list of concrete bedside actions. When present, the Step Detail page renders them as numbered steps right under **How to perform**.
- **`abnormal`**: Supports **structured `StepAbnormality` objects** (`title`, optional `features`, `significance`, `linkedSignId`) rendered as expandable cards with direct links to Clinical Signs. Plain strings (e.g. `"Raised JVP."`) remain backward-compatible.
- **`media`**: Each step can attach `0`, `1`, or multiple media items:
  - `type`: `"illustration"` | `"video"` | `"interactiveGuide"`
  - `remoteUrl`: Public URL from Supabase Storage (`clinical-media` bucket)
  - `assetPath`: Optional bundled local Flutter asset path (`assets/media/...`)
  - `isPlaceholder`: Set to `false` once real media or `guideSteps` are attached
  - `guideSteps`: Ordered slide strings used when `type` is `"interactiveGuide"`

### Step Detail reading order in the Student App
1. **Visual media** (illustrations with pinch-to-zoom, inline MP4 player, or interactive guide slides)
2. **How to perform** (inherited/overridden setup strip + `technique` + numbered `techniqueSteps`)
3. **Why it matters** (`rationale`)
4. **Expected normal finding** (`normal`)
5. **Explore abnormalities** (expandable `abnormal` cards with Clinical Sign links)
6. **Avoid** (collapsible `mistakes`)

---

## 5. Clinical signs (`clinicalSigns[]`)

```json
{
  "id": "sign.raised_jvp",
  "systemId": "cardiovascular",
  "name": "Raised jugular venous pressure",
  "definition": "Elevation of the internal jugular venous column > 4 cm above the sternal angle at 45 degrees.",
  "howToIdentify": "...",
  "examinationTechnique": "...",
  "normalVsAbnormal": "...",
  "clinicalSignificance": "...",
  "commonAssociations": ["Right ventricular failure", "Fluid overload"],
  "linkedExaminationIds": ["cvs_general", "cvs_jvp"],
  "media": [ ... ],
  "reviewStatus": "pendingClinicalReview",
  "sortOrder": 3
}
```

---

## 6. Authoring & publishing workflows

### Option A — Jaspr Staff Dashboard + Supabase (recommended)
1. Sign in to the Staff Dashboard (`web_app/`, deployed on Cloudflare Pages or run locally with `cd web_app; jaspr serve --port 8081`) using a staff/admin Supabase account.
2. Add or edit **Systems**, **Examinations**, **Framework Sections/Subsections/Steps**, **Findings**, **Completion Steps**, and **Clinical Signs**.
3. Upload illustrations or MP4 videos directly to Supabase Storage (`clinical-media`) inside any Step or Clinical Sign.
4. Click **Publish to Supabase** — this automatically increments the bundle `version` and upserts `public.content_bundles`. Student apps sync the update automatically on next launch or via **Profile → Sync now**.

### Option B — Direct JSON editing (bundled offline baseline)
1. Edit the target `assets/content/<system>.json` file (keeping existing `id` values stable so student progress remains linked).
2. Increment the bundle's top-level `"version"` (e.g. `8` → `9`).
3. Verify JSON parsing and SQLite seeding:
   ```powershell
   flutter test
   ```
4. Regenerate the Supabase seed file so fresh database resets include your changes:
   ```powershell
   dart run tool/generate_supabase_seed.dart
   ```
