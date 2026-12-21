#include "MIAAbilitySystemComponent.h"
#include "Templates/SubclassOf.h"
#include "MIAGameplayAbility.h"
#include "Abilities/GameplayAbility.h"

UMIAAbilitySystemComponent::UMIAAbilitySystemComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
}

bool UMIAAbilitySystemComponent::MIA_TryActivateAbilityByClass(TSubclassOf<UGameplayAbility> InAbilityToActivate, bool bAllowRemoteActivation) {
    const bool bSuccess = TryActivateAbilityByClass(InAbilityToActivate, bAllowRemoteActivation);
    if (!bSuccess && InAbilityToActivate) InAbilityToActivate->GetDefaultObject();
    return bSuccess;
}

UMIAGameplayAbility* UMIAAbilitySystemComponent::GetCurrentAbility(const FGameplayTag Tag) {
    const auto Instances = GetCurrentAbilities(Tag);
    return Instances.Num() ? Instances[0] : nullptr;
}

TArray<UMIAGameplayAbility*> UMIAAbilitySystemComponent::GetCurrentAbilities(const FGameplayTag Tag) {
    TArray<FGameplayAbilitySpec*> Matches;
    GetActivatableGameplayAbilitySpecsByAllMatchingTags(FGameplayTagContainer(Tag), Matches, false);
    TArray<UMIAGameplayAbility*> Instances;
    for (const auto* Spec : Matches) {
        for (auto* Instance : Spec->GetAbilityInstances()) {
            Instances.Add(Cast<UMIAGameplayAbility>(Instance));
        }
    }
    return Instances;
}

UMIAGameplayAbility* UMIAAbilitySystemComponent::FindCurrentAbility(TSubclassOf<UGameplayAbility> abilityClass) {
    if (!abilityClass) return nullptr;
    const auto* Spec = FindAbilitySpecFromClass(abilityClass);
    if (!Spec) return nullptr;
    const auto Instances = Spec->GetAbilityInstances();
    return Instances.Num() ? Cast<UMIAGameplayAbility>(Instances[0]) : nullptr;
}

void UMIAAbilitySystemComponent::BP_CancelAbility(const FGameplayTag Tag) {
    FGameplayTagContainer Matching(Tag);
    CancelAbilities(&Matching, nullptr, nullptr);
}

void UMIAAbilitySystemComponent::BP_CancelAbilities(const FGameplayTagContainer WithTags, const FGameplayTagContainer WithoutTags, UGameplayAbility* Ignore) {
    CancelAbilities(&WithTags, &WithoutTags, Ignore);
}


