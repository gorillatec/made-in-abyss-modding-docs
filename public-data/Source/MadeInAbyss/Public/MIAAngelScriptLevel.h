#pragma once
#include "CoreMinimal.h"
// LinearColor is supplied by CoreMinimal.h
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "Engine/LevelScriptActor.h"
#include "EExEventType.h"
#include "MIAReturnPointInfo.h"
#include "MIAAngelScriptLevel.generated.h"

class AActor;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAAngelScriptLevel : public ALevelScriptActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsPlayEvent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bStopRandomSpawn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCanSaved;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bNotSaveInEvent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bNotFastTravel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseReturnPoint;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<AActor*, FMIAReturnPointInfo> ReturnPointList;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FName, int32> SubLevelMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CurseVolume;
    
    AMIAAngelScriptLevel(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void UnsetReturnPoint(const AActor* Point);
    
    UFUNCTION(BlueprintCallable)
    void UnloadSubLevel(FName LevelName);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool TalkEvent(AActor* TalkTarget);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ShopReactionEvent(const bool bIsBuy, const int32 ItemId);
    
    UFUNCTION(BlueprintCallable)
    void SetReturnPoint(const AActor* Point, const bool bInCanSaved, const int32 Priority);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetPause(const bool bIsPause);
    
    UFUNCTION(BlueprintCallable)
    void SetCurseVolume(const float Volume);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OverlapEvent(const int32 EventNo);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OrthEvent(const int32 Point, const int32 Floor);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnPostInitializeComponents();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool MiningEvent(const AActor* Actor, const int32 ItemId);
    
protected:
    UFUNCTION(BlueprintCallable)
    void LoadSubLevelCompleted();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void LeaveTerritoryEvent(const int32 EnemyId);
    
    UFUNCTION(BlueprintCallable)
    bool IsSubLevelLoaded();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool IsShowedTutorial(const int32 ID, const bool bBusyCheck);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool IsMapPointActive(const int32 MapNo, const int32 MapPoint);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void HideAllTalkActor(const bool bHide);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    int32 GetRandomMapLotNo(const int32 MapNo);
    
    UFUNCTION(BlueprintCallable)
    FLinearColor GetLightColor();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool FallingDeathEvent();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool ExtraEvent(const EExEventType EventType, const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void EnterTerritoryEvent(const int32 EnemyId);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void EnemyDeathEvent(const FName Tag, const int32 EnemyId);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool DrawTutorial(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    FName DebugCameraAdjustment(const FVector Loc, const FRotator rot, const int32 CamNo, FVector& NewLoc, FRotator& NewRot, int32& DefCamNo);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool DeathEvent();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ChangeMap(const int32 MapNo, const int32 MapPoint);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ChangeFloor(const int32 Floor);
    
    UFUNCTION(BlueprintCallable)
    bool CanUseBulletinShip();
    
    UFUNCTION(BlueprintCallable)
    bool CanFastTravel();
    
    UFUNCTION(BlueprintCallable)
    void AsyncLoadSubLevel(FName LevelName);
    
    UFUNCTION(BlueprintCallable)
    void ASRemoteEvent(const FName EventName);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ApplySequenceBacklogs();

private:
    TWeakObjectPtr<AActor> ActiveReturnPoint;
    void SelectReturnPoint();

private:
    int32 PendingSubLevels = 0;
};

