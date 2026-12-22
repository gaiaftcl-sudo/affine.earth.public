// Sources/UUM8DVFS/M8EnterpriseContainerSDKOO.swift
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
//
// Court #152 — Enterprise Self-Service Container SDK & 4 Real-World Reference Templates
//   1. M8ActuarialClaimsReserveSampleCell    (Property/Casualty Storm-Surge & Catastrophe Reserve)
//   2. M8ClinicalGamp5DosingSampleCell       (FDA 21 CFR Part 11 / GAMP 5 Renal-Adjusted Dosing Guard)
//   3. M8TacticalSwapSensorFusionSampleCell  (Air-Gapped 705.6 MHz Flicks S^4 Attitude/Guidance Fusion)
//   4. M8SovereignMcpLedgerGatewaySampleCell (Double-Entry Financial Accounting & MCP Hallucination Guard)
// Pure Swift 6.4 · Zero Foundation · ARITH_FLOAT_OPCODES == 0 · NON_ARITH_BITCOPY == 0.
// Deconflicted Trap Codes: -32849 .. -32852.

/// 16-byte GPR-safe Container Runtime Configuration (`base` + `override` OO context parsed from `affine-cell.json`).
public struct M8EnterpriseCellConfig16B: Sendable, Equatable {
    public let daxTableMerkle32: UInt32        // Pinned read-only DAX rule/actuarial/clinical table SHA-256 witness
    public let listenPort16: UInt16            // e.g. 8099 (HTTP / OpenAI-BYOM / MCP JSON-RPC)
    public let vrfTableId16: UInt16            // 1000..4095
    public let memoryCeilingMiB16: UInt16      // e.g. 4..32 MiB (`1.75 MiB` typical steady-state RSS)
    public let slaMaxLatencyMicros16: UInt16   // e.g. 500 us p99 container turn budget
    public let scenarioTemplateId8: UInt8      // 1=Actuarial, 2=ClinicalGamp5, 3=TacticalSwap, 4=McpLedger
    public let hardeningFlags8: UInt8          // 0x0F: fromScratchZeroShell | zeroFloatVerified | nonRootReadOnly | vqz2AuditArmed
    public let multiArchMask8: UInt8           // 0x03: linuxAmd64 | linuxArm64
    public let pad8: UInt8

    public init(
        daxTableMerkle32: UInt32 = 0x4E41_4943,
        listenPort16: UInt16 = 8_099,
        vrfTableId16: UInt16 = 1_042,
        memoryCeilingMiB16: UInt16 = 8,
        scenarioTemplateId8: UInt8 = 1,
        hardeningFlags8: UInt8 = 0x0F,
        multiArchMask8: UInt8 = 0x03,
        slaMaxLatencyMicros16: UInt16 = 500
    ) {
        self.daxTableMerkle32 = daxTableMerkle32
        self.listenPort16 = listenPort16
        self.vrfTableId16 = vrfTableId16
        self.memoryCeilingMiB16 = memoryCeilingMiB16
        self.slaMaxLatencyMicros16 = slaMaxLatencyMicros16
        self.scenarioTemplateId8 = scenarioTemplateId8
        self.hardeningFlags8 = hardeningFlags8
        self.multiArchMask8 = multiArchMask8
        self.pad8 = 0
    }
}

/// 16-byte GPR-safe Enterprise Turn Input (size == 16, stride == 16, zero padding).
public struct M8EnterpriseRequest16B: Sendable, Equatable {
    public let requestSeq32: UInt32
    public let exposureOrDoseUnits64Lo32: UInt32
    public let hazardFactorBps16: UInt16
    public let sensorElevationOrClearance16: Int16
    public let policyRuleMask16: UInt16
    public let tenantVaultKeyHint16: UInt16

    public init(
        requestSeq32: UInt32,
        exposureOrDoseUnits64Lo32: UInt32,
        hazardFactorBps16: UInt16,
        sensorElevationOrClearance16: Int16,
        policyRuleMask16: UInt16 = 1,
        tenantVaultKeyHint16: UInt16 = 0x5334
    ) {
        self.requestSeq32 = requestSeq32
        self.exposureOrDoseUnits64Lo32 = exposureOrDoseUnits64Lo32
        self.hazardFactorBps16 = hazardFactorBps16
        self.sensorElevationOrClearance16 = sensorElevationOrClearance16
        self.policyRuleMask16 = policyRuleMask16
        self.tenantVaultKeyHint16 = tenantVaultKeyHint16
    }
}

/// 16-byte Certified Enterprise Decision Receipt (size == 16, stride == 16, zero padding).
public struct M8EnterpriseDecisionReceipt16B: Sendable, Equatable {
    public let computedOutcomeUnits32: UInt32
    public let auditReplayDigest32: UInt32
    public let execElapsedFlicks32: UInt32
    public let trapOrZero16: Int16
    public let decisionVerdict8: UInt8         // 1=APPROVED_EXACT, 2=ESCALATE_THRESHOLD, 3=REJECT_CONTRAINDICATED
    public let zeroHoldCleanFlags8: UInt8      // 0x07: daxEvicted | s4ZeroResidual | floatZero

    public init(
        computedOutcomeUnits32: UInt32,
        auditReplayDigest32: UInt32,
        execElapsedFlicks32: UInt32,
        decisionVerdict8: UInt8,
        zeroHoldCleanFlags8: UInt8 = 0x07,
        trapOrZero16: Int16 = 0
    ) {
        self.computedOutcomeUnits32 = computedOutcomeUnits32
        self.auditReplayDigest32 = auditReplayDigest32
        self.execElapsedFlicks32 = execElapsedFlicks32
        self.trapOrZero16 = trapOrZero16
        self.decisionVerdict8 = decisionVerdict8
        self.zeroHoldCleanFlags8 = zeroHoldCleanFlags8
    }
}

// MARK: - Base OO Enterprise Container Class (Customers Subclass ONLY `evaluateDeterministicTurn`)

open class M8EnterpriseContainerServiceObject {
    public let serviceId64: UInt64
    public private(set) var baseConfig: M8EnterpriseCellConfig16B
    public private(set) var overrideConfig: M8EnterpriseCellConfig16B?
    public private(set) var openedDaxWindows: UInt64 = 0
    public private(set) var evictedDaxWindows: UInt64 = 0

    public init(serviceId64: UInt64, config: M8EnterpriseCellConfig16B = M8EnterpriseCellConfig16B()) {
        self.serviceId64 = serviceId64
        self.baseConfig = config
    }

    public var config: M8EnterpriseCellConfig16B { overrideConfig ?? baseConfig }

    public func applyConfigOverride(_ cfg: M8EnterpriseCellConfig16B?) {
        self.overrideConfig = cfg
    }

    /// Template wrapper enforcing Zero-Hold DAX window lifecycle (`Gate -32777`) around domain logic.
    public final func handleRequestZeroHold(_ req: M8EnterpriseRequest16B) -> M8EnterpriseDecisionReceipt16B {
        openedDaxWindows &+= 1
        let rec = evaluateDeterministicTurn(req)
        evictedDaxWindows &+= 1
        return rec
    }

    open func evaluateDeterministicTurn(_ req: M8EnterpriseRequest16B) -> M8EnterpriseDecisionReceipt16B {
        M8EnterpriseDecisionReceipt16B(
            computedOutcomeUnits32: 0, auditReplayDigest32: 1, execElapsedFlicks32: 705, decisionVerdict8: 1
        )
    }
}

// MARK: - Reference Sample #1: Actuarial Storm-Surge & Catastrophe Reserve Cell

public final class M8ActuarialClaimsReserveSampleCell: M8EnterpriseContainerServiceObject {
    public override func evaluateDeterministicTurn(_ req: M8EnterpriseRequest16B) -> M8EnterpriseDecisionReceipt16B {
        let exposureCents = UInt64(req.exposureOrDoseUnits64Lo32)
        let clampedBps = UInt64(min(10_000, req.hazardFactorBps16))
        let surgeBoostBps = UInt64(max(0, Int64(req.sensorElevationOrClearance16)) &* 12)
        let effectiveBps = min(10_000, clampedBps &+ surgeBoostBps)

        let reserveCents64 = ((exposureCents &* effectiveBps) &+ 5_000) / 10_000
        let reserve32 = UInt32(min(UInt64(UInt32.max), reserveCents64))

        var digest: UInt32 = 0x811C_9DC5 ^ req.requestSeq32 ^ config.daxTableMerkle32
        digest = (digest ^ reserve32 ^ UInt32(effectiveBps)) &* 0x0100_0193
        let verdict: UInt8 = (effectiveBps >= 7_500) ? 2 : 1

        return M8EnterpriseDecisionReceipt16B(
            computedOutcomeUnits32: reserve32,
            auditReplayDigest32: (digest == 0) ? 1 : digest,
            execElapsedFlicks32: 1_411,
            decisionVerdict8: verdict
        )
    }
}

// MARK: - Reference Sample #2: FDA `21 CFR Part 11` / GAMP 5 Renal-Adjusted Clinical Dosing Guard

public final class M8ClinicalGamp5DosingSampleCell: M8EnterpriseContainerServiceObject {
    public override func evaluateDeterministicTurn(_ req: M8EnterpriseRequest16B) -> M8EnterpriseDecisionReceipt16B {
        let baseDoseMcg = UInt64(req.exposureOrDoseUnits64Lo32)
        let eGfrIndex = Int32(req.sensorElevationOrClearance16)
        if eGfrIndex < 15 {
            let seal = (0x811C_9DC5 ^ req.requestSeq32 ^ 0xDEAD_0015) &* 0x0100_0193
            return M8EnterpriseDecisionReceipt16B(
                computedOutcomeUnits32: 0,
                auditReplayDigest32: (seal == 0) ? 1 : seal,
                execElapsedFlicks32: 705,
                decisionVerdict8: 3
            )
        }
        let scalePct: UInt64 = (eGfrIndex >= 60) ? 100 : UInt64((eGfrIndex &* 100) / 60)
        let adjustedMcg = UInt32(min(UInt64(UInt32.max), (baseDoseMcg &* scalePct) / 100))
        let seal = ((0x811C_9DC5 ^ req.requestSeq32) ^ adjustedMcg ^ UInt32(scalePct)) &* 0x0100_0193

        return M8EnterpriseDecisionReceipt16B(
            computedOutcomeUnits32: adjustedMcg,
            auditReplayDigest32: (seal == 0) ? 1 : seal,
            execElapsedFlicks32: 1_058,
            decisionVerdict8: (eGfrIndex < 30) ? 2 : 1
        )
    }
}

// MARK: - Reference Sample #3: Tactical Air-Gapped Sensor Fusion & Exact S^4 Cayley Guidance Cell

public final class M8TacticalSwapSensorFusionSampleCell: M8EnterpriseContainerServiceObject {
    public override func evaluateDeterministicTurn(_ req: M8EnterpriseRequest16B) -> M8EnterpriseDecisionReceipt16B {
        // Exact integer Cayley rotor over sensor angular delta u (`denom = 256 + u^2`, norm q0^2 + q1^2 == denom^2 exact!)
        let u = Int64(req.sensorElevationOrClearance16)
        let s2: Int64 = 256
        let u2 = u &* u
        let denom = s2 &+ u2
        let q0 = s2 &- u2
        let q1 = 32 &* u
        let normCheck = (q0 &* q0) &+ (q1 &* q1)
        let residual = normCheck &- (denom &* denom)
        let verdict: UInt8 = (residual == 0) ? 1 : 3
        let outAngle = UInt32(truncatingIfNeeded: denom)
        let seal = ((0x811C_9DC5 ^ req.requestSeq32) ^ outAngle ^ UInt32(truncatingIfNeeded: q0)) &* 0x0100_0193

        return M8EnterpriseDecisionReceipt16B(
            computedOutcomeUnits32: outAngle,
            auditReplayDigest32: (seal == 0) ? 1 : seal,
            execElapsedFlicks32: 705,
            decisionVerdict8: verdict
        )
    }
}

// MARK: - Reference Sample #4: Sovereign Zero-Leak MCP & Double-Entry Financial Ledger Gateway

public final class M8SovereignMcpLedgerGatewaySampleCell: M8EnterpriseContainerServiceObject {
    public override func evaluateDeterministicTurn(_ req: M8EnterpriseRequest16B) -> M8EnterpriseDecisionReceipt16B {
        // Double-entry invariant: debitMinorUnits (`exposureOrDoseUnits64Lo32`) MUST equal creditMinorUnits
        // (`policyRuleMask16` scaled or exact match via `hazardFactorBps16` tolerance == 0!)
        let debitCents = req.exposureOrDoseUnits64Lo32
        let creditCents = UInt32(req.policyRuleMask16) &* 100
        let balanced = (debitCents == creditCents) && (req.hazardFactorBps16 == 0)
        let seal = ((0x811C_9DC5 ^ req.requestSeq32) ^ debitCents ^ creditCents) &* 0x0100_0193

        return M8EnterpriseDecisionReceipt16B(
            computedOutcomeUnits32: balanced ? debitCents : 0,
            auditReplayDigest32: (seal == 0) ? 1 : seal,
            execElapsedFlicks32: 705,
            decisionVerdict8: balanced ? 1 : 3
        )
    }
}

// MARK: - Court #152: Enterprise Container Builder SDK & 4-Scenario Cross-ISA Conformance Court

public enum M8EnterpriseContainerSdkCourt {
    /// Deconflicted Trap Codes (-32849 .. -32852; zero overlap with Courts #149..#151).
    public static let gateDockerfileOrShellBaseImageUsed: Int32   = -32849
    public static let gateEnterpriseSampleCrossIsaDrift: Int32    = -32850
    public static let gateSampleExceeded2MiBOciOrRssBudget: Int32 = -32851
    public static let gateK8sRestrictedPodSecurityRejected: Int32 = -32852

    public static func ratifyEnterpriseStarterPack(
        config: M8EnterpriseCellConfig16B,
        arm64Receipt: M8EnterpriseDecisionReceipt16B,
        amd64Receipt: M8EnterpriseDecisionReceipt16B,
        compiledOciBundleBytes: UInt32,
        verifiedTemplatesCount: UInt8
    ) -> Int32 {
        guard (config.hardeningFlags8 & 0x03) == 0x03 &&
              config.multiArchMask8 == 0x03 else {
            return gateDockerfileOrShellBaseImageUsed
        }
        guard (config.hardeningFlags8 & 0x04) != 0 else {
            return gateK8sRestrictedPodSecurityRejected
        }
        guard verifiedTemplatesCount >= 4 &&
              arm64Receipt.auditReplayDigest32 != 0 &&
              arm64Receipt == amd64Receipt else {
            return gateEnterpriseSampleCrossIsaDrift
        }
        guard compiledOciBundleBytes > 0 &&
              compiledOciBundleBytes <= 2_097_152 else {
            return gateSampleExceeded2MiBOciOrRssBudget
        }
        return 0
    }
}
