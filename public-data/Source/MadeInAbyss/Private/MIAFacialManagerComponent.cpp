#include "MIAFacialManagerComponent.h"
#include "MIAFacialPresetDataSet.h"
#include "MIAModularCharacterComponent.h"
#include "Components/SkeletalMeshComponent.h"
#include "GameFramework/Actor.h"
#include "Curves/CurveFloat.h"
#include "Engine/World.h"
#include "TimerManager.h"

UMIAFacialManagerComponent::UMIAFacialManagerComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
}

void UMIAFacialManagerComponent::StopPresetForCinema() {
    if (CinemaTag.IsValid()) StopPreset(CinemaTag);
    CinemaTag = FGameplayTag();
}

void UMIAFacialManagerComponent::StopPreset(const FGameplayTag presetTag) {
    FTimerHandle Handle;
    if (!PreviewPresets.RemoveAndCopyValue(presetTag,Handle)) return;
    if (GetWorld()) GetWorld()->GetTimerManager().ClearTimer(Handle);
    auto* Face = FaceMesh();
    const auto* Preset = OverridePresets.Find(presetTag);
    if (!Preset && FacialPresetDataSet) Preset = FacialPresetDataSet->Presets.Find(presetTag);
    if (!Face || !Preset) return;
    for (const auto& W : Preset->InitWeights) Face->SetMorphTarget(W.TargetName,0.f);
    for (const auto& Entry : Preset->PlayDatas) for (FName Morph : Entry.MorphTargetNames) Face->SetMorphTarget(Morph,0.f);
}

void UMIAFacialManagerComponent::PlayPresetForCinema() {
    CinemaTag = FGameplayTag::RequestGameplayTag(FName(*PresetTagStringForCinema),false);
    if (CinemaTag.IsValid()) BP_PlayPreset(CinemaTag);
}

void UMIAFacialManagerComponent::DebugPrint() {
}

void UMIAFacialManagerComponent::BP_PlayPreset(const FGameplayTag presetTag) {
    const auto* Preset = OverridePresets.Find(presetTag);
    if (!Preset && FacialPresetDataSet) Preset = FacialPresetDataSet->Presets.Find(presetTag);
    auto* Face = FaceMesh();
    if (!Preset || !Face || !GetWorld()) return;
    StopPreset(presetTag);
    for (const auto& Target : Preset->InitWeights) Face->SetMorphTarget(Target.TargetName,Target.Weight);
    const float Begin = GetWorld()->GetTimeSeconds();
    auto Callback = FTimerDelegate::CreateWeakLambda(this,[this, presetTag, Begin]() {
        auto* Current = FaceMesh();
        const auto* Active = OverridePresets.Find(presetTag);
        if (!Active && FacialPresetDataSet) Active = FacialPresetDataSet->Presets.Find(presetTag);
        if (!Current || !Active) { StopPreset(presetTag); return; }
        bool Playing = false;
        for (const auto& Entry : Active->PlayDatas) {
            if (!Entry.Curve) continue;
            float Low, High;
            Entry.Curve->GetTimeRange(Low,High);
            float Duration = Entry.bEnableTimelineLength ? Entry.TimelineLength : High;
            float T = GetWorld()->GetTimeSeconds() - Begin;
            if (Entry.bLoop && Duration > 0.f) T = FMath::Fmod(T,Duration);
            Playing |= T < Duration;
            for (FName Morph : Entry.MorphTargetNames) Current->SetMorphTarget(Morph,Entry.Curve->GetFloatValue(FMath::Min(T,Duration)));
        }
        if (!Playing) if (auto* Handle = PreviewPresets.Find(presetTag)) GetWorld()->GetTimerManager().ClearTimer(*Handle);
    });
    GetWorld()->GetTimerManager().SetTimer(PreviewPresets.FindOrAdd(presetTag), Callback, 1.f/60.f, true);
}

USkeletalMeshComponent* UMIAFacialManagerComponent::FaceMesh() const {
    if (!GetOwner()) return nullptr;
    auto* Parts = GetOwner()->FindComponentByClass<UMIAModularCharacterComponent>();
    if (Parts) if (auto* Face = Parts->GetMeshComponent(EMIAPartsMeshType::Face)) return Face;
    return GetOwner()->FindComponentByClass<USkeletalMeshComponent>();
}
