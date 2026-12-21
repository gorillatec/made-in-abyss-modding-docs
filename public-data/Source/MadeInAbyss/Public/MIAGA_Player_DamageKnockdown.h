#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_DamageKnockdown.generated.h"

class UAnimMontage;
class UGameplayTask;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_DamageKnockdown : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MidiumKnockdownDurationTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LargeKnockdownDurationTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ExLargeKnockdownDurationTime;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayingMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameplayTask* CurrentTask;
    
public:
    UMIAGA_Player_DamageKnockdown();

protected:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
    UFUNCTION(BlueprintCallable)
    void OnExpiredDelay();
    
};

