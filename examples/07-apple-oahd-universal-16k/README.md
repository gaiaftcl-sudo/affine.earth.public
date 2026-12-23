# Enterprise Starter #07 — Apple-Transition Pattern `affy-oahd`, 16 KiB MMU Alignment & XPC Plugin Law (`Court #175`)

Cold-laptop reproducible (`< 2s`) zero-float C11 proof of Affine.Earth's `affy-oahd` universal binary loader:

- **Universal Slice Hierarchy:** Native Host-ISA Ring-0 (`[S4 NATIVE · 0-FLOAT]`) → Persistent `SHA256Exact` `oahd` AOT Vault Cache (`[AOT LIFTED · 0-FLOAT]`) → Out-of-Process Ring-2 `vVM` Diode (`[RING-2 QUARANTINE vVM]`).
- **Apple XPC Plugin Law (`-32925`):** Hard-blocks Ring-0 zero-float processes from `dlopen`-ing float `.so` plugins in-process.
- **Persistent Install-Time AOT Cache (`-32926`):** Eliminates runtime JIT translation on hot boots.
- **16 KiB MMU Page Alignment (`-32927`, `-Wl,-z,max-page-size=16384`):** Guarantees zero-copy `EROFS` `DAX` `mmap` across Apple Silicon (`16K`), Android 15/16+ (`16K`), and `x86_64` (`4K`).
- **Per-Thread `FPEN=0` Context Bit (`-32928`):** Hardware-traps floating-point execution on every Ring-0 thread.

```sh
sh build-and-verify.sh
```
