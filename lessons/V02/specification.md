# V02 · Coordinates and Bases — instructional specification

Status: prototype, not yet user-accepted. V01 v0.4 preserved byte-for-byte.

## Mathematical invariant
A fixed vector v=(3,2) in standard reference axes. For the basis B=(b1,b2) with b1=(1,0), b2=(k,1), k in {0,0.5,1,1.5}, the B-coordinates are [v]_B=(3-2k,2). This basis is invertible for all k because its determinant is 1. Thus the drawing of v and the reference axes remain fixed while the basis directions and coordinate description change.

## Instructional sequence
- Experience: synchronized geometric, symbolic, numerical, basis-vector, mapping views.
- Discover: learner changes basis, predicts invariant and varying quantities.
- Explain: coordinate tuples depend on a specified basis.
- Construct: personal label, description, example, recognition cue.
- Retrieve: independent conversion (4,3) into basis ((1,0),(1,1)), answer (1,3).
- Compare & Connect: compare mathematical roles vector, basis, coordinate tuple under shared/different/connected/selection prompts.
- Apply: reconstruct reference vector from alternate coordinates and recognize one vector under two descriptions.

## Learning limits
- 2D only for this prototype; n-dimensional design remains a future requirement.
- No arbitrary basis selection or pointer drag yet; sliders ensure valid bases.
- Short-term interaction does not establish automatic chunking or schema formation.
- No spaced-repetition schedule yet. An app-grade progress store and mastery analytics remain future work.

## Review checklist
- V01 HTML checksum matches v0.4.
- All five presentation modes show the same underlying example.
- Selected basis yields exactly (3-2k,2).
- Question answer keys correct.
- Offline with no remote asset dependencies.