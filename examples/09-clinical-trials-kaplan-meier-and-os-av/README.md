# Starter #09 — Zero-Float Exact Rational Kaplan-Meier & `147:160` Audio Resampler (C11)

Cold-laptop reproducible (`< 2s`) zero-float C11 verification (`-mgeneral-regs-only`, `ARITH_FLOAT_OPCODES == 0`):

- **Exact Rational Kaplan-Meier Survival:** Computes `S(t) = 729/1000` (`729,000 ppm`) using `128-bit` Euclidean GCD reduction with zero IEEE-754 rounding drift, plus DSMB adverse-event stopping boundary and signature checks.
- **Exact `147:160` Integer Audio Resampler:** Maps `147` samples @ `44.1 kHz` (`2,352,000` Flicks) to `160` samples @ `48.0 kHz` using exact integer arithmetic.

## Build & Verify
```sh
sh ./build-and-verify.sh
```
