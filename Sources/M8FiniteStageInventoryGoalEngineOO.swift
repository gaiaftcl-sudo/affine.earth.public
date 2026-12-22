// Sources/UUM8DVFS/M8FiniteStageInventoryGoalEngineOO.swift
// SPDX-License-Identifier: LicenseRef-Affine-Earth-Sovereign-1.0
//
// Court #149 — Universal Data-Driven OO Finite-Stage, Composable Inventory &
// Declarative Goal Engine (Zero Hardcoded Game Rules · Exact Double-Entry Mass Conservation).
// Pure Swift 6.4 · Zero Foundation · ARITH_FLOAT_OPCODES == 0 · NON_ARITH_BITCOPY == 0.
// Deconflicted Trap Codes: -32837 .. -32840.

// MARK: - 1. Universal Finite-Stage Cell, Inventory Archetype/Slot, Goal & Turn Structs

/// 16-byte universal finite-stage cell state (size == 16, stride == 16, zero padding).
/// Zero game-specific field names: works identically for coastal water, orbital vacuum/power,
/// factory heat/load, or clinical triage capacity.
public struct M8StageCellState16B: Sendable, Equatable {
    public var heightMm32: Int32
    public var conservedField32: Int32
    public var potentialBias16: Int16
    public var fluxResistance16: Int16
    public var occupantItemSlot16: UInt16
    public var stageTagMask8: UInt8
    public var zoneId8: UInt8

    public init(
        heightMm32: Int32 = 0,
        conservedField32: Int32 = 0,
        potentialBias16: Int16 = 0,
        fluxResistance16: Int16 = 16,
        occupantItemSlot16: UInt16 = 0xFFFF,
        stageTagMask8: UInt8 = 0x01,
        zoneId8: UInt8 = 0
    ) {
        self.heightMm32 = heightMm32
        self.conservedField32 = conservedField32
        self.potentialBias16 = potentialBias16
        self.fluxResistance16 = fluxResistance16
        self.occupantItemSlot16 = occupantItemSlot16
        self.stageTagMask8 = stageTagMask8
        self.zoneId8 = zoneId8
    }
}

/// 32-byte reusable VFS inventory item archetype (`.m8inv` cartridge record, size == 32, stride == 32).
/// Shareable across multiple independent games with zero engine recompilation.
public struct M8InventoryArchetype32B: Sendable, Equatable {
    public var unitMassGrams32: UInt32
    public var stageHeightModMm32: Int32
    public var visualAssetHash32: UInt32
    public var reserved32: UInt32
    public var archetypeId16: UInt16
    public var stageFieldRateMod16: Int16
    public var craftInputA_Id16: UInt16
    public var craftInputB_Id16: UInt16
    public var maxStackPerHolder16: UInt16
    public var reserved16: UInt16
    public var categoryTag8: UInt8
    public var affordanceFlags8: UInt8      // bit0=placeable, bit1=portable, bit2=consumable, bit3=craftable
    public var requiredStageTagMask8: UInt8
    public var reserved8: UInt8

    public init(
        archetypeId16: UInt16,
        unitMassGrams32: UInt32,
        stageHeightModMm32: Int32 = 0,
        stageFieldRateMod16: Int16 = 0,
        craftInputA_Id16: UInt16 = 0,
        craftInputB_Id16: UInt16 = 0,
        maxStackPerHolder16: UInt16 = 16,
        visualAssetHash32: UInt32 = 0xA11CE001,
        categoryTag8: UInt8 = 1,
        affordanceFlags8: UInt8 = 0x03,
        requiredStageTagMask8: UInt8 = 0x01
    ) {
        self.unitMassGrams32 = unitMassGrams32
        self.stageHeightModMm32 = stageHeightModMm32
        self.visualAssetHash32 = visualAssetHash32
        self.reserved32 = 0
        self.archetypeId16 = archetypeId16
        self.stageFieldRateMod16 = stageFieldRateMod16
        self.craftInputA_Id16 = craftInputA_Id16
        self.craftInputB_Id16 = craftInputB_Id16
        self.maxStackPerHolder16 = maxStackPerHolder16
        self.reserved16 = 0
        self.categoryTag8 = categoryTag8
        self.affordanceFlags8 = affordanceFlags8
        self.requiredStageTagMask8 = requiredStageTagMask8
        self.reserved8 = 0
    }
}

/// 16-byte double-entry inventory ledger slot (size == 16, stride == 16).
/// holderKind8: 0 = WorldPool, 1 = ActorInventory, 2 = StageCellMounted, 3 = ConsumedByCraft
public struct M8InventorySlot16B: Sendable, Equatable {
    public var instanceId32: UInt32
    public var durableHealth32: UInt32
    public var archetypeId16: UInt16
    public var holderActorOrCellId16: UInt16
    public var quantity16: UInt16
    public var holderKind8: UInt8
    public var slotFlags8: UInt8

    public init(
        instanceId32: UInt32,
        archetypeId16: UInt16,
        holderKind8: UInt8,
        holderActorOrCellId16: UInt16,
        quantity16: UInt16 = 1,
        durableHealth32: UInt32 = 10_000,
        slotFlags8: UInt8 = 0
    ) {
        self.instanceId32 = instanceId32
        self.durableHealth32 = durableHealth32
        self.archetypeId16 = archetypeId16
        self.holderActorOrCellId16 = holderActorOrCellId16
        self.quantity16 = quantity16
        self.holderKind8 = holderKind8
        self.slotFlags8 = slotFlags8
    }
}

/// 16-byte declarative goal predicate (`.m8goal`, size == 16, stride == 16).
/// kind8: 1 = ZoneFieldBelowMax, 2 = ZoneFieldAboveMin, 3 = InventoryCountInZone, 4 = SurviveTicks
/// comparator8: 0 = <=, 1 = >=, 2 = ==
/// goalFlags8: bit0 = primaryVictory, bit1 = failCondition
public struct M8GoalPredicate16B: Sendable, Equatable {
    public var targetValue32: Int32
    public var rewardScore32: UInt32
    public var filterId16: UInt16
    public var goalId8: UInt8
    public var kind8: UInt8
    public var comparator8: UInt8
    public var targetZoneId8: UInt8
    public var requiredHoldTicks8: UInt8
    public var goalFlags8: UInt8

    public init(
        goalId8: UInt8,
        kind8: UInt8,
        comparator8: UInt8,
        targetZoneId8: UInt8,
        filterId16: UInt16 = 0,
        targetValue32: Int32 = 0,
        requiredHoldTicks8: UInt8 = 1,
        rewardScore32: UInt32 = 100,
        goalFlags8: UInt8 = 0x01
    ) {
        self.targetValue32 = targetValue32
        self.rewardScore32 = rewardScore32
        self.filterId16 = filterId16
        self.goalId8 = goalId8
        self.kind8 = kind8
        self.comparator8 = comparator8
        self.targetZoneId8 = targetZoneId8
        self.requiredHoldTicks8 = requiredHoldTicks8
        self.goalFlags8 = goalFlags8
    }
}

/// 16-byte universal turn command (size == 16, stride == 16).
/// verb8: 0 = NoOp/Step, 1 = DeployItemToStage, 2 = PickupFromStage, 3 = TransferItemToActor, 4 = CraftCombine
public struct M8UniversalGameTurn16B: Sendable, Equatable {
    public var tickSeq32: UInt32
    public var moveX_Q8: Int16
    public var moveZ_Q8: Int16
    public var targetCellIdx16: UInt16
    public var itemSlotOrArchetype16: UInt16
    public var actorId8: UInt8
    public var verb8: UInt8
    public var secondaryActorOrSlot8: UInt8
    public var turnFlags8: UInt8

    public init(
        tickSeq32: UInt32,
        actorId8: UInt8 = 0,
        verb8: UInt8 = 0,
        targetCellIdx16: UInt16 = 0,
        itemSlotOrArchetype16: UInt16 = 0,
        secondaryActorOrSlot8: UInt8 = 0,
        moveX_Q8: Int16 = 0,
        moveZ_Q8: Int16 = 0,
        turnFlags8: UInt8 = 0
    ) {
        self.tickSeq32 = tickSeq32
        self.moveX_Q8 = moveX_Q8
        self.moveZ_Q8 = moveZ_Q8
        self.targetCellIdx16 = targetCellIdx16
        self.itemSlotOrArchetype16 = itemSlotOrArchetype16
        self.actorId8 = actorId8
        self.verb8 = verb8
        self.secondaryActorOrSlot8 = secondaryActorOrSlot8
        self.turnFlags8 = turnFlags8
    }
}

/// 16-byte universal game frame receipt (size == 16, stride == 16).
/// sessionOutcome8: 0 = InProgress, 1 = Victory, 2 = Defeat
public struct M8UniversalGameReceipt16B: Sendable, Equatable {
    public var stateMerkle32: UInt32
    public var conservedFieldSumLo32: UInt32
    public var conservedInventoryMassGrams32: UInt32
    public var trapOrZero16: Int16
    public var goalsSatisfiedMask8: UInt8
    public var sessionOutcome8: UInt8

    public init(
        stateMerkle32: UInt32,
        conservedFieldSumLo32: UInt32,
        conservedInventoryMassGrams32: UInt32,
        trapOrZero16: Int16 = 0,
        goalsSatisfiedMask8: UInt8 = 0,
        sessionOutcome8: UInt8 = 0
    ) {
        self.stateMerkle32 = stateMerkle32
        self.conservedFieldSumLo32 = conservedFieldSumLo32
        self.conservedInventoryMassGrams32 = conservedInventoryMassGrams32
        self.trapOrZero16 = trapOrZero16
        self.goalsSatisfiedMask8 = goalsSatisfiedMask8
        self.sessionOutcome8 = sessionOutcome8
    }
}

// MARK: - 2. Composable Double-Entry Inventory Catalog & Ledger Object

/// Pure OO double-entry inventory ledger: every deploy, pickup, actor transfer, and
/// crafting recipe conserves exact integer mass (`initialTotalMassGrams64 == computeTotalMassGrams()`).
public final class M8InventoryCatalogAndLedgerObject {
    public private(set) var archetypes: [M8InventoryArchetype32B]
    public private(set) var slots: [M8InventorySlot16B]
    public let initialTotalMassGrams64: UInt64

    public init(archetypes: [M8InventoryArchetype32B], initialSlots: [M8InventorySlot16B]) {
        self.archetypes = archetypes
        self.slots = initialSlots
        var totalMass: UInt64 = 0
        for s in initialSlots {
            if s.holderKind8 == 3 { continue }
            for a in archetypes where a.archetypeId16 == s.archetypeId16 {
                totalMass &+= UInt64(a.unitMassGrams32) &* UInt64(s.quantity16)
                break
            }
        }
        self.initialTotalMassGrams64 = totalMass
    }

    public func archetypeIndex(for id16: UInt16) -> Int? {
        for idx in 0..<archetypes.count {
            if archetypes[idx].archetypeId16 == id16 { return idx }
        }
        return nil
    }

    public func computeTotalMassGrams() -> UInt64 {
        var total: UInt64 = 0
        for s in slots {
            if s.holderKind8 == 3 { continue }
            if let aIdx = archetypeIndex(for: s.archetypeId16) {
                total &+= UInt64(archetypes[aIdx].unitMassGrams32) &* UInt64(s.quantity16)
            }
        }
        return total
    }

    public func deploySlotToStage(
        slotIdx: Int,
        actorId16: UInt16,
        cellIdx16: UInt16,
        cellTagMask8: UInt8
    ) -> Int32 {
        guard slotIdx >= 0 && slotIdx < slots.count else { return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation }
        let slot = slots[slotIdx]
        guard slot.holderKind8 == 1 && slot.holderActorOrCellId16 == actorId16 && slot.quantity16 > 0 else {
            return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
        }
        guard let aIdx = archetypeIndex(for: slot.archetypeId16) else {
            return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
        }
        let afford = archetypes[aIdx].affordanceFlags8
        let reqMask = archetypes[aIdx].requiredStageTagMask8
        guard (afford & 0x01) != 0 && (cellTagMask8 & reqMask) == reqMask else {
            return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
        }
        slots[slotIdx].holderKind8 = 2
        slots[slotIdx].holderActorOrCellId16 = cellIdx16
        return 0
    }

    public func pickupSlotFromStage(slotIdx: Int, actorId16: UInt16, cellIdx16: UInt16) -> Int32 {
        guard slotIdx >= 0 && slotIdx < slots.count else { return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation }
        let slot = slots[slotIdx]
        guard slot.holderKind8 == 2 && slot.holderActorOrCellId16 == cellIdx16 else {
            return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
        }
        guard let aIdx = archetypeIndex(for: slot.archetypeId16), (archetypes[aIdx].affordanceFlags8 & 0x02) != 0 else {
            return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
        }
        slots[slotIdx].holderKind8 = 1
        slots[slotIdx].holderActorOrCellId16 = actorId16
        return 0
    }

    public func transferBetweenActors(slotIdx: Int, fromActor16: UInt16, toActor16: UInt16) -> Int32 {
        guard slotIdx >= 0 && slotIdx < slots.count else { return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation }
        let slot = slots[slotIdx]
        guard slot.holderKind8 == 1 && slot.holderActorOrCellId16 == fromActor16 && fromActor16 != toActor16 else {
            return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
        }
        slots[slotIdx].holderActorOrCellId16 = toActor16
        return 0
    }

    /// Conserved crafting: combines two actor-held single-unit slots into a target craftable
    /// archetype whose mass MUST equal `mass(A) + mass(B)` exactly (`Gate -32838` otherwise).
    public func craftCombine(slotA: Int, slotB: Int, actorId16: UInt16, outputArchetypeId16: UInt16) -> Int32 {
        guard slotA >= 0 && slotA < slots.count && slotB >= 0 && slotB < slots.count && slotA != slotB else {
            return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
        }
        guard slots[slotA].holderKind8 == 1 && slots[slotA].holderActorOrCellId16 == actorId16 &&
              slots[slotB].holderKind8 == 1 && slots[slotB].holderActorOrCellId16 == actorId16 &&
              slots[slotA].quantity16 == 1 && slots[slotB].quantity16 == 1 else {
            return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
        }
        guard let outIdx = archetypeIndex(for: outputArchetypeId16),
              let inAIdx = archetypeIndex(for: slots[slotA].archetypeId16),
              let inBIdx = archetypeIndex(for: slots[slotB].archetypeId16) else {
            return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
        }
        guard (archetypes[outIdx].affordanceFlags8 & 0x08) != 0 &&
              archetypes[outIdx].craftInputA_Id16 == slots[slotA].archetypeId16 &&
              archetypes[outIdx].craftInputB_Id16 == slots[slotB].archetypeId16 else {
            return M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
        }
        let expectedMass = UInt64(archetypes[inAIdx].unitMassGrams32) &+ UInt64(archetypes[inBIdx].unitMassGrams32)
        if UInt64(archetypes[outIdx].unitMassGrams32) != expectedMass {
            return M8UniversalDataDrivenGameCourt.gateInventoryDuplicationOrLeak
        }
        slots[slotA].holderKind8 = 3
        slots[slotB].holderKind8 = 3
        let nextId = UInt32(slots.count &+ 1)
        slots.append(M8InventorySlot16B(
            instanceId32: nextId,
            archetypeId16: outputArchetypeId16,
            holderKind8: 1,
            holderActorOrCellId16: actorId16,
            quantity16: 1
        ))
        return 0
    }
}

// MARK: - 3. Universal Finite-Stage & Declarative Goal Session Object

/// One compiled, zero-hardcode OO game session that runs ANY external cartridge
/// (`Stage` + `Inventory` + `Goals`) with exact field conservation, double-entry
/// inventory mass conservation, and bit-deterministic goal evaluation.
public final class M8FiniteStageAndGoalSessionObject {
    public let cartridgeIdHash32: UInt32
    public let gridW: Int
    public let gridH: Int
    public private(set) var cells: [M8StageCellState16B]
    public let inventory: M8InventoryCatalogAndLedgerObject
    public let goals: [M8GoalPredicate16B]
    public private(set) var goalHoldTicks: [UInt8]
    public private(set) var currentTick32: UInt32 = 0
    public let initialConservedFieldSum64: Int64

    public init(
        cartridgeIdHash32: UInt32,
        gridW: Int,
        gridH: Int,
        initialCells: [M8StageCellState16B],
        inventory: M8InventoryCatalogAndLedgerObject,
        goals: [M8GoalPredicate16B]
    ) {
        self.cartridgeIdHash32 = cartridgeIdHash32
        self.gridW = gridW
        self.gridH = gridH
        self.cells = initialCells
        self.inventory = inventory
        self.goals = goals
        self.goalHoldTicks = [UInt8](repeating: 0, count: goals.count)
        var sum: Int64 = 0
        for c in initialCells { sum &+= Int64(c.conservedField32) }
        self.initialConservedFieldSum64 = sum
    }

    private func stageCellHeightMod(cellIdx: Int) -> Int32 {
        let occ = cells[cellIdx].occupantItemSlot16
        if occ == 0xFFFF { return 0 }
        let sIdx = Int(occ)
        guard sIdx < inventory.slots.count else { return 0 }
        guard let aIdx = inventory.archetypeIndex(for: inventory.slots[sIdx].archetypeId16) else { return 0 }
        return inventory.archetypes[aIdx].stageHeightModMm32
    }

    private func exchangeConservedField(idxA: Int, idxB: Int) {
        let hA = cells[idxA].heightMm32 &+ stageCellHeightMod(cellIdx: idxA) &+ cells[idxA].conservedField32 &- Int32(cells[idxA].potentialBias16)
        let hB = cells[idxB].heightMm32 &+ stageCellHeightMod(cellIdx: idxB) &+ cells[idxB].conservedField32 &- Int32(cells[idxB].potentialBias16)
        var flux = (hA &- hB) >> 4
        if flux > 0 {
            let cap = cells[idxA].conservedField32 >> 2
            if flux > cap { flux = cap }
        } else if flux < 0 {
            let cap = cells[idxB].conservedField32 >> 2
            if -flux > cap { flux = -cap }
        }
        cells[idxA].conservedField32 &-= flux
        cells[idxB].conservedField32 &+= flux
    }

    private func comparePredicate(actual: Int32, target: Int32, comparator8: UInt8) -> Bool {
        if comparator8 == 0 { return actual <= target }
        if comparator8 == 1 { return actual >= target }
        return actual == target
    }

    public func stepUniversalTurn(_ turn: M8UniversalGameTurn16B) -> M8UniversalGameReceipt16B {
        currentTick32 &+= 1
        var verbTrap: Int32 = 0
        let cellIdx = Int(turn.targetCellIdx16)
        let actorId16 = UInt16(turn.actorId8)

        if turn.verb8 == 1 {
            // Deploy item from actor inventory onto stage cell
            if cellIdx >= 0 && cellIdx < cells.count && cells[cellIdx].occupantItemSlot16 == 0xFFFF {
                verbTrap = inventory.deploySlotToStage(
                    slotIdx: Int(turn.itemSlotOrArchetype16),
                    actorId16: actorId16,
                    cellIdx16: turn.targetCellIdx16,
                    cellTagMask8: cells[cellIdx].stageTagMask8
                )
                if verbTrap == 0 {
                    cells[cellIdx].occupantItemSlot16 = turn.itemSlotOrArchetype16
                }
            } else {
                verbTrap = M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
            }
        } else if turn.verb8 == 2 {
            // Pickup mounted item from stage cell back into actor inventory
            if cellIdx >= 0 && cellIdx < cells.count && cells[cellIdx].occupantItemSlot16 == turn.itemSlotOrArchetype16 {
                verbTrap = inventory.pickupSlotFromStage(
                    slotIdx: Int(turn.itemSlotOrArchetype16),
                    actorId16: actorId16,
                    cellIdx16: turn.targetCellIdx16
                )
                if verbTrap == 0 {
                    cells[cellIdx].occupantItemSlot16 = 0xFFFF
                }
            } else {
                verbTrap = M8UniversalDataDrivenGameCourt.gateStagePlacementOrSchemaViolation
            }
        } else if turn.verb8 == 3 {
            // Double-entry transfer between two actors
            verbTrap = inventory.transferBetweenActors(
                slotIdx: Int(turn.itemSlotOrArchetype16),
                fromActor16: actorId16,
                toActor16: UInt16(turn.secondaryActorOrSlot8)
            )
        } else if turn.verb8 == 4 {
            // Mass-conserving crafting recipe (targetCellIdx16 = output archetype ID)
            verbTrap = inventory.craftCombine(
                slotA: Int(turn.itemSlotOrArchetype16),
                slotB: Int(turn.secondaryActorOrSlot8),
                actorId16: actorId16,
                outputArchetypeId16: turn.targetCellIdx16
            )
        }

        if verbTrap != 0 {
            let shortTrap = Int16(truncatingIfNeeded: verbTrap &+ 32_000)
            return M8UniversalGameReceipt16B(
                stateMerkle32: 0,
                conservedFieldSumLo32: UInt32(truncatingIfNeeded: initialConservedFieldSum64),
                conservedInventoryMassGrams32: UInt32(truncatingIfNeeded: inventory.computeTotalMassGrams()),
                trapOrZero16: shortTrap,
                goalsSatisfiedMask8: 0,
                sessionOutcome8: 0
            )
        }

        // Exact pairwise finite-volume flux across the finite stage (100% conserved)
        if gridW > 1 && gridH > 0 && cells.count == gridW * gridH {
            for z in 0..<gridH {
                let row = z * gridW
                for x in 0..<(gridW - 1) {
                    exchangeConservedField(idxA: row + x, idxB: row + x + 1)
                }
            }
            if gridH > 1 {
                for z in 0..<(gridH - 1) {
                    let row = z * gridW
                    for x in 0..<gridW {
                        exchangeConservedField(idxA: row + x, idxB: row + gridW + x)
                    }
                }
            }
        }

        // Evaluate declarative goals & compute exact state Merkle + conservation sums
        var fieldSum: Int64 = 0
        var merkle: UInt32 = 0x811C_9DC5 ^ cartridgeIdHash32 ^ currentTick32
        for c in cells {
            fieldSum &+= Int64(c.conservedField32)
            merkle = (merkle ^ UInt32(bitPattern: c.conservedField32) ^ UInt32(c.occupantItemSlot16)) &* 0x0100_0193
        }
        for s in inventory.slots {
            merkle = (merkle ^ UInt32(s.holderKind8) ^ (UInt32(s.holderActorOrCellId16) << 8)) &* 0x0100_0193
        }

        var satisfiedMask: UInt8 = 0
        var primaryTotal: UInt8 = 0
        var primaryMet: UInt8 = 0
        var defeatTriggered = false

        for gIdx in 0..<goals.count {
            let g = goals[gIdx]
            var metric: Int32 = 0
            if g.kind8 == 1 || g.kind8 == 2 {
                // Aggregate max (kind 1) or min (kind 2) conservedField32 across targetZoneId8
                var agg: Int32 = (g.kind8 == 1) ? Int32.min : Int32.max
                var found = false
                for c in cells where c.zoneId8 == g.targetZoneId8 {
                    found = true
                    if g.kind8 == 1 {
                        if c.conservedField32 > agg { agg = c.conservedField32 }
                    } else {
                        if c.conservedField32 < agg { agg = c.conservedField32 }
                    }
                }
                metric = found ? agg : 0
            } else if g.kind8 == 3 {
                // Count mounted stage items matching filterId16 (or all if 0) inside targetZoneId8
                var cnt: Int32 = 0
                for c in cells where c.zoneId8 == g.targetZoneId8 && c.occupantItemSlot16 != 0xFFFF {
                    let sIdx = Int(c.occupantItemSlot16)
                    if sIdx < inventory.slots.count {
                        let arch = inventory.slots[sIdx].archetypeId16
                        if g.filterId16 == 0 || arch == g.filterId16 { cnt &+= 1 }
                    }
                }
                metric = cnt
            } else {
                // Kind 4: SurviveTicks
                metric = Int32(bitPattern: currentTick32)
            }

            let rawMet = comparePredicate(actual: metric, target: g.targetValue32, comparator8: g.comparator8)
            if rawMet {
                if goalHoldTicks[gIdx] < 255 { goalHoldTicks[gIdx] &+= 1 }
            } else {
                goalHoldTicks[gIdx] = 0
            }

            let held = goalHoldTicks[gIdx] >= g.requiredHoldTicks8
            if held && gIdx < 8 {
                satisfiedMask |= UInt8(1 << gIdx)
            }
            if (g.goalFlags8 & 0x02) != 0 && held {
                defeatTriggered = true
            } else if (g.goalFlags8 & 0x01) != 0 {
                primaryTotal &+= 1
                if held { primaryMet &+= 1 }
            }
        }

        let outcome: UInt8
        if defeatTriggered {
            outcome = 2
        } else if primaryTotal > 0 && primaryMet == primaryTotal {
            outcome = 1
        } else {
            outcome = 0
        }

        return M8UniversalGameReceipt16B(
            stateMerkle32: merkle,
            conservedFieldSumLo32: UInt32(truncatingIfNeeded: fieldSum),
            conservedInventoryMassGrams32: UInt32(truncatingIfNeeded: inventory.computeTotalMassGrams()),
            trapOrZero16: 0,
            goalsSatisfiedMask8: satisfiedMask,
            sessionOutcome8: outcome
        )
    }
}

// MARK: - 4. Court #149 Ratifier (Deconflicted Gates -32837..-32840)

public enum M8UniversalDataDrivenGameCourt {
    /// Deconflicted trap codes (-32837..-32840) for Court #149.
    public static let gateStagePlacementOrSchemaViolation: Int32 = -32837
    public static let gateInventoryDuplicationOrLeak: Int32 = -32838
    public static let gateHardcodedGameSpecificRuleFound: Int32 = -32839
    public static let gateGoalEvaluatorNonDeterministic: Int32 = -32840

    /// Ratifies that a universal game run had zero placement/schema violations (-32837),
    /// exact inventory & field mass conservation (-32838), >= 3 distinct external cartridges
    /// proven on the same compiled engine binary (-32839), and exact replay determinism (-32840).
    public static func ratifyUniversalDataDrivenGame(
        expectedFieldSumLo32: UInt32,
        expectedInventoryMassGrams32: UInt32,
        distinctCartridgesProvenCount: UInt8,
        primaryReceipt: M8UniversalGameReceipt16B,
        replayReceipt: M8UniversalGameReceipt16B
    ) -> Int32 {
        if primaryReceipt.trapOrZero16 != 0 {
            if primaryReceipt.trapOrZero16 == -838 { return gateInventoryDuplicationOrLeak }
            return gateStagePlacementOrSchemaViolation
        }
        if primaryReceipt.conservedFieldSumLo32 != expectedFieldSumLo32 ||
           primaryReceipt.conservedInventoryMassGrams32 != expectedInventoryMassGrams32 {
            return gateInventoryDuplicationOrLeak
        }
        if distinctCartridgesProvenCount < 3 {
            return gateHardcodedGameSpecificRuleFound
        }
        if primaryReceipt.stateMerkle32 != replayReceipt.stateMerkle32 ||
           primaryReceipt.goalsSatisfiedMask8 != replayReceipt.goalsSatisfiedMask8 ||
           primaryReceipt.sessionOutcome8 != replayReceipt.sessionOutcome8 {
            return gateGoalEvaluatorNonDeterministic
        }
        return 0
    }
}
