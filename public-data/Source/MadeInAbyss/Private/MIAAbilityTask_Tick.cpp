#include "MIAAbilityTask_Tick.h"
#include "Abilities/GameplayAbility.h"

UMIAAbilityTask_Tick::UMIAAbilityTask_Tick() {
}

UMIAAbilityTask_Tick* UMIAAbilityTask_Tick::TickWithTimeLimit(UGameplayAbility* OwningAbility, FName TaskInstanceName, float inExpiredTime) {
    auto* Task = Tick(OwningAbility, TaskInstanceName);
    if (Task) Task->ExpireAfter = inExpiredTime;
    return Task;
}

UMIAAbilityTask_Tick* UMIAAbilityTask_Tick::Tick(UGameplayAbility* OwningAbility, FName TaskInstanceName) {
    if (!OwningAbility) return nullptr;
    auto* Task = NewAbilityTask<UMIAAbilityTask_Tick>(OwningAbility, TaskInstanceName);
    Task->bTickingTask = true;
    return Task;
}

void UMIAAbilityTask_Tick::TickTask(float DeltaTime) {
    Super::TickTask(DeltaTime);
    if (!ShouldBroadcastAbilityTaskDelegates()) return;
    OnTick.Broadcast(DeltaTime);
    if (ExpireAfter >= 0.f && (ExpireAfter -= DeltaTime) <= 0.f) {
        OnExpired.Broadcast();
        EndTask();
    }
}
