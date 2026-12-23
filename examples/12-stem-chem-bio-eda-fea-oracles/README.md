# Starter #12: Zero-Float Engineering, Silicon EDA, Chemistry & Biology Oracles (`Courts #197–#198`)

Verifies Ring-0 scientific conservation and anti-hallucination laws (`ARITH_FLOAT_OPCODES == 0`, zero `sqrtf`, zero Ring-0 GPLv3 taint) backing `affine-scientific-stem-v1.1.0.erofs`:

1. **Cheminformatics Valence & 3D Pauli Steric Clash (`-33013`, `-33014`):** Rejects hallucinated pentavalent carbons, `uint8` hydrogen wraparound attacks, and overlapping 3D atoms `< 72 pm` (`5,184 pm²` integer norm).
2. **Lavoisier Reaction Stoichiometry (`-33015`) & Genomics Smith-Waterman (`-33016`):** Enforces exact elemental/charge balance across `Z=1..118` and exact integer Smith-Waterman sequence alignment (`minimap2`/`SAMtools` core).
3. **Silicon EDA & Mechanical FEA Sign-Off (`-33017`, `-33018`):** Blocks inferred Verilog latches (`Yosys`/`SymbiYosys`) and verifies integer `Q8` yield-strength safety factors (`CalculiX`/`OpenFOAM`).

## Verify Locally

```bash
chmod +x verify.sh && ./verify.sh
```
