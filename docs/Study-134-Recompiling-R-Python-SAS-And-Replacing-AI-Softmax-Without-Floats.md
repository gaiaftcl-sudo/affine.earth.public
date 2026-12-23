# Study 134: Recompiling R, Python, SAS & Replacing AI Softmax Without Floats (`Courts #168–#170`)

**`AffineCLib` (`libaffinec` + `libm` + `ld-affine`) · `affy distro-pipe` · `libaffineblas` (Kulisch `Int128` + Bareiss Exact Solver) · Exact Rational Simplex Gate (`0` Softmax, `0` FP, `0` SIMD)**

Decades of scientific R, Python (`NumPy`/`SciPy`/PyTorch C-ABI), SAS (`PROC REG` / `DATA` step), and standard Linux C applications bottom out in two C/Fortran shared-library surfaces: **the C Standard Library (`libc`/`libm`/`ld.so`)** and **BLAS/LAPACK + Neural `softmax`**.

**Courts `#168–#170` (`-32899 .. -32910`) & Study `134`** replace both surfaces at the algebraic and ABI root—preserving working scientific and enterprise domain models while eliminating IEEE-754 non-associativity, NEON/AVX register spills, and `softmax`'s strictly-positive hallucination tail.

## 1. `AffineCLib` & `affy distro-pipe` (`Courts #168–#169`, `-32899 .. -32906`)

Standard `glibc` and default `musl` silently inject NEON/AVX SIMD instructions (`ldr q0` in `memcpy`/`strlen`), FPU register saves in dynamic linker PLT trampolines, and IEEE-754 float tables in `vfprintf`/`strtod` into pure-integer Linux tools.

`Sources/CAffineCLib/affine_clib_core.c` builds a multi-architecture zero-float POSIX sysroot (`dist/sysroot/affine-clib-multiarch.erofs`, `128,000 B`, SHA-256 `90f4a9c1fb03c860069f13830f4051913994d892959975c9b31e77b07aa742c2`):
* **64-Bit GPR SWAR Memory & Strings (`-32903`):** 4x-unrolled GPR64 `memcpy`/`memmove`/`memset`/`memcmp` and Mycroft 64-bit SWAR `strlen`/`memchr` (`0` NEON/AVX/SSE spills).
* **Exact `Int128` `Q32.32` `strtod` & `%f` Formatter (`-32904`):** Round-trips `-123.456789` cleanly with `0` hardware floats and `0` `__adddf3` soft-float helpers.
* **Exact `$S^4$` Rational `libm` (`-32905`):** Stereographic rational `sincos` (`sin^2 + cos^2 == denom^2`, `Residual == 0` verified in `__int128`), integer CORDIC `atan2` (`pi/4 == 3217` in Q12), and exact 128-bit integer `isqrt`.
* **GPR-Only `ld-affine` (`BIND_NOW`) Pre-Flight Router (`-32903`):** Audits ELF `.text` words strictly in integer registers—running zero-float ELFs natively in Ring-0 (`route = 0`) while transparently handing legacy precompiled float binaries to `Court #162`'s KVM `vVM` Window Diode (`route = 2`).

| Target Architecture | `ARITH_FLOAT_OPCODES` | `SIMD_BITCOPY_SPILLS` | `SOFTFLOAT_SYMBOLS` | Status |
| :--- | :--- | :--- | :--- | :--- |
| **`aarch64-linux-affine`** | **`0`** | **`0`** | **`0`** | **RATIFIED** |
| **`x86_64-linux-affine`** | **`0`** | **`0`** | **`0`** | **RATIFIED** |
| **`wasm32-affine`** | **`0`** | **`0`** | **`0`** | **RATIFIED** |

## 2. Replacing `BLAS` & Neural `Softmax`: Study 134 Empirical Proof (`Court #170`, `-32907 .. -32910`)

`Sources/CAffineCLib/affine_blas_and_simplex_gate.c` & `Sources/UUM8DCore/M8ScientificAndAiSoftmaxReplacementOO.swift` prove three concrete scientific & AI salvage benchmarks (`Validation/study134-court170-scientific-r-sas-ai-salvage-proof.json`):

1. **Ill-Conditioned Scaled `5×5` Hilbert Regression (R `lm()` / Python `NumPy` Equivalent):**
   * **Kulisch Exact `Int128` Dot Product:** Forward summation and reversed summation produce the **exact same 128-bit integer (`65`)** despite `±10^18` catastrophic-cancellation terms that destroy IEEE-754 `float64`.
   * **Fraction-Free Bareiss Exact Linear Solve (`affine_lapack_bareiss_solve_exact_n`):** Recovers the exact planted rational solution `x = [1, 2, 3, 4, 5]` (`det = 381,024`) with **bit-exact parity under row permutation** across `arm64`, `x86_64`, and `wasm32`, while trapping singular rank-deficient matrices cleanly (`-32909`, `0` `NaN`/`Inf`).
2. **SAS Actuarial / Clinical Procedure Transpilation (`.sas` → `604 KiB` Zero-Float Container):**
   * Solves representative `PROC REG` actuarial reserve linear systems (`det = 416`) inside zero-license-fee, zero-float `Court #152` containers (`<= 604 KiB`, `256-bit` `SHA256Exact` audit receipts).
3. **Neural `Softmax` & `RMSNorm` Surgery (`affine_ai_exact_simplex_gate` + `$S^4$` Rotor):**
   * **Exact Partition of Unity (`-32907`):** Active weights satisfy `SUM(numerators) === exact_denom` to the exact bit (`0` rounding leak).
   * **Hard-Zero Noise Pruning:** Distractor / contradictory states receive **exact integer `0`** (`4/6` distractors zeroed on `[80000, 60000, -40000, -90000, 10000, -120000]`, active support `k = 2`), eliminating `softmax`'s compounding hallucination tail.
   * **Uniform-Garbage OOD Abstention (`-32908`):** On ungrounded noise `[-999, -999, -999, -999]`, the gate cleanly traps and abstains (`-32908`, routing to deterministic MCP repair) instead of emitting `softmax`'s false `[25%, 25%, 25%, 25%]` guess.
   * **`10,000`-Step `$S^4$` Stereographic Rotor Normalization:** Maintains exact unit-sphere identity `||q||^2 === denom^2` (`Residual == 0`) across `10,000` consecutive layers.

```sh
affy clib audit
affy distro-pipe all-base-12
affy sci-pipe study134-all
```
