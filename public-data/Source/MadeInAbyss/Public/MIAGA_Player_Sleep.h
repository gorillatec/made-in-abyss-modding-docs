#pragma once
#include "CoreMinimal.h"
#include "MIAApplyCurveInterface.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_SleepMontageInfo.h"
#include "MIAExecAbilityArgument.h"
#include "MIAGA_Player_Sleep.generated.h"

class UAnimMontage;
class UGameplayTask;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_Sleep : public UMIAGA_PlayerBase, public IMIAApplyCurveInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAGA_Player_SleepMontageInfo NormalMontages;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RiskOfAttackScale;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SleepingWaitTimeBase;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SleepingWaitTimePerHour;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayingMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UAnimMontage*> PlayMontageQueue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameplayTask* CurrentTask;
    
public:
    UMIAGA_Player_Sleep();

    UFUNCTION(BlueprintCallable)
    void SleepingUI_OnFinishedInOut(bool bOut);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageFailed();
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
    UFUNCTION(BlueprintCallable)
    void OnExpiredResetWeatherWait();
    
    UFUNCTION(BlueprintCallable)
    void OnExpiredFadeOutWait();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_SleepingUI_AnimOut();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_SleepingUI_AnimIn();
    

    // Fix for true pure virtual functions not being implemented

private:
    bool bSleepMontageComplete = false;
    bool bSleepMontageFailed = false;
    bool bSleepReturnPhase = false;
    bool bSleepDeathPending = false;
    int32 SleepAttackerId = INDEX_NONE;
    FVector SleepFloorNormal = FVector::UpVector;

public:
    float SleepHours = 0.f;
    float SleepSlopeWeight = 0.f;
    float SleepFootIKWeight = 1.f;

private:
    void PlayNextSleepMontage();

public:
    float SleepChance = 0.f;
    void SetSleepPreviewArgument(const FMIAExecAbilityArgument& Args);
};

