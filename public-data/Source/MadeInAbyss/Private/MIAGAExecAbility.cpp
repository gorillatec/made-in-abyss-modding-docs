#include "MIAGAExecAbility.h"
#include "Templates/SubclassOf.h"
#include "MIAGA_CharacterBase.h"
#include "Abilities/GameplayAbility.h"

UMIAGAExecAbility::UMIAGAExecAbility() {
    this->abilityClass = NULL;
}

void UMIAGAExecAbility::OnReceivedTagsNotify(const FGameplayTagContainer& inTags) {
    if (NotifyTagForExecution.IsValid() && inTags.HasTag(NotifyTagForExecution)) OnReceivedTagsNotifyDelegate.Broadcast();
}

void UMIAGAExecAbility::OnInterrupted() {
    Interrupted.Broadcast();
    SetReadyToDestroy();
}

void UMIAGAExecAbility::OnEnded(UGameplayAbility* Ability) {
    Completed.Broadcast();
    SetReadyToDestroy();
}

UMIAGAExecAbility* UMIAGAExecAbility::ExecAbilityWithArgument(UObject* WorldContextObject, AActor* executor, TSubclassOf<UGameplayAbility> execAbilityClass, FMIAExecAbilityArgument args) {
    UMIAGAExecAbility* Action = NewObject<UMIAGAExecAbility>();
    Action->abilityClass = execAbilityClass.Get();
    Action->RefExecutor = executor;
    Action->NotifyTagForExecution = args.NotifyTag;
    Action->ExecutionArguments = args;
    if (WorldContextObject) {
        Action->RegisterWithGameInstance(WorldContextObject);
    }
    return Action;
}

UMIAGAExecAbility* UMIAGAExecAbility::ExecAbility(UObject* WorldContextObject, AActor* executor, TSubclassOf<UGameplayAbility> execAbilityClass, FGameplayTag NotifyTag) {
    UMIAGAExecAbility* Action = NewObject<UMIAGAExecAbility>();
    Action->abilityClass = execAbilityClass.Get();
    Action->RefExecutor = executor;
    Action->NotifyTagForExecution = NotifyTag;
    if (WorldContextObject) Action->RegisterWithGameInstance(WorldContextObject);
    return Action;
}


