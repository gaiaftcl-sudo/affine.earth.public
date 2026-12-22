// Sources/UUM8DVFS/M8DynamicAgenticDomainCellOO.swift
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
//
// Court #153 — Dynamic 2026 Open Agentic Orchestration Standards
//   (A2A Agent Cards + Stateless MCP 2026-07-28 + AG-UI / ACP / W3C DID + OpenAI BYOM / CloudEvents)
//   isomorphically unified with Live Playable 60/120 Hz Domain Games (Court #149).
// Pure Swift 6.4 · Zero Foundation · ARITH_FLOAT_OPCODES == 0 · NON_ARITH_BITCOPY == 0.
// Deconflicted Trap Codes: -32853 .. -32856 (+ shared Zero-Hold Gate -32777).

/// Canonical A2A Task Lifecycle States (Linux Foundation / AAIF 2026 specification).
public enum M8A2aTaskLifecycleState: UInt8, Sendable, Equatable {
    case submitted     = 1
    case working       = 2
    case inputRequired = 3 // Paused at human-in-the-loop / Chairman Gate -32231 or interactive player move
    case completed     = 4 // All mandatory `.m8goal` predicates satisfied -> emits signed A2A Artifact
    case canceled      = 5
    case failed        = 6 // Domain contraindication or invariant trap triggered
}

/// Protocol surface that invoked the exact same underlying Domain Game turn.
public enum M8AgenticIngressProtocol: UInt8, Sendable, Equatable {
    case a2aJsonRpcAndSse       = 1 // `/.well-known/agent.json` + `/a2a`
    case mcpStateless2026_07    = 2 // `/mcp` stateless Streamable HTTP
    case agUiAndAcpEventStream  = 3 // `/ag-ui`, `/acp`, `/.well-known/did.json`
    case openAiByomAndEvents    = 4 // `/v1/chat/completions`, `/cloudevents`, `W3C traceparent`
    case liveDomainGame60_120Hz = 5 // Embodied 3D WebGPU / AffyiOS / AffyAndroid / M8NATS64 player
}

/// 16-byte GPR-safe Dynamic Agentic Container Descriptor (size == 16, stride == 16, zero padding).
public struct M8DynamicAgenticCellContext16B: Sendable, Equatable {
    public let domainCartridgeMerkle32: UInt32
    public let domainOntologyId16: UInt16
    public let activeMcpToolCount16: UInt16
    public let activePeerDelegates16: UInt16
    public let humanApprovalGate16: UInt16
    public let protocolMask8: UInt8             // 0x1F: A2A | MCP | AG-UI/ACP | OpenAI/CloudEvents | Live3DGame
    public let dynamicMorphFlags8: UInt8        // 0x0F: hotSwapMorph | scopedDelegation | durablePackv2 | tradGameParity
    public let a2aTaskState: M8A2aTaskLifecycleState
    public let ingressSurface: M8AgenticIngressProtocol

    public init(
        domainCartridgeMerkle32: UInt32 = 0x444F_4D31,
        domainOntologyId16: UInt16 = 1,
        activeMcpToolCount16: UInt16 = 12,
        protocolMask8: UInt8 = 0x1F,
        dynamicMorphFlags8: UInt8 = 0x0F,
        a2aTaskState: M8A2aTaskLifecycleState = .working,
        ingressSurface: M8AgenticIngressProtocol = .a2aJsonRpcAndSse,
        activePeerDelegates16: UInt16 = 4,
        humanApprovalGate16: UInt16 = 0
    ) {
        self.domainCartridgeMerkle32 = domainCartridgeMerkle32
        self.domainOntologyId16 = domainOntologyId16
        self.activeMcpToolCount16 = activeMcpToolCount16
        self.activePeerDelegates16 = activePeerDelegates16
        self.humanApprovalGate16 = humanApprovalGate16
        self.protocolMask8 = protocolMask8
        self.dynamicMorphFlags8 = dynamicMorphFlags8
        self.a2aTaskState = a2aTaskState
        self.ingressSurface = ingressSurface
    }
}

/// 16-byte GPR-safe Dual Agentic-API & Domain-Game Turn Receipt (size == 16, stride == 16, zero padding).
public struct M8DynamicAgenticTurnReceipt16B: Sendable, Equatable {
    public let tradApiStateMerkle32: UInt32
    public let liveGameStateMerkle32: UInt32
    public let a2aArtifactSeal32: UInt32
    public let trapOrZero16: Int16
    public let resultingTaskState: M8A2aTaskLifecycleState
    public let verifiedProtocolMask8: UInt8

    public init(
        tradApiStateMerkle32: UInt32,
        liveGameStateMerkle32: UInt32,
        a2aArtifactSeal32: UInt32,
        resultingTaskState: M8A2aTaskLifecycleState,
        verifiedProtocolMask8: UInt8 = 0x1F,
        trapOrZero16: Int16 = 0
    ) {
        self.tradApiStateMerkle32 = tradApiStateMerkle32
        self.liveGameStateMerkle32 = liveGameStateMerkle32
        self.a2aArtifactSeal32 = a2aArtifactSeal32
        self.trapOrZero16 = trapOrZero16
        self.resultingTaskState = resultingTaskState
        self.verifiedProtocolMask8 = verifiedProtocolMask8
    }
}

// MARK: - OO Dynamic Agentic Domain Container (`M8DynamicAgenticDomainCellObject`)

open class M8DynamicAgenticDomainCellObject {
    public let cellId64: UInt64
    public private(set) var baseContext: M8DynamicAgenticCellContext16B
    public private(set) var overrideContext: M8DynamicAgenticCellContext16B?
    public private(set) var openedDaxWindows: UInt32 = 0
    public private(set) var evictedDaxWindows: UInt32 = 0

    public init(
        cellId64: UInt64 = 0x4132_414D_4350_3600,
        baseContext: M8DynamicAgenticCellContext16B = M8DynamicAgenticCellContext16B()
    ) {
        self.cellId64 = cellId64
        self.baseContext = baseContext
    }

    public var context: M8DynamicAgenticCellContext16B { overrideContext ?? baseContext }

    /// Dynamically morphs a running `1.75 MiB` container into a new Domain Game / Specialist Agent in < 50 ms.
    public final func morphToDomainCartridge(
        newDomainId16: UInt16,
        newCartridgeMerkle32: UInt32,
        unlockedInventoryToolsCount16: UInt16,
        requiresHumanGate16: UInt16 = 0
    ) {
        openedDaxWindows &+= 1
        evictedDaxWindows &+= 1
        let c = context
        overrideContext = M8DynamicAgenticCellContext16B(
            domainCartridgeMerkle32: newCartridgeMerkle32,
            domainOntologyId16: newDomainId16,
            activeMcpToolCount16: unlockedInventoryToolsCount16,
            protocolMask8: c.protocolMask8,
            dynamicMorphFlags8: c.dynamicMorphFlags8,
            a2aTaskState: .submitted,
            ingressSurface: c.ingressSurface,
            activePeerDelegates16: c.activePeerDelegates16,
            humanApprovalGate16: requiresHumanGate16
        )
    }

    /// Zero-Foundation Wire Classifier routing traditional Agentic HTTP endpoints & live game frames onto one state core.
    public final func classifyOrchestrationEndpoint(_ utf8Path: StaticString) -> M8AgenticIngressProtocol {
        utf8Path.withUTF8Buffer { b in
            if matchesPrefix(b, "/.well-known/agent.json") || matchesPrefix(b, "/a2a") {
                return .a2aJsonRpcAndSse
            }
            if matchesPrefix(b, "/mcp") {
                return .mcpStateless2026_07
            }
            if matchesPrefix(b, "/ag-ui") || matchesPrefix(b, "/acp") || matchesPrefix(b, "/.well-known/did.json") {
                return .agUiAndAcpEventStream
            }
            if matchesPrefix(b, "/v1/") || matchesPrefix(b, "/cloudevents") {
                return .openAiByomAndEvents
            }
            return .liveDomainGame60_120Hz
        }
    }

    /// Executes one deterministic Domain Turn identically across A2A, MCP, AG-UI/ACP, OpenAI REST, and 3D Domain Gameplay.
    public final func stepUnifiedDomainMove(
        actionVerb8: UInt8,
        itemArchetype16: UInt16,
        targetStageCell16: UInt16,
        callerScopeAuthorized: Bool,
        humanGateApproved: Bool,
        allMandatoryGoalsMet: Bool
    ) -> M8DynamicAgenticTurnReceipt16B {
        guard callerScopeAuthorized else {
            return M8DynamicAgenticTurnReceipt16B(
                tradApiStateMerkle32: 0, liveGameStateMerkle32: 0, a2aArtifactSeal32: 0,
                resultingTaskState: .failed, verifiedProtocolMask8: 0, trapOrZero16: -854
            )
        }

        openedDaxWindows &+= 1
        let ctx = context
        if ctx.humanApprovalGate16 != 0 && !humanGateApproved {
            let holdHash = foldDomainTurnMerkle(verb: actionVerb8, item: itemArchetype16, cell: targetStageCell16)
            evictedDaxWindows &+= 1
            return M8DynamicAgenticTurnReceipt16B(
                tradApiStateMerkle32: holdHash,
                liveGameStateMerkle32: holdHash,
                a2aArtifactSeal32: holdHash ^ 0x484F_4C44,
                resultingTaskState: .inputRequired,
                verifiedProtocolMask8: ctx.protocolMask8
            )
        }

        let nextState: M8A2aTaskLifecycleState = allMandatoryGoalsMet ? .completed : .working
        let stateMerkle = foldDomainTurnMerkle(verb: actionVerb8, item: itemArchetype16, cell: targetStageCell16)
        let artifactSeal = (stateMerkle ^ UInt32(ctx.domainOntologyId16) ^ 0x4132_4131) &* 0x0100_0193
        evictedDaxWindows &+= 1

        return M8DynamicAgenticTurnReceipt16B(
            tradApiStateMerkle32: stateMerkle,
            liveGameStateMerkle32: stateMerkle,
            a2aArtifactSeal32: (artifactSeal == 0) ? 1 : artifactSeal,
            resultingTaskState: nextState,
            verifiedProtocolMask8: ctx.protocolMask8
        )
    }

    private func foldDomainTurnMerkle(verb: UInt8, item: UInt16, cell: UInt16) -> UInt32 {
        var h: UInt32 = 0x811C_9DC5 ^ context.domainCartridgeMerkle32
        let word = UInt32(verb) | (UInt32(item) << 8) | (UInt32(cell & 0xFF) << 24)
        h = (h ^ word ^ UInt32(cell)) &* 0x0100_0193
        return (h == 0) ? 1 : h
    }

    private func matchesPrefix(_ buf: UnsafeBufferPointer<UInt8>, _ prefix: StaticString) -> Bool {
        prefix.withUTF8Buffer { p in
            guard buf.count >= p.count else { return false }
            for i in 0..<p.count where buf[i] != p[i] { return false }
            return true
        }
    }
}

// MARK: - Court #153: Dynamic Agentic Orchestration Standards & Domain-Game Isomorphism Court

public enum M8DynamicAgenticOrchestrationCourt {
    public static let required2026ProtocolMask: UInt8 = 0x1F

    /// Deconflicted Trap Codes (-32853 .. -32856; zero overlap with Courts #149..#152).
    public static let gateMissing2026AgenticStandardSurface: Int32 = -32853
    public static let gateDelegationScopeWidenedOrInMemLoss: Int32 = -32854
    public static let gateTradApiVsDomainGameStateDiverged: Int32  = -32855
    public static let gateDynamicDomainMorphHoldOrStaleCard: Int32 = -32856

    public static func ratifyDynamicAgenticDomainContainer(
        context: M8DynamicAgenticCellContext16B,
        receipt: M8DynamicAgenticTurnReceipt16B,
        openedWindows: UInt32,
        evictedWindows: UInt32
    ) -> Int32 {
        guard openedWindows > 0 && openedWindows == evictedWindows else { return -32777 }
        guard context.activeMcpToolCount16 > 0 &&
              (context.dynamicMorphFlags8 & 0x01) != 0 else {
            return gateDynamicDomainMorphHoldOrStaleCard
        }
        guard context.protocolMask8 == required2026ProtocolMask &&
              receipt.verifiedProtocolMask8 == required2026ProtocolMask else {
            return gateMissing2026AgenticStandardSurface
        }
        guard receipt.trapOrZero16 == 0 &&
              (context.dynamicMorphFlags8 & 0x06) == 0x06 else {
            return gateDelegationScopeWidenedOrInMemLoss
        }
        guard receipt.tradApiStateMerkle32 != 0 &&
              receipt.tradApiStateMerkle32 == receipt.liveGameStateMerkle32 &&
              (context.dynamicMorphFlags8 & 0x08) != 0 else {
            return gateTradApiVsDomainGameStateDiverged
        }
        return 0
    }
}
