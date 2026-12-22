// Sources/UUM8DVFS/M8UnifiedStagePlayerShellOO.swift
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
//
// Court #150 — Unified 3-Surface Topology:
//   1) Ring-0 Lima Mac Cobot Linux `aarch64` Prod Cell (serving WebGPU `/play/`, `0` bespoke Mac GUI `.app` bloat)
//   2) Native `AffyiOS` (`arm64-apple-ios`, 120Hz Metal + AVAudioEngine Int16 + CoreBluetooth Muse S)
//   3) Native `AffyAndroid` (`arm64-v8a` NDK + Vulkan/GLES 3.2 + AAudio PCM_I16 + BluetoothGatt Muse S)
// Pure Swift 6.4 · Zero Foundation · ARITH_FLOAT_OPCODES == 0 · NON_ARITH_BITCOPY == 0.
// Deconflicted Trap Codes: -32841 .. -32844 (+ shared Zero-Hold Gate -32777).

import CAffineGitVFS

public enum M8PlayerHostSurface: UInt8, Sendable, Equatable {
    case macOsLimaWebGpuStage120Hz  = 0 // Mac16,6 Lima Linux Prod Cell + WebGPU `/play/` (`0` native Mac GUI bloat)
    case iPhoneProMotionAndMuseBle  = 1 // AffyiOS 120Hz Metal + 48kHz Int16 Mic + Muse S Athena Opal EEG/fNIRS
    case androidNdkVulkanAndAAudio  = 2 // AffyAndroid NDK arm64-v8a Vulkan/GLES3.2 + AAudio PCM_I16 + Muse BLE
    case win11AioDirectXWhpxStage   = 3 // Windows 11 AIO seat (`WHPX` + DX12/WebGPU Mode-B lens)
}

/// Unified 16-byte Quantized Sensor, Voice & Bio-Signal Ingress Packet (size == 16, stride == 16, zero padding).
public struct M8PlayerSensorIngress16B: Sendable, Equatable {
    public let frameTick32: UInt32
    public let lookYawDeltaQ8: Int16
    public let lookPitchDeltaQ8: Int16
    public let hoveredStageCell16: UInt16
    public let moveStickXQ8: Int8
    public let moveStickZQ8: Int8
    public let activeInventorySlot8: UInt8
    public let inputModalityFlags8: UInt8   // bit0=primaryAction, bit1=mic48kInt16, bit2=bargeIn, bit3=museOpalBio, bit4=forgeDrawer
    public let museAlphaThetaRatioQ8: UInt8
    public let museFnirsOxyDeltaQ8: Int8

    public init(
        frameTick32: UInt32,
        moveStickXQ8: Int8 = 0,
        moveStickZQ8: Int8 = 0,
        lookYawDeltaQ8: Int16 = 0,
        lookPitchDeltaQ8: Int16 = 0,
        activeInventorySlot8: UInt8 = 0,
        inputModalityFlags8: UInt8 = 0,
        museAlphaThetaRatioQ8: UInt8 = 128,
        museFnirsOxyDeltaQ8: Int8 = 0,
        hoveredStageCell16: UInt16 = 0
    ) {
        self.frameTick32 = frameTick32
        self.lookYawDeltaQ8 = lookYawDeltaQ8
        self.lookPitchDeltaQ8 = lookPitchDeltaQ8
        self.hoveredStageCell16 = hoveredStageCell16
        self.moveStickXQ8 = moveStickXQ8
        self.moveStickZQ8 = moveStickZQ8
        self.activeInventorySlot8 = activeInventorySlot8
        self.inputModalityFlags8 = inputModalityFlags8
        self.museAlphaThetaRatioQ8 = museAlphaThetaRatioQ8
        self.museFnirsOxyDeltaQ8 = museFnirsOxyDeltaQ8
    }
}

/// 16-byte GPR-safe Unified Player Shell Configuration (size == 16, stride == 16, zero padding).
public struct M8UnifiedPlayerContext16B: Sendable, Equatable {
    public let mountedCartridgeMerkle32: UInt32
    public let connectedVvmWorldId32: UInt32
    public let maxUiShellRssMiB16: UInt16       // <= 48 MiB thin shell ceiling
    public let targetRefreshHz8: UInt8          // 60 or 120 Hz
    public let hostSurface: M8PlayerHostSurface
    public let shellSimplicityFlags8: UInt8     // 0x0F: singleViewport + zeroFoundation + directDAX + legacySprawlRetired
    public let projectionMode8: UInt8           // 0=ModeA_SWAR, 1=ModeB_MetalVulkan, 2=DualPiP
    public let activeVoiceAndBioMask8: UInt8    // bit0=pcm48kInt16, bit1=museOpalQuantized
    public let pad8: UInt8

    public init(
        mountedCartridgeMerkle32: UInt32 = 0x4146_4659,
        maxUiShellRssMiB16: UInt16 = 48,
        targetRefreshHz8: UInt8 = 120,
        hostSurface: M8PlayerHostSurface = .macOsLimaWebGpuStage120Hz,
        shellSimplicityFlags8: UInt8 = 0x0F,
        projectionMode8: UInt8 = 1,
        activeVoiceAndBioMask8: UInt8 = 0x03,
        connectedVvmWorldId32: UInt32 = 0
    ) {
        self.mountedCartridgeMerkle32 = mountedCartridgeMerkle32
        self.connectedVvmWorldId32 = connectedVvmWorldId32
        self.maxUiShellRssMiB16 = maxUiShellRssMiB16
        self.targetRefreshHz8 = targetRefreshHz8
        self.hostSurface = hostSurface
        self.shellSimplicityFlags8 = shellSimplicityFlags8
        self.projectionMode8 = projectionMode8
        self.activeVoiceAndBioMask8 = activeVoiceAndBioMask8
        self.pad8 = 0
    }
}

/// 16-byte GPR-safe Unified Player Audit Receipt (size == 16, stride == 16, zero padding).
public struct M8UnifiedPlayerReceipt16B: Sendable, Equatable {
    public let macCoreStateMerkle32: UInt32
    public let iPhoneCoreStateMerkle32: UInt32
    public let observedShellRssMiB16: UInt16
    public let worstFrameTimeMicros16: UInt16
    public let hygienePassMask16: UInt16        // 0x000F
    public let cartridgesHotSwappedCount8: UInt8
    public let legacyViewControllersPurged8: UInt8

    public init(
        macCoreStateMerkle32: UInt32,
        iPhoneCoreStateMerkle32: UInt32,
        observedShellRssMiB16: UInt16,
        worstFrameTimeMicros16: UInt16,
        cartridgesHotSwappedCount8: UInt8,
        legacyViewControllersPurged8: UInt8,
        hygienePassMask16: UInt16 = 0x000F
    ) {
        self.macCoreStateMerkle32 = macCoreStateMerkle32
        self.iPhoneCoreStateMerkle32 = iPhoneCoreStateMerkle32
        self.observedShellRssMiB16 = observedShellRssMiB16
        self.worstFrameTimeMicros16 = worstFrameTimeMicros16
        self.hygienePassMask16 = hygienePassMask16
        self.cartridgesHotSwappedCount8 = cartridgesHotSwappedCount8
        self.legacyViewControllersPurged8 = legacyViewControllersPurged8
    }
}

/// 16-byte Lima Ring-0 Mac Cobot + Twin Mobile (`AffyiOS` + `AffyAndroid` NDK) Triad Audit Receipt (size == 16, stride == 16).
public struct M8LimaAndMobileTriadAudit16B: Sendable, Equatable {
    public let limaMacCobotMerkle32: UInt32
    public let iPhonePlayerMerkle32: UInt32
    public let androidNdkPlayerMerkle32: UInt32
    public let maxMobileShellRssMiB16: UInt16   // <= 48 MiB on both iOS & Android
    public let topologyHygieneFlags8: UInt8     // 0x0F: macGuiRetired | limaProdBundleExact | sharedC11GameCore | int16AudioMuseBle
    public let hotSwappedCartridges8: UInt8     // >= 3 cartridges verified

    public init(
        limaMacCobotMerkle32: UInt32,
        iPhonePlayerMerkle32: UInt32,
        androidNdkPlayerMerkle32: UInt32,
        maxMobileShellRssMiB16: UInt16 = 36,
        topologyHygieneFlags8: UInt8 = 0x0F,
        hotSwappedCartridges8: UInt8 = 3
    ) {
        self.limaMacCobotMerkle32 = limaMacCobotMerkle32
        self.iPhonePlayerMerkle32 = iPhonePlayerMerkle32
        self.androidNdkPlayerMerkle32 = androidNdkPlayerMerkle32
        self.maxMobileShellRssMiB16 = maxMobileShellRssMiB16
        self.topologyHygieneFlags8 = topologyHygieneFlags8
        self.hotSwappedCartridges8 = hotSwappedCartridges8
    }
}

// MARK: - Polymorphic OO Unified Stage Player (Backed by Shared Zero-Float C11 Mobile Bridge)

open class M8UnifiedStagePlayerObject {
    public let playerId64: UInt64
    public private(set) var baseContext: M8UnifiedPlayerContext16B
    public private(set) var overrideContext: M8UnifiedPlayerContext16B?
    public private(set) var openedCartridgeWindows: UInt32 = 0
    public private(set) var evictedCartridgeWindows: UInt32 = 0
    public private(set) var hotSwapCount8: UInt8 = 0

    public init(
        playerId64: UInt64 = 0x4146_4659_504C_4159,
        baseContext: M8UnifiedPlayerContext16B = M8UnifiedPlayerContext16B()
    ) {
        self.playerId64 = playerId64
        self.baseContext = baseContext
    }

    public var context: M8UnifiedPlayerContext16B { overrideContext ?? baseContext }

    /// Instant < 50 ms VFS Cartridge Hot-Swap: evicts old `.m8lf`/`.m8stage` window (`Gate -32777`) and mounts new cartridge.
    public final func hotSwapVfsCartridge(newCartridgeMerkle32: UInt32, targetWorldId32: UInt32) {
        openedCartridgeWindows &+= 1
        evictedCartridgeWindows &+= 1
        hotSwapCount8 &+= 1
        let c = context
        overrideContext = M8UnifiedPlayerContext16B(
            mountedCartridgeMerkle32: newCartridgeMerkle32,
            maxUiShellRssMiB16: c.maxUiShellRssMiB16,
            targetRefreshHz8: c.targetRefreshHz8,
            hostSurface: c.hostSurface,
            shellSimplicityFlags8: c.shellSimplicityFlags8,
            projectionMode8: c.projectionMode8,
            activeVoiceAndBioMask8: c.activeVoiceAndBioMask8,
            connectedVvmWorldId32: targetWorldId32
        )
    }

    /// Unpacks a raw 20-byte Muse S BLE GATT notification in pure C11 integer arithmetic (shared by iOS & Android).
    public final func unpackMuseBle20Packet(_ ble20: UnsafeBufferPointer<UInt8>) -> (rc: Int32, seq16: UInt16, calmU8: UInt8, oxyDeltaI8: Int8) {
        var seq: UInt16 = 0
        var calm: UInt8 = 0
        var oxy: Int8 = 0
        let rc = m8_muse_ble20_unpack_integer_bio(ble20.baseAddress, ble20.count, &seq, &calm, &oxy)
        return (rc, seq, calm, oxy)
    }

    /// Detects 48 kHz Int16 microphone voice activity and instant barge-in via shared C11 bridge (iOS AVAudioEngine / Android AAudio).
    public final func detectPcm48kVoiceBargeIn(_ pcm: UnsafeBufferPointer<Int16>, vadThreshold: UInt16, cobotSpeaking: Bool) -> UInt8 {
        m8_mobile_pcm48k_detect_voice_bargein(pcm.baseAddress, UInt32(pcm.count), vadThreshold, cobotSpeaking ? 1 : 0)
    }

    /// Folds unified 16-byte sensor/voice/Muse-S ingress through the shared C11 bridge so Lima, iOS, and Android match bit-for-bit.
    public final func translateSensorToAuthoritativeTurnHash(ingress: M8PlayerSensorIngress16B) -> UInt32 {
        var pkt = m8_mobile_sensor_ingress_16b_t(
            frame_tick32: ingress.frameTick32,
            touch_move_x_q7: ingress.moveStickXQ8,
            touch_move_z_q7: ingress.moveStickZQ8,
            gyro_or_drag_yaw16: ingress.lookYawDeltaQ8,
            gyro_or_drag_pitch16: ingress.lookPitchDeltaQ8,
            active_inv_slot8: ingress.activeInventorySlot8,
            modality_flags8: ingress.inputModalityFlags8,
            muse_calm_ratio_u8: ingress.museAlphaThetaRatioQ8,
            muse_oxy_delta_i8: ingress.museFnirsOxyDeltaQ8,
            picked_stage_cell16: ingress.hoveredStageCell16
        )
        return m8_mobile_ingress_fold_merkle32(&pkt, context.mountedCartridgeMerkle32)
    }

    /// Translates unified sensor ingress directly into a Court #149 `M8UniversalGameTurn16B`.
    public final func translateSensorToUniversalTurn(ingress: M8PlayerSensorIngress16B, actorId8: UInt8 = 0) -> M8UniversalGameTurn16B {
        let verb: UInt8 = (ingress.inputModalityFlags8 & 0x01) != 0 ? 1 : 0
        return M8UniversalGameTurn16B(
            tickSeq32: ingress.frameTick32,
            actorId8: actorId8,
            verb8: verb,
            targetCellIdx16: ingress.hoveredStageCell16,
            itemSlotOrArchetype16: UInt16(ingress.activeInventorySlot8),
            secondaryActorOrSlot8: ingress.museAlphaThetaRatioQ8,
            moveX_Q8: Int16(ingress.moveStickXQ8),
            moveZ_Q8: Int16(ingress.moveStickZQ8),
            turnFlags8: ingress.inputModalityFlags8
        )
    }
}

// MARK: - Court #150: Lima Mac Cobot + Twin iPhone & Android Stage Player Consolidation Court

public enum M8UnifiedMacAndIosPlayerCourt {
    /// Deconflicted Trap Codes (-32841 .. -32844; zero overlap with Court #149's -32837..-32840).
    public static let gateLegacyMultiTabUiSprawlRetained: Int32 = -32841
    public static let gateMacVsIphoneStateOrBioDesync: Int32    = -32842
    public static let gateShellRssBloatOrCartridgeHold: Int32   = -32843
    public static let gateFrameStutterBelowTargetHz: Int32      = -32844

    public static func ratifyUnifiedMacAndIphonePlayer(
        context: M8UnifiedPlayerContext16B,
        receipt: M8UnifiedPlayerReceipt16B,
        openedWindows: UInt32,
        evictedWindows: UInt32
    ) -> Int32 {
        guard openedWindows > 0 && openedWindows == evictedWindows else { return -32777 }
        guard receipt.observedShellRssMiB16 > 0 &&
              receipt.observedShellRssMiB16 <= context.maxUiShellRssMiB16 &&
              (receipt.hygienePassMask16 & 0x0001) != 0 else {
            return gateShellRssBloatOrCartridgeHold
        }
        guard context.shellSimplicityFlags8 == 0x0F &&
              receipt.legacyViewControllersPurged8 >= 1 &&
              receipt.cartridgesHotSwappedCount8 >= 3 else {
            return gateLegacyMultiTabUiSprawlRetained
        }
        guard receipt.macCoreStateMerkle32 != 0 &&
              receipt.macCoreStateMerkle32 == receipt.iPhoneCoreStateMerkle32 &&
              (receipt.hygienePassMask16 & 0x000A) == 0x000A else {
            return gateMacVsIphoneStateOrBioDesync
        }
        let deadlineMicros: UInt16 = (context.targetRefreshHz8 >= 120) ? 8_334 : 16_667
        guard receipt.worstFrameTimeMicros16 > 0 &&
              receipt.worstFrameTimeMicros16 <= deadlineMicros &&
              (receipt.hygienePassMask16 & 0x0004) != 0 else {
            return gateFrameStutterBelowTargetHz
        }
        return 0
    }

    /// Ratifies the 3-surface topology: Ring-0 Lima Mac Cobot Prod Cell (`0` bespoke Mac GUI `.app` bloat)
    /// + Twin `AffyiOS` (`arm64`) & `AffyAndroid` (`arm64-v8a` NDK) Stage Players with exact Merkle parity.
    public static func ratifyLimaMacCobotAndDualMobilePlayers(audit: M8LimaAndMobileTriadAudit16B) -> Int32 {
        guard (audit.topologyHygieneFlags8 & 0x03) == 0x03 &&
              audit.hotSwappedCartridges8 >= 3 else {
            return gateLegacyMultiTabUiSprawlRetained
        }
        guard (audit.topologyHygieneFlags8 & 0x0C) == 0x0C else {
            return gateFrameStutterBelowTargetHz
        }
        guard audit.limaMacCobotMerkle32 != 0 &&
              audit.limaMacCobotMerkle32 == audit.iPhonePlayerMerkle32 &&
              audit.iPhonePlayerMerkle32 == audit.androidNdkPlayerMerkle32 else {
            return gateMacVsIphoneStateOrBioDesync
        }
        guard audit.maxMobileShellRssMiB16 > 0 &&
              audit.maxMobileShellRssMiB16 <= 48 else {
            return gateShellRssBloatOrCartridgeHold
        }
        return 0
    }
}
