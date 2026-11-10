# V12 · Inverse Transformations
Status: accepted November 10, 2026.

## Learning objectives
- Experience a linear transformation and its reversal using one input vector.
- Recognize that collapsing two distinct inputs to the same output prevents a unique inverse.
- Discover A⁻¹(Av)=v and A⁻¹A=AA⁻¹=I.
- Connect the determinant, independent columns, uniqueness, and invertibility.
- Use the 2×2 inverse formula only after experiencing its geometric meaning.
- Recover an unknown input from a known output and explain why singular matrices are not invertible.

## Design
Six independent navigable pages, numbered page buttons, Previous/Next, Course home and lesson switcher on the top row. Self-contained controls; right-hand diagrams; compact desktop layout; optional reasoning; offline operation. Browser storage key: chunklab-V12 (new; preserves V01–V11 keys). Approved November 10, 2026; retain the existing storage key and navigation.

## Page 1 motion revision (November 10, 2026)

- Apply A animates the current solid orange arrow from v to Av over 1.5 seconds, keeping the original v as a dotted blue guide.
- Undo A animates a solid blue arrow from Av back to v; Av remains a dotted orange guide and v is solid on completion.
- Moving coordinates update each animation frame. Buttons trigger motion, while editing the matrix or input resets the display without moving it.
- Animation honors reduced-motion preferences. Repeated clicks and input changes cancel the previous animation safely.
- Singular transforms do not offer a false inverse; Undo explains the information loss.
- Only page 1 functionality is modified. Originally introduced as a draft; approved November 10, 2026.

## Page 5 self-contained challenge revision (November 10)

Challenge B now has its own two vector-input pairs, an Apply flattening action, two live output descriptions, and a Graph B view showing the input and output arrows. Graph A remains available to preserve the independent Challenge A target exercise. No back-navigation to Page 2 is required.

## November 10 review fixes: question and determinant bridge

- Challenge B's Yes/No controls now answer an explicitly yes-or-no question: can every flattened output be traced back to exactly one input? The experiment and question remain on the same page.
- Added a self-contained determinant laboratory between information loss and constructing the inverse. Its editable a, b, c, d controls calculate ad−bc live and show the original unit square and its transformed parallelogram/line/point on the right.
- Added a dependent-column preset A = [2 4; 1 2] with det = 0 and an explanation that A(1,0) = A(−1,1) = (2,1), contrasting an invertible stretch matrix with det = 2.
- There are now seven navigable section pages, with existing exercises, storage, and course navigation preserved. Approved November 10, 2026.

## Motion across all pages (November 10, 2026)

All seven sections now have meaningful, button-triggered animations instead of just static outcomes:
- Page 1: input moves forward and back, with dotted reference arrows and live coordinates (accepted as working visually in learner feedback).
- Page 2: two different inputs animate toward their transformed outputs; a flattening example makes the outputs converge.
- Page 3: the unit square continuously morphs into the matrix image; determinant and area update during the deformation.
- Page 4: the vector first moves under A, then returns under A⁻¹, with live coordinates.
- Page 5: a single forward-and-back replay uses the current representation, displaying current coordinates.
- Page 6: independent challenge-specific animations let the student test a proposed input or flatten two inputs without leaving the page.
- Page 7: a compact replay provides a final retrieval demonstration of an invertible transformation and its inverse.

Animation triggers do not rely on controls from other pages. Editing an input or changing pages stops in-progress animations. Reduced-motion preferences skip motion. All existing note storage keys are unchanged. Learner accepted the final animated seven-page layout November 10, 2026.

## Hands-on animation refinement (November 10, 2026; awaiting review)

Following user feedback that every animation must be interactive, each of the seven pages now has an independently manipulable motion-progress slider. Dragging updates the graph and its corresponding numerical state immediately; the existing replay buttons remain optional. Page 7 also supports changing the original input and horizontal stretch factor rather than replaying a fixed example. These interaction changes are a revision to the already accepted V12 lesson, and await a new visual review without changing the underlying accepted content or the browser storage key.
