#include "MIAAbilityTask_AIMoveTo.h"

UMIAAbilityTask_AIMoveTo::UMIAAbilityTask_AIMoveTo() {
}

void UMIAAbilityTask_AIMoveTo::OnNoPath() {
}

void UMIAAbilityTask_AIMoveTo::OnMoveCompleted(FAIRequestID RequestID, TEnumAsByte<EPathFollowingResult::Type> MovementResult) {
}

void UMIAAbilityTask_AIMoveTo::OnAtGoal() {
}

UMIAAbilityTask_AIMoveTo* UMIAAbilityTask_AIMoveTo::AIMoveTo(UGameplayAbility* OwningAbility, FName TaskInstanceName, FVector TargetLocation, AActor* TargetActor, float AcceptanceRadius, bool bStopOnOverlap, bool bToReachableLocation, FVector QueryExtent) {
    return NULL;
}


