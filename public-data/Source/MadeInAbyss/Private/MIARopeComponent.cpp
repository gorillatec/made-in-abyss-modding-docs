#include "MIARopeComponent.h"

UMIARopeComponent::UMIARopeComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->ropeLength = 100.00f;
    this->RopeWidth = 3.00f;
    this->NumSegments = 1;
    this->NumSubsteps = 1;
    this->TileMaterial = 1.00f;
    this->SolverIterations = 1;
    this->AnchorCapsule = NULL;
}

void UMIARopeComponent::SetTetherPosition(float belayTetherLength, float leftHandTetherLength) {
}

void UMIARopeComponent::SetAttachComponent(USceneComponent* comp, FName belaySocketName, FName leftHandSocketName) {
}

void UMIARopeComponent::SetAttachAnchorCharacter(ACharacter* chara) {
}

void UMIARopeComponent::SetAttachAnchorActor(AActor* Actor) {
}

void UMIARopeComponent::SetAttachActor(AActor* Actor, FName ComponentProperty, FName belaySocketName, FName leftHandSocketName) {
}

void UMIARopeComponent::SetAnchorPosition(float toAnchorLength) {
}

FVector UMIARopeComponent::GetTetherLocation(const EMIARopeAttachType Type) const {
    return FVector{};
}

int32 UMIARopeComponent::GetTetherIndex(const EMIARopeAttachType Type) const {
    return 0;
}

FVector UMIARopeComponent::GetStartLocation() const {
    return FVector{};
}

USceneComponent* UMIARopeComponent::GetAttachedComponent() const {
    return NULL;
}

AActor* UMIARopeComponent::GetAttachedAnchorActor() const {
    return NULL;
}

AActor* UMIARopeComponent::GetAttachedActor() const {
    return NULL;
}

FVector UMIARopeComponent::GetAttachComponentLocation(const EMIARopeAttachType Type) const {
    return FVector{};
}

FVector UMIARopeComponent::GetAnchorLocation() const {
    return FVector{};
}


