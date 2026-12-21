#pragma once
#include "CoreMinimal.h"
#include "GameplayEffectTypes.h"
#include "Abilities/GameplayAbility.h"
#include "Abilities/GameplayAbilityTypes.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "MIAEventInterface.h"
#include "MIAGameplayEffectContainer.h"
#include "MIAGameplayEffectContainerSpec.h"
#include "MIAGameplayAbility.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGameplayAbility : public UGameplayAbility, public IMIAEventInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAGameplayEffectContainer> EffectContainerMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInheritExcludeBlock;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer ExcludeBlockAbilitiesWithTag;
    
    UMIAGameplayAbility();

    UFUNCTION(BlueprintCallable)
    FMIAGameplayEffectContainerSpec MakeEffectContainerSpecFromContainer(const FMIAGameplayEffectContainer& Container, const FGameplayEventData& EventData, int32 OverrideGameplayLevel);
    
    UFUNCTION(BlueprintCallable)
    FMIAGameplayEffectContainerSpec MakeEffectContainerSpec(FGameplayTag ContainerTag, const FGameplayEventData& EventData, int32 OverrideGameplayLevel);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayTagContainer GetActivationOwnedTags() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayTag GetActivationOwnedTag() const;
    
    UFUNCTION(BlueprintCallable)
    TArray<FActiveGameplayEffectHandle> ApplyEffectContainerSpec(const FMIAGameplayEffectContainerSpec& ContainerSpec);
    
    UFUNCTION(BlueprintCallable)
    TArray<FActiveGameplayEffectHandle> ApplyEffectContainer(FGameplayTag ContainerTag, const FGameplayEventData& EventData, int32 OverrideGameplayLevel);
    

    // Fix for true pure virtual functions not being implemented
};

