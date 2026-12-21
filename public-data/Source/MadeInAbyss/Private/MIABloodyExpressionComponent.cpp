#include "MIABloodyExpressionComponent.h"
#include "Engine/World.h"
#include "TimerManager.h"
#include "Kismet/GameplayStatics.h"
#include "Materials/MaterialInstance.h"
#include "Materials/MaterialInstanceDynamic.h"
#include "GameFramework/Actor.h"
#include "MIAModularCharacterComponent.h"
#include "Components/SkeletalMeshComponent.h"

UMIABloodyExpressionComponent::UMIABloodyExpressionComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->BloodDecalSpawnDelayRandomMin = 0.20f;
    this->BloodDecalSpawnDelayRandomMax = 0.40f;
}

void UMIABloodyExpressionComponent::StopBloodDecalSpawn() {
    if (auto* W = GetWorld()) W->GetTimerManager().ClearTimer(DecalHandle);
    bForceBlood = false;
}

void UMIABloodyExpressionComponent::StartBloodDecalSpawn(bool bForceSpawn) {
    bForceBlood = bForceSpawn;
    SpawnBlood();
}

void UMIABloodyExpressionComponent::OnModCharaCompleted() {
    MaterialFaders.SetNum(4);
    for (auto& Fader : MaterialFaders) Fader.Materials.Reset();
    auto* OwnerActor = GetOwner();
    auto* Modular = OwnerActor ? OwnerActor->FindComponentByClass<UMIAModularCharacterComponent>() : nullptr;
    auto* Face = Modular ? Modular->GetMeshComponent(EMIAPartsMeshType::Face) : nullptr;
    TArray<USkeletalMeshComponent*> Meshes;
    if (OwnerActor) OwnerActor->GetComponents(Meshes);
    if (Face) Meshes.AddUnique(Face);
    for (auto* Mesh : Meshes) {
        if (!Mesh) continue;
        for (FName Slot : Mesh->GetMaterialSlotNames()) {
            const FString Label = Slot.ToString();
            int32 Region = INDEX_NONE;
            if ((Mesh == Face || !Modular) && (Slot == TEXT("Face") || Slot == TEXT("EyeW") ||
                Slot == TEXT("Eye_L") || Slot == TEXT("Eye_R") || Slot == TEXT("Ear"))) Region = 0;
            else if (Label.Contains(TEXT("_BloodArm")) || (!Modular && (Slot == TEXT("Skin") || Slot == TEXT("Inner_Arm")))) Region = 1;
            else if (Label.Contains(TEXT("_BloodLeg")) || (!Modular && Slot == TEXT("Inner_Leg"))) Region = 2;
            else if (Label.Contains(TEXT("_BloodBody")) || (!Modular && Slot == TEXT("Inner_Body"))) Region = 3;
            if (Region == INDEX_NONE) continue;
            const int32 MaterialIndex = Mesh->GetMaterialIndex(Slot);
            if (MaterialIndex < 0) continue;
            if (auto* MID = Mesh->CreateDynamicMaterialInstance(MaterialIndex)) {
                MaterialFaders[Region].Materials.AddUnique(MID);
            }
        }
    }
    for (int32 Region = 0; Region < 4; ++Region) SetBlood(Region, Wounds[Region] != 0, 0.f);
}

bool UMIABloodyExpressionComponent::IsBleedingFromFace() const {
    return Wounds[0] > 0;
}

void UMIABloodyExpressionComponent::BleedOnOff(bool bOnOff, bool bBleedingFromFace, bool bBleedingFromArm, bool bBleedingFromLeg, bool bBleedingFromBody, float FadeTime) {
    if (bBleedingFromFace) SetBlood(0, bOnOff, FadeTime);
    if (bBleedingFromArm) SetBlood(1, bOnOff, FadeTime);
    if (bBleedingFromLeg) SetBlood(2, bOnOff, FadeTime);
    if (bBleedingFromBody) SetBlood(3, bOnOff, FadeTime);
}

void UMIABloodyExpressionComponent::BleedFromLeg(bool bOnOff, float FadeTime) {
    BleedOnOff(bOnOff, false, false, true, false, FadeTime);
}

void UMIABloodyExpressionComponent::BleedFromFace(bool bOnOff, float FadeTime) {
    BleedOnOff(bOnOff, true, false, false, false, FadeTime);
}

void UMIABloodyExpressionComponent::BleedFromBody(bool bOnOff, float FadeTime) {
    BleedOnOff(bOnOff, false, false, false, true, FadeTime);
}

void UMIABloodyExpressionComponent::BleedFromArm(bool bOnOff, float FadeTime) {
    BleedOnOff(bOnOff, false, true, false, false, FadeTime);
}

void UMIABloodyExpressionComponent::SetBlood(int32 Region, bool bShow, float Seconds) {
    Wounds[Region] = FMath::Max(0, Wounds[Region] + (bShow ? 1 : -1));
    if (!MaterialFaders.IsValidIndex(Region)) return;
    const float End = Wounds[Region] > 0 ? 1.f : 0.f;
    UWorld* W = GetWorld();
    if (W) W->GetTimerManager().ClearTimer(FadeHandles[Region]);
    auto Write = [this, Region](float Alpha) {
        if (!MaterialFaders.IsValidIndex(Region)) return;
        for (auto& Mat : MaterialFaders[Region].Materials) {
            if (Mat.IsValid()) Mat->SetScalarParameterValue(TEXT("BloodAlpha"), Alpha);
        }
    };
    if (!W || Seconds <= 0.f) { Write(End); return; }
    float Begin = 1.f - End;
    for (auto& Mat : MaterialFaders[Region].Materials) {
        if (Mat.IsValid()) { Begin = Mat->K2_GetScalarParameterValue(TEXT("BloodAlpha")); break; }
    }
    const float StartTime = W->GetTimeSeconds();
    const auto Timer = FTimerDelegate::CreateWeakLambda(this, [this, Begin, End, Region, Seconds, StartTime, Write]() {
        const float Fraction = FMath::Clamp((GetWorld()->GetTimeSeconds() - StartTime) / Seconds, 0.f, 1.f);
        Write(FMath::Lerp(Begin, End, Fraction));
        if (Fraction >= 1.f) GetWorld()->GetTimerManager().ClearTimer(FadeHandles[Region]);
    });
    W->GetTimerManager().SetTimer(FadeHandles[Region], Timer, 1.f / 60.f, true);
}

void UMIABloodyExpressionComponent::SpawnBlood() {
    AActor* Actor = GetOwner();
    UWorld* W = GetWorld();
    if (!Actor || !W || !BloodDecalMaterials.Num()) return;
    if (bForceBlood || Wounds[0] || Wounds[1] || Wounds[2] || Wounds[3]) {
        FHitResult Hit;
        const FVector Origin = Actor->GetActorLocation();
        FCollisionQueryParams Query(NAME_None, false, Actor);
        if (W->LineTraceSingleByChannel(Hit, Origin, Origin - FVector(0,0,200), ECC_Visibility, Query)) {
            auto* Mat = BloodDecalMaterials[FMath::RandHelper(BloodDecalMaterials.Num())];
            if (Mat) UGameplayStatics::SpawnDecalAtLocation(W, Mat, BloodDecalSize, Hit.ImpactPoint, (-Hit.ImpactNormal).Rotation());
        }
    }
    const float Delay = FMath::FRandRange(BloodDecalSpawnDelayRandomMin, BloodDecalSpawnDelayRandomMax);
    W->GetTimerManager().SetTimer(DecalHandle, this, &UMIABloodyExpressionComponent::SpawnBlood, FMath::Max(0.01f, Delay), false);
}
