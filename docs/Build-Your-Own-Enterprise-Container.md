# Build Your Own Zero-Float Enterprise Container in 5 Minutes (`Court #152`)

> **Zero `Dockerfile` · Zero `/bin/sh` CVEs · `~604 KiB` Multi-Arch `FROM scratch` OCI v1.1 · `PodSecurity: restricted` (`uid: 65534`, `readOnlyRootFilesystem: true`) · Bit-Exact `arm64 == x86_64` Replay**

Instead of shipping a `1.2 GiB` Ubuntu/Python base image and fighting weekly CVE scanners, enterprise engineers define a deterministic container in **4 clean files** and build/ship in **3 commands**:

```text
my-enterprise-cell/
├── affine-cell.json          # Declarative spec: port, VRF table, 8Mi ceiling, RuntimeClass & DAX mounts
├── Sources/ServiceCell.c     # Zero-float C11 or Swift 6.4 subclass of M8EnterpriseContainerServiceObject
├── Data/rules.m8inv.json     # Read-only shared DAX domain rules / actuarial tables / clinical thresholds
└── deploy/k8s-deployment.yaml # Ready-to-apply AKS / EKS / GKE PodSecurity: restricted manifest
```

```sh
# 1. Scaffold any of the 4 enterprise reference templates
affy sdk init claims-reserve-cell --template actuarial-underwriting

# 2. Hermetic cross-compile (linux/amd64 + linux/arm64) + llvm-objdump 0-float gate -> ~604 KiB OCI v1.1 bundle
affy sdk build --target multiarch --tag affine.earth/samples/actuarial-claims:1.0.0

# 3. Verify bit-exact arm64 == x86_64 replay and apply to Kubernetes (AKS / EKS / GKE / Rancher)
affy sdk verify
kubectl apply -f examples/01-actuarial-claims-reserve/deploy/k8s-deployment.yaml
```

## Four Turnkey Enterprise Reference Templates (`examples/`)

| Template Directory | Target Buyer & Pain Solved | What It Computes (`ARITH_FLOAT_OPCODES == 0`) |
|---|---|---|
| [`examples/01-actuarial-claims-reserve`](https://github.com/gaiaftcl-sudo/affine.earth.public/tree/main/examples/01-actuarial-claims-reserve) | Property/Casualty & Reinsurance Carriers | Storm-surge & catastrophe reserves in exact `Int64` cents + basis points (`arm64 == x86_64` 7-year audit replay) |
| [`examples/02-clinical-gamp5-dosing-guard`](https://github.com/gaiaftcl-sudo/affine.earth.public/tree/main/examples/02-clinical-gamp5-dosing-guard) | Pharma, MedTech & Hospital Systems | FDA `21 CFR Part 11` / GAMP 5 renal-adjusted dosing & hard contraindication guard (`eGFR < 15` hold, `0` telemetry) |
| [`examples/03-tactical-swap-sensor-fusion`](https://github.com/gaiaftcl-sudo/affine.earth.public/tree/main/examples/03-tactical-swap-sensor-fusion) | Defense Primes & Unmanned Systems | `705.6 MHz` Flicks `$S^4$` Cayley attitude/guidance fusion (`Residual == 0`, boots on `8.7 MiB` Cattle ISO) |
| [`examples/04-sovereign-mcp-ledger-gateway`](https://github.com/gaiaftcl-sudo/affine.earth.public/tree/main/examples/04-sovereign-mcp-ledger-gateway) | Banks, Law Firms & Enterprise AI Teams | Double-entry accounting verifier (`sum(debits) == sum(credits)`) gating agent tool calls before DB commit |

*Related:* [[Home|Home]] · [[Universal Kubernetes & OCI Fabric|Universal-Kubernetes-And-OCI-Fabric]] · [[Actuarial & Clinical Auditability|Actuarial-And-Clinical-Auditability]]

## Zero-Install Cold-Laptop Verification (`< 10 Seconds`, `Court #156`)

Even on a brand-new laptop with nothing installed except `git` and `cc`/`clang`:

```sh
git clone --depth 1 https://github.com/gaiaftcl-sudo/affine.earth.public.git
cd affine.earth.public/examples/01-actuarial-claims-reserve && ./build-and-verify.sh
```

Every starter template compiles with `-mgeneral-regs-only` (or `-mno-sse -mno-mmx -mno-x87`), disassembles its own `.o` file to verify **`0` IEEE-754 floating-point opcodes**, and prints a **256-bit FIPS 180-4 `SHA256Exact` chained audit receipt** (`Court #155`). Optional SDK CLI installer: `curl -fsSL https://affine.earth/install-sdk.sh | sh`.
