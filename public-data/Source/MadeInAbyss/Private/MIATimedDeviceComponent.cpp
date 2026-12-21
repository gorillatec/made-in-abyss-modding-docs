#include "MIATimedDeviceComponent.h"
#include "Particles/ParticleSystemComponent.h"
#include "Kismet/GameplayStatics.h"
#include "Components/SceneComponent.h"

UMIATimedDeviceComponent::UMIATimedDeviceComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->DurationTime = 30.00f;
    this->RemainTime = 30.00f;
    this->ActivatedParticleTemplate = NULL;
    this->SEActorClass = NULL;
    this->PlaySEId = 0;
    this->bTransferred = false;
    this->ActivatedParticleComp = NULL;
    this->SpawnedSEActor = NULL;
}

UParticleSystemComponent* UMIATimedDeviceComponent::Start(UMIATimedDeviceComponent* takeOverTimedDevice, USceneComponent* AttachToComponent, bool bSwitchOn, bool bTakeOverHideFlag) {
    if (ActivatedParticleComp) ActivatedParticleComp->DeactivateSystem();
    ActivatedParticleComp = nullptr;
    bTransferred = false;
    RemainTime = DurationTime;
    if (takeOverTimedDevice && takeOverTimedDevice != this) {
        RemainTime = takeOverTimedDevice->RemainTime;
        ActivatedParticleComp = takeOverTimedDevice->ActivatedParticleComp;
        takeOverTimedDevice->ActivatedParticleComp = nullptr;
        takeOverTimedDevice->bTransferred = true;
        if (ActivatedParticleComp && AttachToComponent) ActivatedParticleComp->AttachToComponent(AttachToComponent, FAttachmentTransformRules::SnapToTargetNotIncludingScale);
    } else if (ActivatedParticleTemplate && AttachToComponent) {
        ActivatedParticleComp = UGameplayStatics::SpawnEmitterAttached(ActivatedParticleTemplate, AttachToComponent);
    }
    if (ActivatedParticleComp && !bTakeOverHideFlag) ActivatedParticleComp->SetHiddenInGame(false);
    if (bSwitchOn) Activate(true);
    OnStartedDelegate.Broadcast(ActivatedParticleComp);
    return ActivatedParticleComp;
}

void UMIATimedDeviceComponent::Reset() {
    RemainTime = DurationTime;
    bTransferred = false;
    SetComponentTickEnabled(false);
    if (ActivatedParticleComp) {
        ActivatedParticleComp->DetachFromComponent(FDetachmentTransformRules::KeepRelativeTransform);
        ActivatedParticleComp->UnregisterComponent();
        ActivatedParticleComp = nullptr;
    }
}

bool UMIATimedDeviceComponent::IsExpired() const {
    return RemainTime <= 0.f;
}

bool UMIATimedDeviceComponent::IsActivated() const {
    return ActivatedParticleComp && RemainTime > 0.f;
}

void UMIATimedDeviceComponent::ForceExpired() {
    RemainTime = 0.f;
    if (ActivatedParticleComp) ActivatedParticleComp->DeactivateSystem();
    OnExpiredDelegate.Broadcast();
}

bool UMIATimedDeviceComponent::CanUse() const {
    return false;
}


