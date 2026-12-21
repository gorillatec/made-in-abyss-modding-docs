#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIAGA_Player_DetrimentalEffectBase.h"
#include "MIAGA_Player_DetrimentalEffect_Paralyze.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_DetrimentalEffect_Paralyze : public UMIAGA_Player_DetrimentalEffectBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, UAnimMontage*> Montages;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
public:
    UMIAGA_Player_DetrimentalEffect_Paralyze();

private:
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
};

