#pragma once
#include "CoreMinimal.h"
#include "AbilitySystemComponent.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "Templates/SubclassOf.h"
#include "MIAAbilitySystemComponent.generated.h"

class UGameplayAbility;
class UMIAGameplayAbility;

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAAbilitySystemComponent : public UAbilitySystemComponent {
    GENERATED_BODY()
public:
    UMIAAbilitySystemComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    bool MIA_TryActivateAbilityByClass(TSubclassOf<UGameplayAbility> InAbilityToActivate, bool bAllowRemoteActivation);
    
    UFUNCTION(BlueprintCallable)
    UMIAGameplayAbility* GetCurrentAbility(const FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable)
    TArray<UMIAGameplayAbility*> GetCurrentAbilities(const FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable)
    UMIAGameplayAbility* FindCurrentAbility(TSubclassOf<UGameplayAbility> abilityClass);
    
    UFUNCTION(BlueprintCallable)
    void BP_CancelAbility(const FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable)
    void BP_CancelAbilities(const FGameplayTagContainer WithTags, const FGameplayTagContainer WithoutTags, UGameplayAbility* Ignore);
    
};

