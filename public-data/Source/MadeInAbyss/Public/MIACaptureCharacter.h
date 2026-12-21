#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "EWhistleRank.h"
#include "MIACaptureCharacterDelegateDelegate.h"
#include "MIACharacterAppearance.h"
#include "MIAEquipCostume.h"
#include "MIAHoldingItemInfo.h"
#include "MIACaptureCharacter.generated.h"

class UBlendSpaceBase;
class UMIABloodyExpressionComponent;
class UMIAHoldingItemManagerComponent;
class UMIAModularCharacterComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIACaptureCharacter : public ACharacter {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACaptureCharacterDelegate OnLoadedCharacter;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAModularCharacterComponent* ModCharaComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAHoldingItemManagerComponent* HoldingItemManagerComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIABloodyExpressionComponent* BloodyExpressionComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsLoading;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bFixed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bBleeding;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 GeneratedCharaId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterAppearance GeneratedAppearance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAEquipCostume GeneratedCostume;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> GeneratedAdditionalParts;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bGeneratedNamed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bGeneratedPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EWhistleRank GeneratedWhistleRank;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bGeneratedSecondWhistle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bGeneratedRoomWear;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ReqCharaId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterAppearance ReqAppearance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAEquipCostume ReqCostume;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> ReqAdditionalParts;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bReqNamed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bReqPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EWhistleRank ReqWhistleRank;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bReqSecondWhistle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bReqRoomWear;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpaceBase* SeekerIdleWalkRun;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpaceBase* SeekerIdleWalkRun_Bkpk;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<UBlendSpaceBase> IdleWalkRun;
    
    AMIACaptureCharacter(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool ShowParts(const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    FMIAEquipCostume SetRuckId(const FMIAEquipCostume InCostume, const int32 RuckId);
    
    UFUNCTION(BlueprintCallable)
    void SetRequestToGeneratedInfo();
    
    UFUNCTION(BlueprintCallable)
    void SetRequestInfo(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bInNamed, const int32 InCharaId, const bool bInPlayer, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
    
    UFUNCTION(BlueprintCallable)
    void SetIdleWalkRun(UBlendSpaceBase* Asset);
    
    UFUNCTION(BlueprintCallable)
    void SetGeneratedInfo(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bInNamed, const int32 InCharaId, const bool bInPlayer, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
    
    UFUNCTION(BlueprintCallable)
    void SetFixedFlag(const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    bool SetBleedingFlag(const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    bool SetBleeding();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void RequestNamedChara(const int32 ID, const EWhistleRank InWhistleRank, const bool bInSecondWhistle);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void RequestHelloPlayer(const int32 RuckId, const EWhistleRank InWhistleRank, const bool bInSecondWhistle);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void RequestGenericChara(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bIsPlayer, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
    
protected:
    UFUNCTION(BlueprintCallable)
    void OnDetachedHoldingItem(const FMIAHoldingItemInfo& detachedItemInfo);
    
    UFUNCTION(BlueprintCallable)
    void OnCompletedModularCharacter();
    
    UFUNCTION(BlueprintCallable)
    void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void LoadCharacter(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bInNamed, const int32 InCharaId, const bool bInPlayer, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsSameRequest() const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void InitNamedChara(const int32 ID, const bool bIsLoad, const EWhistleRank InWhistleRank, const bool bInSecondWhistle);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void InitHelloPlayer(const int32 RuckId, const bool bIsLoad, const EWhistleRank InWhistleRank, const bool bInSecondWhistle);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void InitGenericChara(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bInPlayer, const bool bIsLoad, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
    
};

