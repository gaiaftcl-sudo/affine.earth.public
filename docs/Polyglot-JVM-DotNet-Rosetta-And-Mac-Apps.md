# Polyglot Zero-Float JVM, MIT `.NET` NativeAOT, Static Rosetta (`x86_64 <-> arm64`) & Legal 3-Pathway Mac App Support (`Courts #173–#174`)

> **Status:** Ratified in `v1.1.3-complete-174courts-polyglot-jvm-dotnet-rosetta-mac-os` (`174/174` Courts · `134` Studies · `100.00%` `llvm-cov` · `ARITH_FLOAT_OPCODES == 0`, `NON_ARITH_BITCOPY == 0`, `RWX_JIT_PAGES == 0`, `GPLV3_RING0 == 0`).

Affine Workstation & Server OS completes the universal runtime triad (**Linux + Windows + JVM + `.NET` + Cross-ISA Rosetta + macOS Apps**) while strictly enforcing `CPACR_EL1.FPEN = 0`, zero GPLv3 contamination in Ring-0, and full compliance with Apple's macOS Software License Agreement.

---

## 1. Universal Runtime & Legal Compatibility Matrix (`Courts #173–#174`)

| Ecosystem | Ring-0 Native Zero-Float Path (`ARITH_FLOAT == 0`, `FPEN = 0`) | Ring-2 Hardware-Fenced `vVM` Diode Path (`Court #162`) | Licensing & Legal Boundary |
| :--- | :--- | :--- | :--- |
| **1. JVM (`Java` / `Kotlin` / `Scala`)** | `affy jvm-aot`: Rewrites all 26 JVM float/double opcodes (`fadd`..`dcmpg`) to exact `Int64`/`Int128` `Q32.32` + `BigDecimal` (`AffineCLib` + `AffineBLAS`) and lowers via GraalVM `--tool:llvm-backend` (`-mgeneral-regs-only`, `< 5 ms` cold boot, `0` RWX JIT). | Unmodified OpenJDK 26 (Project Leyden) inside Ring-2 KVM `vVM` for dynamic-classloading JEE/Swing apps. | GPLv2 + Classpath Exception / Apache-2.0. |
| **2. `.NET` (`C#` / `F#`)** | `affy dotnet-aot`: Rewrites all 13 CIL float opcodes (`ldc.r4`..`stelem.r8`) onto exact 128-bit `System.Decimal` / `Int128` `$S^4$` intrinsics and compiles via **MIT `.NET NativeAOT` / `bflat`** (`clang -mgeneral-regs-only`, zero NuGet license traps). | Unmodified `.NET` CoreCLR + Avalonia/WPF inside Ring-2 `vVM` window diode. | MIT License (`.NET Runtime`, Roslyn, NativeAOT). |
| **3. Multi-ISA Rosetta (`x86_64 <-> arm64`)** | `affy rosetta-lift`: Pull-time static LLVM IR lifter translating zero-float foreign-ISA ELFs once at VFS OCI pull (`Court #141`) with Slot-7 `SHA256Exact` parity (`0` JIT jitter). | Apple Rosetta Linux `virtio` mount on Apple Silicon, or MIT `FEX-Emu` / `Box64` inside Ring-2 `vVM` on generic PCs. | Apache-2.0 with LLVM Exceptions + MIT (`FEX-Emu`). |
| **4. Mac Apps (`Swift` / `Mach-O` / `.app`)** | `affy mac-retarget`: Compiles Swift 6.4 / C / permissive Cocoa apps directly onto `AffineCLib` + `wlroots-pixman` under `SKIN_MACOS_AQUA` (`Court #172`). | **Apple Silicon (`Mac16,6`):** Legal `VZVirtualMachine` seamless `.app` window streaming (`-32922` enforces hardware SLA).<br>**Generic PCs:** Optional user-pulled Ring-2 `vVM` isolating GPLv3 `Darling` completely outside Ring-0 (`-32923`). | Enforces Apple macOS SLA & keeps GPLv3 strictly out of Ring-0. |

---

## 2. Statutory Trap Codes (`-32919 .. -32924`)

| Trap Code | Court | Enforced Invariant |
| :--- | :--- | :--- |
| **`-32919`** | `#173` | Blocks dynamic `PROT_WRITE \| PROT_EXEC` JIT pages or unsanitized `.jar`/`.dll`/`Mach-O` execution from entering Ring-0. |
| **`-32920`** | `#173` | Traps any residual JVM (`fadd`..`dcmpg`) or CIL (`conv.r4`/`conv.r8`) float opcode surviving AOT lowering, or cross-language digest drift. |
| **`-32921`** | `#173` | Traps unlifted foreign-ISA ELF64 execution in Ring-0 or `x86_64 <-> arm64` static Rosetta lift digest mismatch. |
| **`-32922`** | `#174` | **Apple macOS SLA Gate:** Hard-blocks macOS `.ipsw` virtualization on non-Apple hardware (`host_is_apple_silicon8 == 0`). |
| **`-32923`** | `#174` | **GPLv3 Ring-0 Quarantine:** Hard-blocks any GPLv3 `Darling` symbol from linking into Ring-0 Affine OS. |
| **`-32924`** | `#174` | Enforces exact `0xCAFEBABE` disambiguation (Apple Universal Fat `Mach-O` `nfat_arch 1..16` vs Java `.class` `major_version >= 45`). |

---

## 3. CLI & Cold-Laptop Verification

```sh
affy jvm-aot sample-actuarial.jar
affy dotnet-aot Affine.Earth.dll
affy rosetta-lift linux-x86_64-service.elf
affy mac-retarget AffineStudio.app
affy polyglot audit
```

Run the standalone 3-second C11 & dual-ISA verifier:
[`examples/06-polyglot-jvm-dotnet-rosetta-mac/`](https://github.com/gaiaftcl-sudo/affine.earth.public/tree/main/examples/06-polyglot-jvm-dotnet-rosetta-mac)
