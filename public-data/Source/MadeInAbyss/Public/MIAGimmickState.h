#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "MIAAmakagameState.h"
#include "MIAAppleTreeState.h"
#include "MIABackpackOfExplorerState.h"
#include "MIABurnMarkForFecalState.h"
#include "MIACollectingState.h"
#include "MIADominoStonesState.h"
#include "MIADroppedItemState.h"
#include "MIAGlassRockState.h"
#include "MIAInformShipState.h"
#include "MIALaserAndMirrorState.h"
#include "MIAMiningPointState.h"
#include "MIAMovableRockState.h"
#include "MIAPlacedItemState.h"
#include "MIASecretDoorRockState.h"
#include "MIASeesawRockState.h"
#include "MIAGimmickState.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGimmickState : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMiningPointState> MiningPointStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASecretDoorRockState> SecretDoorRockStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIADominoStonesState> DominoStonesStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMovableRockState> MovableRockStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASeesawRockState> SeesawRockStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIALaserAndMirrorState> LaserAndMirrorStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAGlassRockState> GlassRockStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIABackpackOfExplorerState> BackpackOfExplorerStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<bool> BackpackOfExplorerExists;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIADroppedItemState> DroppedItemStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAInformShipState> InformShipStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<bool> InformShipExists;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIABurnMarkForFecalState> BurnMarkForFecalStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPlacedItemState> PlacedItemStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIACollectingState> CollectingStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAAppleTreeState> AppleTreeStates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAAmakagameState> AmakagameStates;
    
    UMIAGimmickState();

    UFUNCTION(BlueprintCallable)
    void SetSeesawRockState(int32 Index, const FVector& MeshLocation, const FRotator& MeshRotation);
    
    UFUNCTION(BlueprintCallable)
    void SetSecretDoorRockState(int32 Index, int32 PickelCount);
    
    UFUNCTION(BlueprintCallable)
    void SetPlacedItemState(const int32 MapNo, const int32 Index, const bool bPicked);
    
    UFUNCTION(BlueprintCallable)
    void SetMovableRockState(int32 Index, int32 RockState, const FVector& Location, const FVector& MeshLocation, const FRotator& MeshRotation);
    
    UFUNCTION(BlueprintCallable)
    void SetMiningPointStateCurrentMap(int32 Index, int32 PickelCount, int32 ItemId);
    
    UFUNCTION(BlueprintCallable)
    void SetMiningPointState(int32 MapNo, int32 Index, int32 PickelCount, int32 ItemId);
    
    UFUNCTION(BlueprintCallable)
    void SetLaserAndMirrorState(int32 Index, const FVector& Location);
    
    UFUNCTION(BlueprintCallable)
    void SetInformShipStateCurrentMap(const int32 Index, const int32 ShipState);
    
    UFUNCTION(BlueprintCallable)
    void SetInformShipState(const int32 MapNo, const int32 Index, const int32 ShipState);
    
    UFUNCTION(BlueprintCallable)
    void SetGlassRockState(int32 Index, bool bDestroyed);
    
    UFUNCTION(BlueprintCallable)
    void SetDroppedItemState(const int32 Index, const int32 ItemId, const float ElapsedTime, const FVector& Location, const FRotator& Rotation);
    
    UFUNCTION(BlueprintCallable)
    void SetDominoStonesState(int32 Index, int32 Direction);
    
    UFUNCTION(BlueprintCallable)
    void SetCollectingState(const int32 MapNo, const int32 Index, const int32 CollectingState);
    
    UFUNCTION(BlueprintCallable)
    void SetBurnMarkForFecalState(const int32 MapNo, const int32 Index, const int32 FecalState);
    
    UFUNCTION(BlueprintCallable)
    void SetBackpackOfExplorerStateCurrentMap(int32 Index, int32 BackpackState);
    
    UFUNCTION(BlueprintCallable)
    void SetBackpackOfExplorerState(int32 MapNo, int32 Index, int32 BackpackState);
    
    UFUNCTION(BlueprintCallable)
    void SetAppleTreeState(const int32 MapNo, const int32 Index, const TArray<bool>& AppleExists);
    
    UFUNCTION(BlueprintCallable)
    void SetAmakagameState(int32 Index, bool bDefeated);
    
    UFUNCTION(BlueprintCallable)
    void RemoveDroppedItemState(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    void OnLevelSetup();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsInformShipExists(const int32 MapNo) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsBackpackOfExplorerExists(int32 MapNo) const;
    
    UFUNCTION(BlueprintCallable)
    void InitInformShipExists();
    
    UFUNCTION(BlueprintCallable)
    void InitBackpackOfExplorerExists();
    
    UFUNCTION(BlueprintCallable)
    void InitAbyssStates();
    
    UFUNCTION(BlueprintCallable)
    void GetSeesawRockState(int32 Index, bool& bFound, FVector& MeshLocation, FRotator& MeshRotation);
    
    UFUNCTION(BlueprintCallable)
    void GetSecretDoorRockState(int32 Index, int32& PickelCount);
    
    UFUNCTION(BlueprintCallable)
    void GetPlacedItemState(const int32 MapNo, const int32 Index, bool& bPicked);
    
    UFUNCTION(BlueprintCallable)
    void GetMovableRockState(int32 Index, bool& bFound, int32& RockState, FVector& Location, FVector& MeshLocation, FRotator& MeshRotation);
    
    UFUNCTION(BlueprintCallable)
    void GetMiningPointStateCurrentMap(int32 Index, int32& PickelCount, int32& ItemId);
    
    UFUNCTION(BlueprintCallable)
    void GetMiningPointState(int32 MapNo, int32 Index, int32& PickelCount, int32& ItemId);
    
    UFUNCTION(BlueprintCallable)
    void GetLaserAndMirrorState(int32 Index, bool& bFound, FVector& Location);
    
    UFUNCTION(BlueprintCallable)
    void GetInformShipStateCurrentMap(const int32 Index, int32& ShipState);
    
    UFUNCTION(BlueprintCallable)
    void GetInformShipState(const int32 MapNo, const int32 Index, int32& ShipState);
    
    UFUNCTION(BlueprintCallable)
    void GetGlassRockState(int32 Index, bool& bDestroyed);
    
    UFUNCTION(BlueprintCallable)
    void GetDroppedItemStates(TArray<FMIADroppedItemState>& States);
    
    UFUNCTION(BlueprintCallable)
    void GetDroppedItemState(const int32 Index, bool& bFound, int32& ItemId, float& ElapsedTime, FVector& Location, FRotator& Rotation);
    
    UFUNCTION(BlueprintCallable)
    void GetDroppedItemIndex(int32& Index);
    
    UFUNCTION(BlueprintCallable)
    void GetDominoStonesState(int32 Index, int32& Direction);
    
    UFUNCTION(BlueprintCallable)
    void GetCollectingState(const int32 MapNo, const int32 Index, int32& CollectingState);
    
    UFUNCTION(BlueprintCallable)
    void GetBurnMarkForFecalState(const int32 MapNo, const int32 Index, int32& FecalState);
    
    UFUNCTION(BlueprintCallable)
    void GetBackpackOfExplorerStateCurrentMap(int32 Index, int32& BackpackState);
    
    UFUNCTION(BlueprintCallable)
    void GetBackpackOfExplorerState(int32 MapNo, int32 Index, int32& BackpackState);
    
    UFUNCTION(BlueprintCallable)
    void GetAppleTreeState(const int32 MapNo, const int32 Index, bool& bFound, TArray<bool>& AppleExists);
    
    UFUNCTION(BlueprintCallable)
    void GetAmakagameState(int32 Index, bool& bDefeated);
    
    UFUNCTION(BlueprintCallable)
    void ClearPlacedItemState();
    
    UFUNCTION(BlueprintCallable)
    void ClearMiningPointState();
    
    UFUNCTION(BlueprintCallable)
    void ClearMapStates();
    
    UFUNCTION(BlueprintCallable)
    void ClearInformShipState();
    
    UFUNCTION(BlueprintCallable)
    void ClearCollectingState();
    
    UFUNCTION(BlueprintCallable)
    void ClearBurnMarkForFecalState();
    
    UFUNCTION(BlueprintCallable)
    void ClearBackpackOfExplorerState();
    
    UFUNCTION(BlueprintCallable)
    void ClearAppleTreeState();
    
    UFUNCTION(BlueprintCallable)
    void ClearAbyssStates();
    
};

