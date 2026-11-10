# Linear ChunkLab development guide

## Lesson layout

Each accepted lesson lives in `lessons/VXX/` with:
- `index.html` — interactive lesson, runnable offline
- `lesson.json` — machine-readable lesson information
- `specification.md` — instructional intent and design notes

Cumulative assessments live under `reviews/`. The root `index.html` is a lightweight offline launcher. These files do not yet share a student progress system.

## Instructional design

Experience → notice/predict → build the chunk → translate views → calculate/justify → retrieve/apply.

The original five perspectives are geometric, algebraic, basis vectors, mapping, and everyday language. Starting with V09, add matrices as the sixth perspective when applicable. Do not claim a feature is present in older lessons until implemented.

Terminology, calculation methods, and mathematical tests must be taught before they appear in explanation or feedback.

## Review and approval workflow

Use a development branch for each lesson or substantial revision. To make in-progress lessons accessible through the Windows desktop launcher, publish a clearly labeled **draft** copy of each new interactive lesson to `main` and add its link to the root `index.html` as soon as a runnable draft exists. Drafts on `main` are **not accepted**. On approval, update the start-page status and lesson metadata accordingly. Keep unreviewed edits to already accepted lessons on development branches until approved. Preserve working original lessons, their questions and interactions. Review each lesson in a browser, not just by reading code. One lesson per day is a tentative target, not a deadline.

## Student data

Progress, competence, and spaced review are planned. They are **not implemented** by this repository organization change. Future updates must preserve a learner's local progress and work offline.

## Recovery provenance

V01–V03 and Review01 came from uploaded recovered project archives. V04–V08 were copied without modification from previously committed standalone HTML versions. All previous files are preserved in Git history.

## One-section-per-page layout (adopted November 9, 2026)

All interactive lessons V01–V11 present one instructional section per navigable page, with numbered page jumps and Previous/Next controls. Design each page so its required examples, manipulatives, reflection, and visualizations can be used without returning to other pages. Prefer diagrams on the right alongside explanations, and compact layouts that avoid vertical scrolling on standard desktop displays. For legacy lessons V07–V10, existing shared model values remain intact but mirrored page-local controls expose needed settings on the active page. Do not change existing browser-storage keys or overwrite accepted lesson content when revising layout. Review layouts at multiple viewport sizes; very small screens or accessibility zoom may require scrolling.

## Hands-on animated representations (adopted November 10, 2026)

Every animation should be an interactive mathematical manipulative, not merely a movie or replay. On each page, provide local controls for the mathematical objects involved and, where meaningful, a motion scrubber so the learner can pause, reverse, and set intermediate states manually. Update corresponding coordinates, coefficients, determinant, area, or other mathematically valid quantities on screen at the same time as the graph changes. Use a visible graph or other visual treatment appropriate to each representation; avoid repeating an identical generic picture in every tab. Prefer learner prediction, experimentation, and explanation before revealing the answer. Keep automatic replay optional and student-triggered; respect reduced motion. No exercise should require returning to an earlier page for a control. For revisions to previously accepted lessons, preserve existing browser-storage keys, exercises, and accepted mathematical content; obtain learner review for substantial visual changes.
