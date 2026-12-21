#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
#include "MIAGA_Player_AttackBase.h"
#include "MIAPlayerForwardChargeInfo.h"
#include "MIASeekerAttackParam.h"
#include "MIAGA_Player_Combo.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_Combo : public UMIAGA_Player_AttackBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerAttackParam AttackParam;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerForwardChargeInfo ChargeInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator TargetRotation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEndForwardCharge;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName StartSectionName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAcceptingCombo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ForwardChargeGoalTolerance;
    
    UMIAGA_Player_Combo();

protected:
    UFUNCTION(BlueprintCallable)
    void OnWeaponBroken();
    
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageInterrupted();
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageFailed();
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageBlendOut();
    
};

