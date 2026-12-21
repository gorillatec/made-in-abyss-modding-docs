#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIAGA_PlayerBase.h"
#include "MIAPlayerThrowingItemMotionInfo.h"
#include "MIARangedAttackInterface.h"
#include "MIASeekerSimilarInfo.h"
#include "MIAGA_Player_ThrowingItemBase.generated.h"

class AMIAHoldingItem_GrenadeWeaponBase;
class UAnimMontage;
class UGameplayTask;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ThrowingItemBase : public UMIAGA_PlayerBase, public IMIARangedAttackInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bViewingMode;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float GrenadeArc;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAPlayerThrowingItemMotionInfo> MotionInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerSimilarInfo> MotionSimilarInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAHoldingItem_GrenadeWeaponBase* RefWeapon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontageIdle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontageShot;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayingMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UAnimMontage*> PlayMontageQueue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameplayTask* CurrentTask;
    
public:
    UMIAGA_Player_ThrowingItemBase();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    

    // Fix for true pure virtual functions not being implemented
};

