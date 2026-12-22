# Stage 2 Sovereign Upgrade (Opt-In After Day-0 Mastery)

Day-0 evaluation requires **zero installs, zero API keys, and zero custom drivers** (`affine-earth/vqbit-m8-s4:free`, live MCP courts at `https://affine.earth/language-invariant/mcp`, and native OS Guest WebDAV at `https://dav.affine.earth/`).

Once you have explored the ontologies, STEP AP242 CAD/CFD deliverables, GAMP 5 clinical courts, and the Agent Truth-Firewall, you can opt into any of the Stage-2 sovereign upgrades below:

## 1. Private `/99-Sovereign-Vault/<S4>/` Ring-3 Enclave & Isolated Git Remotes
- Bind your own hardware-attested `$S^4$` Keychain/Passkey locus (`Level 6: S4_ORIGIN_SOVEREIGN`) so your private repositories, documents, and `VQZ2` encrypted snapshots never touch shared commons.
- Point `git remote` and WebDAV `X-Affine-User` / bearer credentials at your isolated `/99-Sovereign-Vault/` prefix (enforced with strict `HTTP 404` isolation against all guests and other tenants).

## 2. Native Fixed-Disk OS Drivers (Heavy Local I/O & CoW Worktrees)
- **macOS (`arm64`):** Install `AffyStudioPro.app` + native `FSKit` / `NSFileProviderReplicatedExtension` (`00-Apps-And-Clients/01-macos-fskit-and-fileprovider/`).
- **Windows 11 (`x64` / `arm64`):** Install the WinFsp fixed-drive MSI/MSIX kit (`00-Apps-And-Clients/03-windows-winfsp-fixed-drive/`).
- **Linux (Debian 13 / `aarch64` & `x86_64`):** Mount via `fuse3` (`00-Apps-And-Clients/02-linux-fuse3-and-uki-boot/`).

## 3. Affine.Earth Seed Linux OS (`<= 96 MiB` `EROFS + dm-verity` UKI)
- Boot immutable bare-metal SBC/drone/robotics nodes or thin hypervisor microVMs (`Lima/VZ`, `KVM/QEMU`, `Firecracker`, `Hyper-V`) directly from a single shared `VQZ2ENC1` commons + per-entity `/99-Sovereign-Vault/` delta overlay (`453x` measured 16-VM footprint reduction).

## 4. Production Model Tiers (`/v1/models`)
Switch `"model"` in `.zed/settings.json` or `OPENAI_MODEL` once provisioned with a sovereign API key:
- `affine-earth/vqbit-m8-pro` — 8M In / 8M Out flagship zero-float (`FLOAT_OPCODES == 0`) reasoning & Gröbner proof substrate.
- `affine-earth/vqbit-m8-av` — 4M multimodal stream (`IOSurface` / `48 kHz Int16` Flicks lockstep).
- `affine-earth/vqbit-m8-decide` — Zero-float System-One fast verification court.

See the [Canonical Master Wiki](https://github.com/gaiaftcl-sudo/affine.earth.public/wiki) for full documentation.
