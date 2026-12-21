#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIAGA_Player_AimBase.h"
#include "MIAGA_Player_GunAimBase.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_GunAimBase : public UMIAGA_Player_AimBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* FireMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag AimStartTag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag AimEndTag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag ReloadTag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
    UMIAGA_Player_GunAimBase();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetAimSpeed() const;

private:
    bool bGunMontageComplete = false;
    FVector PreviewLaunchVelocity = FVector::ZeroVector;
    FRotator PreviewAimRotation = FRotator::ZeroRotator;
};

