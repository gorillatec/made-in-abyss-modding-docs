#include "MIAAbilityTask_PlayMontage.h"

UMIAAbilityTask_PlayMontage::UMIAAbilityTask_PlayMontage() {
    this->MontageToPlay = NULL;
    this->Rate = 1.00f;
    this->AnimRootMotionTranslationScale = 0.00f;
    this->bStopWhenAbilityEnds = true;
}

UMIAAbilityTask_PlayMontage* UMIAAbilityTask_PlayMontage::PlayMontageAndWaitForEvent(UGameplayAbility* OwningAbility, FName TaskInstanceName, UAnimMontage* inMontageToPlay, FGameplayTagContainer inEventTags, float inRate, FName inStartSection, bool inbStopWhenAbilityEnds, float inAnimRootMotionTranslationScale) {
    return NULL;
}


