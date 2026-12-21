#include "StateQueueManagerComponentBase.h"

UStateQueueManagerComponentBase::UStateQueueManagerComponentBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
}

bool UStateQueueManagerComponentBase::SendEvent(FGameplayTag EventTag) {
    return false;
}

void UStateQueueManagerComponentBase::RunSlots(TArray<int32> Slots) {
}

void UStateQueueManagerComponentBase::RunAll() {
}

void UStateQueueManagerComponentBase::Run(int32 Slot) {
}

int32 UStateQueueManagerComponentBase::RegisterStateQueue(UStateQueueComponentBase* StateQueue) {
    return 0;
}

void UStateQueueManagerComponentBase::PushState(UStateBase* State, int32 Slot) {
}

bool UStateQueueManagerComponentBase::IsIdleSlots(TArray<int32> Slots) const {
    return false;
}

bool UStateQueueManagerComponentBase::IsIdleAll() const {
    return false;
}

bool UStateQueueManagerComponentBase::IsIdle(int32 Slot) const {
    return false;
}

UStateQueueComponentBase* UStateQueueManagerComponentBase::GetStateQueue(int32 Slot) const {
    return NULL;
}

EStateQueueResult UStateQueueManagerComponentBase::GetResultSlots(TArray<int32> Slots) const {
    return EStateQueueResult::Unknown;
}

EStateQueueResult UStateQueueManagerComponentBase::GetResultAll() const {
    return EStateQueueResult::Unknown;
}

EStateQueueResult UStateQueueManagerComponentBase::GetResult(int32 Slot) const {
    return EStateQueueResult::Unknown;
}

FString UStateQueueManagerComponentBase::GetDebugString() const {
    return TEXT("");
}


