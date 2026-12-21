#include "MIAGameplayAbility.h"

UMIAGameplayAbility::UMIAGameplayAbility() {
    this->bInheritExcludeBlock = false;
}

FMIAGameplayEffectContainerSpec UMIAGameplayAbility::MakeEffectContainerSpecFromContainer(const FMIAGameplayEffectContainer& Container, const FGameplayEventData& EventData, int32 OverrideGameplayLevel) {
    return FMIAGameplayEffectContainerSpec{};
}

FMIAGameplayEffectContainerSpec UMIAGameplayAbility::MakeEffectContainerSpec(FGameplayTag ContainerTag, const FGameplayEventData& EventData, int32 OverrideGameplayLevel) {
    return FMIAGameplayEffectContainerSpec{};
}

FGameplayTagContainer UMIAGameplayAbility::GetActivationOwnedTags() const {
    return FGameplayTagContainer{};
}

FGameplayTag UMIAGameplayAbility::GetActivationOwnedTag() const {
    return FGameplayTag{};
}

TArray<FActiveGameplayEffectHandle> UMIAGameplayAbility::ApplyEffectContainerSpec(const FMIAGameplayEffectContainerSpec& ContainerSpec) {
    return TArray<FActiveGameplayEffectHandle>();
}

TArray<FActiveGameplayEffectHandle> UMIAGameplayAbility::ApplyEffectContainer(FGameplayTag ContainerTag, const FGameplayEventData& EventData, int32 OverrideGameplayLevel) {
    return TArray<FActiveGameplayEffectHandle>();
}


