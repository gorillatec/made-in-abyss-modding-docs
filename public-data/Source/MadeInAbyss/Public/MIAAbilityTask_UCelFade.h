#pragma once
#include "CoreMinimal.h"
#include "Kismet/KismetMathLibrary.h"
#include "Abilities/Tasks/AbilityTask.h"
#include "UCelFadeTickDelegateDelegate.h"
#include "UCelFadeVoidDelegateDelegate.h"
#include "MIAAbilityTask_UCelFade.generated.h"

class ACharacter;
class UGameplayAbility;
class UMIAAbilityTask_UCelFade;
class UUCelCharaComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAAbilityTask_UCelFade : public UAbilityTask {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FUCelFadeTickDelegate OnTick;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FUCelFadeVoidDelegate OnFinished;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UUCelCharaComponent* RefUCel;
    
public:
    UMIAAbilityTask_UCelFade();

    UFUNCTION(BlueprintCallable)
    static void SetAlpha(ACharacter* targetCharacter, float Alpha);
    
    UFUNCTION(BlueprintCallable)
    static UMIAAbilityTask_UCelFade* Fade(UGameplayAbility* OwningAbility, FName TaskInstanceName, ACharacter* targetCharacter, float srcAlpha, float dstAlpha, bool _bMultiply, float FadeTime, TEnumAsByte<EEasingFunc::Type> easeType);
    
};

