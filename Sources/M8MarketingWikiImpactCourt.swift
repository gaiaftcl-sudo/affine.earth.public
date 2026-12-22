// Sources/UUM8DVFS/M8MarketingWikiImpactCourt.swift
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
//
// Court #151 — Marketing MoE (`MKT_MOE`) Public Wiki Buyer-Funnel, SEO `docs/` Mirror,
// Visual Asset / HTTP-200 Link Verification & Zero-Python GitHub Linguist Gate.
// Pure Swift 6.4 · Zero Foundation · ARITH_FLOAT_OPCODES == 0 · NON_ARITH_BITCOPY == 0.
// Deconflicted Trap Codes: -32845 .. -32848 (zero overlap with Courts #149/#150).

/// 16-byte Marketing MoE Public Wiki & Repo Conversion Audit Receipt (size == 16, stride == 16, zero padding).
public struct M8MarketingWikiAuditReceipt16B: Sendable, Equatable {
    public let verifyScriptLineInHome16: UInt16   // Line number where `verify-60sec.sh` appears in Home.md (must be 1..120)
    public let playCtaLineInHome16: UInt16        // Line number where `https://affine.earth/play/` appears in Home.md (must be 1..120)
    public let mirroredDocsPagesCount16: UInt16   // Curated Wiki pages mirrored into `affine.earth.public/docs/` (must be >= 6)
    public let verifiedVisualsCount16: UInt16     // Embedded SVG/PNG/WebP visual assets across top-level buyer pages (>= 3)
    public let brokenExternalLinksCount16: UInt16 // Must equal 0 (every external URL returned HTTP 200)
    public let linguistPythonBps16: UInt16        // Basis points of Python detected by GitHub Linguist (must equal 0!)
    public let reserved16: UInt16                 // Exact 16-byte GPR alignment (size == 16, stride == 16)
    public let funnelFlags8: UInt8                // bit0=tcoTableAboveFold, bit1=fourPersonaTracks, bit2=readmeSynced, bit3=gitattributesClean == 0x0F
    public let personaTracksCount8: UInt8         // Must be >= 4 (Defense, Actuarial/GAMP5, K8s/Cloud, Cobot Worlds)

    public init(
        verifyScriptLineInHome16: UInt16,
        playCtaLineInHome16: UInt16,
        mirroredDocsPagesCount16: UInt16,
        verifiedVisualsCount16: UInt16,
        brokenExternalLinksCount16: UInt16 = 0,
        linguistPythonBps16: UInt16 = 0,
        funnelFlags8: UInt8 = 0x0F,
        personaTracksCount8: UInt8 = 4
    ) {
        self.verifyScriptLineInHome16 = verifyScriptLineInHome16
        self.playCtaLineInHome16 = playCtaLineInHome16
        self.mirroredDocsPagesCount16 = mirroredDocsPagesCount16
        self.verifiedVisualsCount16 = verifiedVisualsCount16
        self.brokenExternalLinksCount16 = brokenExternalLinksCount16
        self.linguistPythonBps16 = linguistPythonBps16
        self.reserved16 = 0
        self.funnelFlags8 = funnelFlags8
        self.personaTracksCount8 = personaTracksCount8
    }
}

public enum M8MarketingWikiImpactCourt {
    /// Deconflicted Trap Codes (-32845 .. -32848).
    public static let gateWikiMissingAboveFold60SecVerifyOrPlayCta: Int32 = -32845
    public static let gateGithubWikiNoIndexTrapUnmirrored: Int32          = -32846
    public static let gateGithubLinguistPythonMisattribution: Int32       = -32847
    public static let gateMissingRealScreenshotsOrBrokenWikiLinks: Int32  = -32848

    public static func ratifyPublicWikiAndRepoConversion(receipt: M8MarketingWikiAuditReceipt16B) -> Int32 {
        // 1. Above-the-fold 60-sec verify + live /play/ CTA + Executive TCO table + 4 Persona tracks (-32845)
        guard receipt.verifyScriptLineInHome16 > 0 &&
              receipt.verifyScriptLineInHome16 <= 120 &&
              receipt.playCtaLineInHome16 > 0 &&
              receipt.playCtaLineInHome16 <= 120 &&
              (receipt.funnelFlags8 & 0x03) == 0x03 &&
              receipt.personaTracksCount8 >= 4 else {
            return gateWikiMissingAboveFold60SecVerifyOrPlayCta
        }

        // 2. Break GitHub Wiki noindex SEO black hole: mirror curated pages to `docs/` & sync root `README.md` (-32846)
        guard receipt.mirroredDocsPagesCount16 >= 6 &&
              (receipt.funnelFlags8 & 0x04) != 0 else {
            return gateGithubWikiNoIndexTrapUnmirrored
        }

        // 3. Zero-Python GitHub Linguist / Glama.ai badge hygiene (Swift 6.4 / C11 only) (-32847)
        guard receipt.linguistPythonBps16 == 0 &&
              (receipt.funnelFlags8 & 0x08) != 0 else {
            return gateGithubLinguistPythonMisattribution
        }

        // 4. Verified visual diagrams/screenshots & zero broken HTTP links (-32848)
        guard receipt.verifiedVisualsCount16 >= 3 &&
              receipt.brokenExternalLinksCount16 == 0 else {
            return gateMissingRealScreenshotsOrBrokenWikiLinks
        }

        return 0
    }
}
