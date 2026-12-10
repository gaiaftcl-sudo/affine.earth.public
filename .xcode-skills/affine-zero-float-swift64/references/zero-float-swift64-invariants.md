# Zero-Float Swift 6.4 & Embedded Swift Wasm32 Invariants

This reference defines the exact arithmetic, ownership, and binary-verification invariants enforced across Affine.Earth's pure Swift 6.4 server (`aarch64` Linux) and client (`wasm32-unknown-none-wasm`) runtimes.

## 1. Exact Integer & Rational Rings (Zero IEEE-754 Drift)

IEEE-754 floating-point addition is non-associative and loses precision far from the origin. Every deterministic kernel replaces floating-point arithmetic with exact algebraic representations:

- **Exact Scalars:** `Int64`, `UInt64`, `Int128`, `UInt128`, and exact reduced fractions `(num: Int64, den: Int64)` / arbitrary-precision `BigRat` with cross-multiplication ordinal comparisons (`a * d < c * b`).
- **Financial & Metering Ledgers:** Micro-USD (`10^-6` USD) and pico-USD (`10^-12` USD) integers using `UInt128` for 18-decimal ERC-20 (`FIDD`, `EURCV`, `RLUSD`) normalization (`raw / 10^12`).
- **Exact Temporal Clock (`705,600,000 Hz` Flicks):** Divides evenly across `24/25/30/48/50/60/90/120 fps` cinema, `44.1/48/96/192 kHz` PCM audio, and `DSD64` (`250` Flicks/sample) with zero fractional drift.
- **Exact Unitary Rotors (`CAY(p, q)`):** Parameterize orthogonal rotations via `(p^2 - q^2, 2pq) / (p^2 + q^2)` satisfying `a^2 + b^2 - d^2 == 0` identically (`Residual == 0`), avoiding trigonometric rounding drift.

## 2. Swift 6.4 Ownership & Zero-Allocation Streaming

- **Linear Non-Copyable State (`~Copyable`):** Enforce single-owner state transitions with `consuming` and `borrowing` parameters so state cannot be silently aliased or leaked across requests.
- **Zero-Heap Volatile Buffers (`InlineArray`, `RawSpan`, `OutputRawSpan`):** Keep request payloads and Wasm32 scratch arenas in fixed stack/BSS buffers (zero `malloc`, zero disk spill, immediate volatile RAM zeroization — `strict-0s-volatile-ram` ZDR).
- **Embedded Swift Wasm32 Portability:**
  - Compile with `-target wasm32-unknown-none-wasm -enable-experimental-feature Embedded -swift-version 6 -wmo -Osize`.
  - Keep `Int64(...)` explicit on constants exceeding `Int32.max` for 32-bit Wasm parity.
  - Avoid `SIMD2<Int64>` bit-sign idioms that LLVM lowers to vector `fneg` instructions.

## 3. Mandatory Binary ISA Audit Gates

Every production Mach-O, Linux ELF `aarch64`, and Embedded Swift `Wasm32` artifact must satisfy:

- `OBJ_FLOAT_OPCODES == 0`
- `ELF_FLOAT_OPCODES == 0` and `RAW_FNEG_COUNT == 0`
- `WASM_FLOAT_OPCODES == 0` (`llvm-objdump -d` shows zero `f32.*` / `f64.*` arithmetic opcodes)
- `SOFT_FLOAT_SYMBOLS == 0` and `MUSL_REFS == 0`
- `N_wrong == 0` (exact proof closure or explicit `AGENT_05` constructive impossibility witness)
- `0 / 24` $S_4$ option-order permutation flips on decision courts
