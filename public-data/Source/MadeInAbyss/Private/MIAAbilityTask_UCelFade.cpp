#include "MIAAbilityTask_UCelFade.h"

UMIAAbilityTask_UCelFade::UMIAAbilityTask_UCelFade() {
    this->RefUCel = NULL;
}

void UMIAAbilityTask_UCelFade::SetAlpha(ACharacter* targetCharacter, float Alpha) {
}

UMIAAbilityTask_UCelFade* UMIAAbilityTask_UCelFade::Fade(UGameplayAbility* OwningAbility, FName TaskInstanceName, ACharacter* targetCharacter, float srcAlpha, float dstAlpha, bool _bMultiply, float FadeTime, TEnumAsByte<EEasingFunc::Type> easeType) {
    return NULL;
}


