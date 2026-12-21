#include "MIAAbilityTask_MoveTo.h"
#include "Abilities/GameplayAbility.h"
#include "GameFramework/Actor.h"
#include "MIAAdjustMoveToComponent.h"

UMIAAbilityTask_MoveTo::UMIAAbilityTask_MoveTo() {
}

void UMIAAbilityTask_MoveTo::OnMoveToInterrupted() {
    if (ShouldBroadcastAbilityTaskDelegates()) OnInterrupted.Broadcast();
    auto* Actor = Ability ? Ability->GetAvatarActorFromActorInfo() : nullptr;
    if (Actor && Actor->FindComponentByClass<UMIAAdjustMoveToComponent>()) {
        PendingLocationCorrection = Destination - Actor->GetActorLocation();
        PendingRotationCorrection = Facing.Quaternion() * Actor->GetActorQuat().Inverse();
    }
    EndTask();
}

UMIAAbilityTask_MoveTo* UMIAAbilityTask_MoveTo::MoveTo_RotationOnly(UGameplayAbility* OwningAbility, FName TaskInstanceName, FRotator TargetRotation, float RotateInterpSpeed, float RotateAcceptanceDegree) {
    if (!OwningAbility) return nullptr;
    auto* Actor = OwningAbility->GetAvatarActorFromActorInfo();
    const FVector Start = Actor ? Actor->GetActorLocation() : FVector::ZeroVector;
    auto* Task = MoveTo(OwningAbility, TaskInstanceName, Start, TargetRotation, 0.f, 0.f,
                        RotateInterpSpeed, RotateAcceptanceDegree, 0.f);
    if (Task) Task->bAtDestination = true;
    return Task;
}

UMIAAbilityTask_MoveTo* UMIAAbilityTask_MoveTo::MoveTo(UGameplayAbility* OwningAbility, FName TaskInstanceName, FVector TargetLocation, FRotator TargetRotation, float MaxMoveSpeed, float MoveAcceptanceRadius, float RotateInterpSpeed, float RotateAcceptanceDegree, float TargetOffsetZ) {
    if (!OwningAbility) return nullptr;
    auto* Task = NewAbilityTask<UMIAAbilityTask_MoveTo>(OwningAbility, TaskInstanceName);
    Task->bTickingTask = true;
    Task->Destination = TargetLocation + FVector(0,0,TargetOffsetZ);
    Task->Facing = TargetRotation;
    Task->Speed = MaxMoveSpeed;
    Task->Radius = MoveAcceptanceRadius;
    Task->TurnRate = RotateInterpSpeed;
    Task->Angle = RotateAcceptanceDegree;
    return Task;
}

void UMIAAbilityTask_MoveTo::TickTask(float DeltaTime) {
    Super::TickTask(DeltaTime);
    auto* Actor = Ability ? Ability->GetAvatarActorFromActorInfo() : nullptr;
    if (!Actor) { OnFailed.Broadcast(); EndTask(); return; }
    const FVector Next = FMath::VInterpConstantTo(Actor->GetActorLocation(), Destination, DeltaTime, Speed);
    const auto Rot = FMath::RInterpTo(Actor->GetActorRotation(), Facing, DeltaTime, TurnRate);
    FHitResult Hit;
    Actor->SetActorLocationAndRotation(Next, Rot, true, &Hit);
    const bool bReached = Actor->GetActorLocation().Equals(Destination, FMath::Max(Radius, KINDA_SMALL_NUMBER));
    if (Hit.bBlockingHit && !bReached) { OnFailed.Broadcast(); EndTask(); return; }
    if (bReached && !bAtDestination) { bAtDestination = true; OnAlmostArrived.Broadcast(); }
    if (bReached && Rot.Equals(Facing, FMath::Max(Angle, KINDA_SMALL_NUMBER))) {
        OnFinished.Broadcast();
        EndTask();
    }
}
