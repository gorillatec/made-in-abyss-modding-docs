#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "EMIAKaginematsuArrowType.h"
#include "MIAGA_PlayerBase.h"
#include "MIAHoldingItemInfo.h"
#include "MIARopeClimbVoidDelegateDelegate.h"
#include "MIAGA_Player_RopeClimbBase.generated.h"

class AActor;
class AMIAGimmickBase;
class UArrowComponent;
class UMIAClimbWallComponent;
class UObject;
class USkeletalMeshComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_RopeClimbBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAGimmickBase* RefHookedGimmick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UArrowComponent* RefRopeTopArrow;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UArrowComponent* RefRopeBottomArrow;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UArrowComponent* RefApproachTopArrow;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UArrowComponent* RefHookPointArrow;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAClimbWallComponent* RefClimbWallComponent;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIARopeClimbVoidDelegate OnStartMantleUpDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIARopeClimbVoidDelegate OnReachedBottomDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIARopeClimbVoidDelegate OnLeftBottomDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float InAirRotSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ForceScaleA;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ForceScaleB;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ForceScaleC;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bRegRopeMode;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* HarnessMesh;
    
    UMIAGA_Player_RopeClimbBase();

    UFUNCTION(BlueprintCallable)
    void PrepareJump();
    
protected:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
public:
    UFUNCTION(BlueprintCallable)
    void OnStateStarted(FGameplayTagContainer Tags, FGameplayTagContainer addedTags);
    
    UFUNCTION(BlueprintCallable)
    void OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags);
    
    UFUNCTION(BlueprintCallable)
    void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    bool BP_CheckLineTrace(const UObject* WorldContext, AActor* playerActor, AMIAGimmickBase* hookedGimmick, const EMIAKaginematsuArrowType arrowType);
    
};

