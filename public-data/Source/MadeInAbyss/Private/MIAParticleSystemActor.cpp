#include "MIAParticleSystemActor.h"
#include "Components/SceneComponent.h"
#include "Kismet/GameplayStatics.h"
#include "Particles/ParticleSystemComponent.h"
#include "TimerManager.h"
#include "Engine/World.h"

AMIAParticleSystemActor::AMIAParticleSystemActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("SceneComp"));
    this->Tags.AddDefaulted(1);
    this->SceneComp = (USceneComponent*)RootComponent;
    this->ParticleTemplate = NULL;
}

UParticleSystemComponent* AMIAParticleSystemActor::SpawnParticleAttached(UParticleSystem* inParticleTemplate, USceneComponent* AttachToComponent, FName AttachPointName, TEnumAsByte<EAttachLocation::Type> LocationType, FVector Location, FRotator Rotation, FVector Scale) {
    if (!inParticleTemplate || !AttachToComponent) return nullptr;
    auto* Effect = UGameplayStatics::SpawnEmitterAttached(inParticleTemplate, AttachToComponent, AttachPointName, Location, Rotation, Scale, LocationType, false);
    if (Effect) SpawnedParticles.Add(Effect);
    return Effect;
}

void AMIAParticleSystemActor::SetParticleAlpha(FName ParamName, float Alpha) {
    for (auto* Particle : SpawnedParticles) {
        if (IsValid(Particle) && !Particle->IsBeingDestroyed()) Particle->SetFloatParameter(ParamName, Alpha);
    }
}

bool AMIAParticleSystemActor::IsFaded() const {
    return SpawnedParticles.Num() == 0 || !GetWorld() || !GetWorldTimerManager().IsTimerActive(ParticleFade);
}

void AMIAParticleSystemActor::FadeOut(FName ParamName, float FadeTime, bool inbFadeOutAutoDestroy) {
    if (!GetWorld()) return;
    GetWorldTimerManager().ClearTimer(ParticleFade);
    const float Begin = GetWorld()->GetTimeSeconds();
    auto UpdateFade = [this, Begin, ParamName, FadeTime, inbFadeOutAutoDestroy]() {
        const float Alpha = FadeTime > 0.f ? FMath::Max(0.f, 1.f - (GetWorld()->GetTimeSeconds() - Begin) / FadeTime) : 0.f;
        for (auto* Particle : SpawnedParticles) if (IsValid(Particle)) Particle->SetFloatParameter(ParamName, Alpha);
        if (Alpha <= 0.f) {
            GetWorldTimerManager().ClearTimer(ParticleFade);
            if (inbFadeOutAutoDestroy) Destroy();
        }
    };
    if (FadeTime <= 0.f) UpdateFade();
    else GetWorldTimerManager().SetTimer(ParticleFade, FTimerDelegate::CreateWeakLambda(this, UpdateFade), 1.f / 60.f, true);
}

void AMIAParticleSystemActor::FadeIn(FName ParamName, float FadeTime) {
    if (!GetWorld()) return;
    auto& Timers = GetWorldTimerManager();
    Timers.ClearTimer(ParticleFade);
    if (FadeTime <= SMALL_NUMBER) {
        SetParticleAlpha(ParamName, 1.f);
        return;
    }
    const float Begin = GetWorld()->GetTimeSeconds();
    SetParticleAlpha(ParamName, 0.f);
    const auto Update = [this, Begin, ParamName, FadeTime]() {
        const float Alpha = FMath::Min(1.f, (GetWorld()->GetTimeSeconds() - Begin) / FadeTime);
        SetParticleAlpha(ParamName, Alpha);
        if (Alpha >= 1.f) GetWorldTimerManager().ClearTimer(ParticleFade);
    };
    Timers.SetTimer(ParticleFade, FTimerDelegate::CreateWeakLambda(this, Update), 1.f / 60.f, true);
}


