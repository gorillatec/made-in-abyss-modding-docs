#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIAGA_PlayerBase.h"
#include "MIAUseItemEffectInfo.h"
#include "MIAGA_Player_UseItemBase.generated.h"

class UAnimMontage;
class UMIAGAPostEffectComponent;
class UMIAUseItemInfoSet;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_UseItemBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAUseItemInfoSet* InfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAUseItemEffectInfo EffectInfoLife;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAUseItemEffectInfo EffectInfoStamina;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAUseItemEffectInfo EffectInfoSatiety;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAUseItemEffectInfo EffectInfoDetrimentalEffect;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float PostEffectDelayTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    TArray<UMIAGAPostEffectComponent*> PostEffectComps;
    
public:
    UMIAGA_Player_UseItemBase();

    UFUNCTION(BlueprintCallable)
    void OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags);
    
protected:
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageFailed();
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
};

