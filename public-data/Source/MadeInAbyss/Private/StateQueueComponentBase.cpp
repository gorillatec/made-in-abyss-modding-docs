#include "StateQueueComponentBase.h"

UStateQueueComponentBase::UStateQueueComponentBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->CurrentState = NULL;
    this->SlotId = 0;
    this->RefManager = NULL;
}

void UStateQueueComponentBase::SwitchState() {
}

void UStateQueueComponentBase::StartQueue() {
}

void UStateQueueComponentBase::PushState(UStateBase* State) {
}

UStateBase* UStateQueueComponentBase::PopState() {
    return NULL;
}

bool UStateQueueComponentBase::IsIdle() {
    return false;
}

FString UStateQueueComponentBase::GetDebugString() const {
    return TEXT("");
}


