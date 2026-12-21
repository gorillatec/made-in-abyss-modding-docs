#include "MIAGimmickState.h"
#include "MIAGameInstance.h"
#include "MIAFlagManagerSubsystem.h"

UMIAGimmickState::UMIAGimmickState() {
}

void UMIAGimmickState::SetSeesawRockState(int32 Index, const FVector& MeshLocation, const FRotator& MeshRotation) {
    if (Index <= 0) return;
    auto* Stored = SeesawRockStates.FindByPredicate([Index](const FMIASeesawRockState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) {
        Stored = &SeesawRockStates.AddDefaulted_GetRef();
        Stored->Index = Index;
    }
    Stored->MeshLocation = MeshLocation;
    Stored->MeshRotation = MeshRotation;
}

void UMIAGimmickState::SetSecretDoorRockState(int32 Index, int32 PickelCount) {
    if (Index <= 0) return;
    auto* Stored = SecretDoorRockStates.FindByPredicate([Index](const FMIASecretDoorRockState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) {
        Stored = &SecretDoorRockStates.AddDefaulted_GetRef();
        Stored->Index = Index;
    }
    Stored->PickelCount = PickelCount;
}

void UMIAGimmickState::SetPlacedItemState(const int32 MapNo, const int32 Index, const bool bPicked) {
    if (MapNo <= 0 || Index <= 0) return;
    auto* Stored = PlacedItemStates.FindByPredicate([MapNo, Index](const FMIAPlacedItemState& Row) {
        return Row.MapNo == MapNo && Row.Index == Index;
    });
    if (!Stored) {
        Stored = &PlacedItemStates.AddDefaulted_GetRef();
        Stored->MapNo = MapNo;
        Stored->Index = Index;
    }
    Stored->bPicked = bPicked;
}

void UMIAGimmickState::SetMovableRockState(int32 Index, int32 RockState, const FVector& Location, const FVector& MeshLocation, const FRotator& MeshRotation) {
    if (Index <= 0) return;
    auto* Stored = MovableRockStates.FindByPredicate([Index](const FMIAMovableRockState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) {
        Stored = &MovableRockStates.AddDefaulted_GetRef();
        Stored->Index = Index;
    }
    Stored->RockState = RockState;
    Stored->Location = Location;
    Stored->MeshLocation = MeshLocation;
    Stored->MeshRotation = MeshRotation;
}

void UMIAGimmickState::SetMiningPointStateCurrentMap(int32 Index, int32 PickelCount, int32 ItemId) {
    if (const auto* Instance = UMIAGameInstance::GetGameInstance()) {
        SetMiningPointState(Instance->PlayMapNo, Index, PickelCount, ItemId);
    }
}

void UMIAGimmickState::SetMiningPointState(int32 MapNo, int32 Index, int32 PickelCount, int32 ItemId) {
    if (MapNo <= 0 || Index <= 0) return;
    auto* Stored = MiningPointStates.FindByPredicate([MapNo, Index](const FMIAMiningPointState& Row) {
        return Row.MapNo == MapNo && Row.Index == Index;
    });
    if (!Stored) {
        Stored = &MiningPointStates.AddDefaulted_GetRef();
        Stored->MapNo = MapNo;
        Stored->Index = Index;
    }
    Stored->PickelCount = PickelCount;
    Stored->ItemId = ItemId;
}

void UMIAGimmickState::SetLaserAndMirrorState(int32 Index, const FVector& Location) {
    if (Index <= 0) return;
    auto* Stored = LaserAndMirrorStates.FindByPredicate([Index](const FMIALaserAndMirrorState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) {
        Stored = &LaserAndMirrorStates.AddDefaulted_GetRef();
        Stored->Index = Index;
    }
    Stored->Location = Location;
}

void UMIAGimmickState::SetInformShipStateCurrentMap(const int32 Index, const int32 ShipState) {
    if (const auto* Game = UMIAGameInstance::GetGameInstance()) {
        SetInformShipState(Game->PlayMapNo, Index, ShipState);
    }
}

void UMIAGimmickState::SetInformShipState(const int32 MapNo, const int32 Index, const int32 ShipState) {
    if (MapNo <= 0 || Index <= 0) return;
    for (auto& Entry : InformShipStates) {
        if (Entry.MapNo == MapNo && Entry.Index == Index) {
            Entry.ShipState = ShipState;
            return;
        }
    }
    auto& Entry = InformShipStates.AddDefaulted_GetRef();
    Entry.MapNo = MapNo;
    Entry.Index = Index;
    Entry.ShipState = ShipState;
}

void UMIAGimmickState::SetGlassRockState(int32 Index, bool bDestroyed) {
    if (Index <= 0) return;
    auto* Stored = GlassRockStates.FindByPredicate([Index](const FMIAGlassRockState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) {
        Stored = &GlassRockStates.AddDefaulted_GetRef();
        Stored->Index = Index;
    }
    Stored->bDestroyed = bDestroyed;
}

void UMIAGimmickState::SetDroppedItemState(const int32 Index, const int32 ItemId, const float ElapsedTime, const FVector& Location, const FRotator& Rotation) {
    if (Index <= 0) return;
    auto* Stored = DroppedItemStates.FindByPredicate([Index](const FMIADroppedItemState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) {
        Stored = &DroppedItemStates.AddDefaulted_GetRef();
        Stored->Index = Index;
    }
    Stored->ItemId = ItemId;
    Stored->ElapsedTime = ElapsedTime;
    Stored->Location = Location;
    Stored->Rotation = Rotation;
}

void UMIAGimmickState::SetDominoStonesState(int32 Index, int32 Direction) {
    if (Index <= 0) return;
    auto* Stored = DominoStonesStates.FindByPredicate([Index](const FMIADominoStonesState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) {
        Stored = &DominoStonesStates.AddDefaulted_GetRef();
        Stored->Index = Index;
    }
    Stored->Direction = Direction;
}

void UMIAGimmickState::SetCollectingState(const int32 MapNo, const int32 Index, const int32 CollectingState) {
    if (MapNo <= 0 || Index <= 0) return;
    auto* Stored = CollectingStates.FindByPredicate([MapNo, Index](const FMIACollectingState& Row) {
        return Row.MapNo == MapNo && Row.Index == Index;
    });
    if (!Stored) {
        Stored = &CollectingStates.AddDefaulted_GetRef();
        Stored->MapNo = MapNo;
        Stored->Index = Index;
    }
    Stored->CollectingState = CollectingState;
}

void UMIAGimmickState::SetBurnMarkForFecalState(const int32 MapNo, const int32 Index, const int32 FecalState) {
    if (MapNo <= 0 || Index <= 0) return;
    auto* Stored = BurnMarkForFecalStates.FindByPredicate([MapNo, Index](const FMIABurnMarkForFecalState& Row) {
        return Row.MapNo == MapNo && Row.Index == Index;
    });
    if (!Stored) {
        Stored = &BurnMarkForFecalStates.AddDefaulted_GetRef();
        Stored->MapNo = MapNo;
        Stored->Index = Index;
    }
    Stored->FecalState = FecalState;
}

void UMIAGimmickState::SetBackpackOfExplorerStateCurrentMap(int32 Index, int32 BackpackState) {
    if (const auto* Game = UMIAGameInstance::GetGameInstance()) {
        SetBackpackOfExplorerState(Game->PlayMapNo, Index, BackpackState);
    }
}

void UMIAGimmickState::SetBackpackOfExplorerState(int32 MapNo, int32 Index, int32 BackpackState) {
    if (MapNo <= 0 || Index <= 0) return;
    for (auto& Entry : BackpackOfExplorerStates) {
        if (Entry.MapNo == MapNo && Entry.Index == Index) {
            Entry.BackpackState = BackpackState;
            return;
        }
    }
    auto& Entry = BackpackOfExplorerStates.AddDefaulted_GetRef();
    Entry.MapNo = MapNo;
    Entry.Index = Index;
    Entry.BackpackState = BackpackState;
}

void UMIAGimmickState::SetAppleTreeState(const int32 MapNo, const int32 Index, const TArray<bool>& AppleExists) {
    if (MapNo <= 0 || Index <= 0) return;
    auto* Stored = AppleTreeStates.FindByPredicate([MapNo, Index](const FMIAAppleTreeState& Row) {
        return Row.MapNo == MapNo && Row.Index == Index;
    });
    if (!Stored) {
        Stored = &AppleTreeStates.AddDefaulted_GetRef();
        Stored->MapNo = MapNo;
        Stored->Index = Index;
    }
    Stored->AppleExists = AppleExists;
}

void UMIAGimmickState::SetAmakagameState(int32 Index, bool bDefeated) {
    if (Index <= 0) return;
    auto* Stored = AmakagameStates.FindByPredicate([Index](const FMIAAmakagameState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) {
        Stored = &AmakagameStates.AddDefaulted_GetRef();
        Stored->Index = Index;
    }
    Stored->bDefeated = bDefeated;
}

void UMIAGimmickState::RemoveDroppedItemState(const int32 Index) {
    const int32 Slot = DroppedItemStates.IndexOfByPredicate([Index](const FMIADroppedItemState& Row) {
        return Row.Index == Index;
    });
    if (Slot != INDEX_NONE) DroppedItemStates.RemoveAt(Slot);
}

void UMIAGimmickState::OnLevelSetup() {
}

bool UMIAGimmickState::IsInformShipExists(const int32 MapNo) const {
    return MapNo > 0 && MapNo <= 50 && InformShipExists.IsValidIndex(MapNo - 1) &&
           InformShipExists[MapNo - 1];
}

bool UMIAGimmickState::IsBackpackOfExplorerExists(int32 MapNo) const {
    return MapNo > 0 && MapNo <= 50 && BackpackOfExplorerExists.IsValidIndex(MapNo - 1) &&
           BackpackOfExplorerExists[MapNo - 1];
}

void UMIAGimmickState::InitInformShipExists() {
    InformShipExists.Init(false, 50);
    const auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game || Game->bIsHelloMode) return;
    const auto* Flags = Game->GetFlagManager();
    if (!Flags) return;
    TArray<int32> Candidates;
    for (int32 Stage = 1; Stage <= 50; ++Stage) {
        if (!Flags->IsEnteredStage(Stage)) continue;
        switch (Stage) {
        case 16: case 23: case 24: case 26: case 29: case 44: case 49: case 50:
            break;
        default:
            Candidates.Add(Stage);
            break;
        }
    }
    if (Candidates.Num() > 1) {
        for (int32 Slot = 0; Slot < Candidates.Num(); ++Slot) {
            Candidates.Swap(Slot, Slot + FMath::RandHelper(Candidates.Num() - Slot));
        }
    }
    for (int32 Slot = 0; Slot < (Candidates.Num() + 1) / 2; ++Slot) {
        InformShipExists[Candidates[Slot] - 1] = true;
    }
}

void UMIAGimmickState::InitBackpackOfExplorerExists() {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    BackpackOfExplorerExists.Init(false, 50);
    if (!Game || Game->bIsHelloMode) return;
    for (int32 MapIndex = 0; MapIndex < 50; ++MapIndex) {
        const int32 Roll = FMath::Min(99, FMath::TruncToInt(FMath::Rand() * (100.f / RAND_MAX)));
        BackpackOfExplorerExists[MapIndex] = Roll < 20;
    }
}

void UMIAGimmickState::InitAbyssStates() {
    ClearAbyssStates();
}

void UMIAGimmickState::GetSeesawRockState(int32 Index, bool& bFound, FVector& MeshLocation, FRotator& MeshRotation) {
    bFound = false;
    if (Index <= 0) return;
    const auto* Stored = SeesawRockStates.FindByPredicate([Index](const FMIASeesawRockState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) return;
    bFound = true;
    MeshLocation = Stored->MeshLocation;
    MeshRotation = Stored->MeshRotation;
}

void UMIAGimmickState::GetSecretDoorRockState(int32 Index, int32& PickelCount) {
    if (Index <= 0) return;
    const auto* Stored = SecretDoorRockStates.FindByPredicate([Index](const FMIASecretDoorRockState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) return;
    PickelCount = Stored->PickelCount;
}

void UMIAGimmickState::GetPlacedItemState(const int32 MapNo, const int32 Index, bool& bPicked) {
    if (MapNo <= 0 || Index <= 0) return;
    const auto* Stored = PlacedItemStates.FindByPredicate([MapNo, Index](const FMIAPlacedItemState& Row) {
        return Row.MapNo == MapNo && Row.Index == Index;
    });
    if (!Stored) return;
    bPicked = Stored->bPicked;
}

void UMIAGimmickState::GetMovableRockState(int32 Index, bool& bFound, int32& RockState, FVector& Location, FVector& MeshLocation, FRotator& MeshRotation) {
    bFound = false;
    if (Index <= 0) return;
    const auto* Stored = MovableRockStates.FindByPredicate([Index](const FMIAMovableRockState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) return;
    bFound = true;
    RockState = Stored->RockState;
    Location = Stored->Location;
    MeshLocation = Stored->MeshLocation;
    MeshRotation = Stored->MeshRotation;
}

void UMIAGimmickState::GetMiningPointStateCurrentMap(int32 Index, int32& PickelCount, int32& ItemId) {
    if (const auto* Instance = UMIAGameInstance::GetGameInstance()) {
        GetMiningPointState(Instance->PlayMapNo, Index, PickelCount, ItemId);
    }
}

void UMIAGimmickState::GetMiningPointState(int32 MapNo, int32 Index, int32& PickelCount, int32& ItemId) {
    if (MapNo <= 0 || Index <= 0) return;
    const auto* Stored = MiningPointStates.FindByPredicate([MapNo, Index](const FMIAMiningPointState& Row) {
        return Row.MapNo == MapNo && Row.Index == Index;
    });
    if (!Stored) return;
    PickelCount = Stored->PickelCount;
    ItemId = Stored->ItemId;
}

void UMIAGimmickState::GetLaserAndMirrorState(int32 Index, bool& bFound, FVector& Location) {
    bFound = false;
    if (Index <= 0) return;
    const auto* Stored = LaserAndMirrorStates.FindByPredicate([Index](const FMIALaserAndMirrorState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) return;
    bFound = true;
    Location = Stored->Location;
}

void UMIAGimmickState::GetInformShipStateCurrentMap(const int32 Index, int32& ShipState) {
    if (const auto* Game = UMIAGameInstance::GetGameInstance()) {
        GetInformShipState(Game->PlayMapNo, Index, ShipState);
    }
}

void UMIAGimmickState::GetInformShipState(const int32 MapNo, const int32 Index, int32& ShipState) {
    if (Index <= 0 || !IsInformShipExists(MapNo)) return;
    for (const auto& Entry : InformShipStates) {
        if (Entry.MapNo == MapNo && Entry.Index == Index) {
            ShipState = Entry.ShipState;
            return;
        }
    }
}

void UMIAGimmickState::GetGlassRockState(int32 Index, bool& bDestroyed) {
    if (Index <= 0) return;
    const auto* Stored = GlassRockStates.FindByPredicate([Index](const FMIAGlassRockState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) return;
    bDestroyed = Stored->bDestroyed;
}

void UMIAGimmickState::GetDroppedItemStates(TArray<FMIADroppedItemState>& States) {
    States.Append(DroppedItemStates);
}

void UMIAGimmickState::GetDroppedItemState(const int32 Index, bool& bFound, int32& ItemId, float& ElapsedTime, FVector& Location, FRotator& Rotation) {
    bFound = false;
    if (Index <= 0) return;
    for (const auto& Entry : DroppedItemStates) {
        if (Entry.Index != Index) continue;
        bFound = true;
        ItemId = Entry.ItemId;
        ElapsedTime = Entry.ElapsedTime;
        Location = Entry.Location;
        Rotation = Entry.Rotation;
        return;
    }
}

void UMIAGimmickState::GetDroppedItemIndex(int32& Index) {
    Index = 1001;
    while (DroppedItemStates.ContainsByPredicate([Index](const FMIADroppedItemState& Row) {
        return Row.Index == Index;
    })) ++Index;
}

void UMIAGimmickState::GetDominoStonesState(int32 Index, int32& Direction) {
    if (Index <= 0) return;
    const auto* Stored = DominoStonesStates.FindByPredicate([Index](const FMIADominoStonesState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) return;
    Direction = Stored->Direction;
}

void UMIAGimmickState::GetCollectingState(const int32 MapNo, const int32 Index, int32& CollectingState) {
    if (MapNo <= 0 || Index <= 0) return;
    const auto* Stored = CollectingStates.FindByPredicate([MapNo, Index](const FMIACollectingState& Row) {
        return Row.MapNo == MapNo && Row.Index == Index;
    });
    if (!Stored) return;
    CollectingState = Stored->CollectingState;
}

void UMIAGimmickState::GetBurnMarkForFecalState(const int32 MapNo, const int32 Index, int32& FecalState) {
    if (MapNo <= 0 || Index <= 0) return;
    const auto* Stored = BurnMarkForFecalStates.FindByPredicate([MapNo, Index](const FMIABurnMarkForFecalState& Row) {
        return Row.MapNo == MapNo && Row.Index == Index;
    });
    if (!Stored) return;
    FecalState = Stored->FecalState;
}

void UMIAGimmickState::GetBackpackOfExplorerStateCurrentMap(int32 Index, int32& BackpackState) {
    if (const auto* Game = UMIAGameInstance::GetGameInstance()) {
        GetBackpackOfExplorerState(Game->PlayMapNo, Index, BackpackState);
    }
}

void UMIAGimmickState::GetBackpackOfExplorerState(int32 MapNo, int32 Index, int32& BackpackState) {
    if (Index <= 0 || !IsBackpackOfExplorerExists(MapNo)) return;
    for (const auto& Entry : BackpackOfExplorerStates) {
        if (Entry.MapNo == MapNo && Entry.Index == Index) {
            BackpackState = Entry.BackpackState;
            return;
        }
    }
}

void UMIAGimmickState::GetAppleTreeState(const int32 MapNo, const int32 Index, bool& bFound, TArray<bool>& AppleExists) {
    if (MapNo <= 0 || Index <= 0) return;
    const auto* Stored = AppleTreeStates.FindByPredicate([MapNo, Index](const FMIAAppleTreeState& Row) {
        return Row.MapNo == MapNo && Row.Index == Index;
    });
    if (!Stored) return;
    bFound = true;
    AppleExists = Stored->AppleExists;
}

void UMIAGimmickState::GetAmakagameState(int32 Index, bool& bDefeated) {
    if (Index <= 0) return;
    const auto* Stored = AmakagameStates.FindByPredicate([Index](const FMIAAmakagameState& Row) {
        return Row.Index == Index;
    });
    if (!Stored) return;
    bDefeated = Stored->bDefeated;
}

void UMIAGimmickState::ClearPlacedItemState() {
    PlacedItemStates.Empty();
}

void UMIAGimmickState::ClearMiningPointState() {
    MiningPointStates.Empty();
}

void UMIAGimmickState::ClearMapStates() {
    SecretDoorRockStates.Empty();
    DominoStonesStates.Empty();
    MovableRockStates.Empty();
    SeesawRockStates.Empty();
    LaserAndMirrorStates.Empty();
    GlassRockStates.Empty();
    AmakagameStates.Empty();
    DroppedItemStates.Empty();
}

void UMIAGimmickState::ClearInformShipState() {
    InformShipStates.Empty();
    InformShipExists.Empty();
}

void UMIAGimmickState::ClearCollectingState() {
    CollectingStates.Empty();
}

void UMIAGimmickState::ClearBurnMarkForFecalState() {
    BurnMarkForFecalStates.Empty();
}

void UMIAGimmickState::ClearBackpackOfExplorerState() {
    BackpackOfExplorerStates.Empty();
    BackpackOfExplorerExists.Empty();
}

void UMIAGimmickState::ClearAppleTreeState() {
    AppleTreeStates.Empty();
}

void UMIAGimmickState::ClearAbyssStates() {
    ClearMiningPointState();
    ClearBurnMarkForFecalState();
    ClearPlacedItemState();
    ClearCollectingState();
    ClearAppleTreeState();
    ClearBackpackOfExplorerState();
    ClearInformShipState();
    ClearMapStates();
}


