# V12 · Inverse Transformations
Status: draft, pending review.

## Learning objectives
- Experience a linear transformation and its reversal using one input vector.
- Recognize that collapsing two distinct inputs to the same output prevents a unique inverse.
- Discover A⁻¹(Av)=v and A⁻¹A=AA⁻¹=I.
- Connect the determinant, independent columns, uniqueness, and invertibility.
- Use the 2×2 inverse formula only after experiencing its geometric meaning.
- Recover an unknown input from a known output and explain why singular matrices are not invertible.

## Design
Six independent navigable pages, numbered page buttons, Previous/Next, Course home and lesson switcher on the top row. Self-contained controls; right-hand diagrams; compact desktop layout; optional reasoning; offline operation. Browser storage key: chunklab-V12 (new; preserves V01–V11 keys). Status remains draft until explicit learner approval.

## Page 1 motion revision (November 10, 2026)

- Apply A animates the current solid orange arrow from v to Av over 1.5 seconds, keeping the original v as a dotted blue guide.
- Undo A animates a solid blue arrow from Av back to v; Av remains a dotted orange guide and v is solid on completion.
- Moving coordinates update each animation frame. Buttons trigger motion, while editing the matrix or input resets the display without moving it.
- Animation honors reduced-motion preferences. Repeated clicks and input changes cancel the previous animation safely.
- Singular transforms do not offer a false inverse; Undo explains the information loss.
- Only page 1 functionality is modified. Draft remains unaccepted pending visual learner review.

## Page 5 self-contained challenge revision (November 10)

Challenge B now has its own two vector-input pairs, an Apply flattening action, two live output descriptions, and a Graph B view showing the input and output arrows. Graph A remains available to preserve the independent Challenge A target exercise. No back-navigation to Page 2 is required.
