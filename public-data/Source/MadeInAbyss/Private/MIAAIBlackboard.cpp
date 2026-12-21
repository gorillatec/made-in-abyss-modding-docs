#include "MIAAIBlackboard.h"
#include "BehaviorTree/BlackboardComponent.h"
#include "BehaviorTree/Blackboard/BlackboardKeyType_Object.h"
#include "GameFramework/Actor.h"

AMIAAIBlackboard::AMIAAIBlackboard(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->BlackboardComponent = NULL;
    this->BehaviorTreeComponent = NULL;
}

void AMIAAIBlackboard::SetBlackboardValueAsVector(const FName& KeyName, FVector Value) {
    if (BlackboardComponent) BlackboardComponent->SetValueAsVector(KeyName, Value);
}

void AMIAAIBlackboard::SetBlackboardValueAsInt(const FName& KeyName, int32 Value) {
    if (BlackboardComponent) BlackboardComponent->SetValueAsInt(KeyName, Value);
}

void AMIAAIBlackboard::SetBlackboardValueAsFloat(const FName& KeyName, float Value) {
    if (BlackboardComponent) BlackboardComponent->SetValueAsFloat(KeyName, Value);
}

void AMIAAIBlackboard::SetBlackboardValueAsBool(const FName& KeyName, bool Value) {
    if (BlackboardComponent) BlackboardComponent->SetValueAsBool(KeyName, Value);
}

void AMIAAIBlackboard::SetBlackboardValueAsActor(const FName& KeyName, AActor* Value) {
    if (BlackboardComponent) BlackboardComponent->SetValueAsObject(KeyName, Value);
}

FVector AMIAAIBlackboard::GetBlackboardValueAsVectorEx(const FBlackboardKeySelector& InTargetKey) const {
    const auto* Board = BlackboardComponent ? BlackboardComponent : GetBlackboardComponent();
    if (!Board) return FVector::ZeroVector;
    if (auto* Actor = Cast<AActor>(Board->GetValueAsObject(InTargetKey.SelectedKeyName))) return Actor->GetActorLocation();
    return Board->GetValueAsVector(InTargetKey.SelectedKeyName);
}

FVector AMIAAIBlackboard::GetBlackboardValueAsVector(const FName& KeyName) {
    return FVector{};
}

int32 AMIAAIBlackboard::GetBlackboardValueAsInt(const FName& KeyName) const {
    return BlackboardComponent ? BlackboardComponent->GetValueAsInt(KeyName) : 0;
}

float AMIAAIBlackboard::GetBlackboardValueAsFloat(const FName& KeyName) const {
    return 0.0f;
}

bool AMIAAIBlackboard::GetBlackboardValueAsBool(const FName& KeyName) const {
    return false;
}

AActor* AMIAAIBlackboard::GetBlackboardValueAsActor(const FName& KeyName) const {
    const auto* Board = BlackboardComponent ? BlackboardComponent : GetBlackboardComponent();
    return Board ? Cast<AActor>(Board->GetValueAsObject(KeyName)) : nullptr;
}


