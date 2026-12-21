#include "MIABlueprintLibrary.h"
#include "Templates/SubclassOf.h"
#include "GameFramework/Actor.h"
#include "GameFramework/PlayerController.h"
#include "Components/StaticMeshComponent.h"
#include "Kismet/GameplayStatics.h"
#include "Abilities/GameplayAbilityTargetTypes.h"
#include "Engine/BlueprintGeneratedClass.h"
#include "Engine/SimpleConstructionScript.h"
#include "Engine/SCS_Node.h"
#include "Engine/Engine.h"
#include "Engine/World.h"
#include "GameFramework/Character.h"
#include "Components/SkeletalMeshComponent.h"
#include "Animation/AnimSequenceBase.h"
#include "Components/MeshComponent.h"
#include "Components/PrimitiveComponent.h"
#include "Math/RotationMatrix.h"

UMIABlueprintLibrary::UMIABlueprintLibrary() {
}

void UMIABlueprintLibrary::SetCustomDepthProperty(ACharacter* chara, bool bOnOff, int32 stencilValue, bool bIncludeAttachChildren) {
    if (!chara || !chara->GetMesh()) return;
    USkeletalMeshComponent* Mesh = chara->GetMesh();
    Mesh->SetRenderCustomDepth(bOnOff);
    if (!bIncludeAttachChildren) return;
    const auto Children = Mesh->GetAttachChildren();
    for (auto* Child : Children) {
        if (auto* Skeletal = Cast<USkeletalMeshComponent>(Child)) Skeletal->SetRenderCustomDepth(bOnOff);
    }
    TArray<AActor*> Attached;
    chara->GetAttachedActors(Attached);
    for (auto* Actor : Attached) {
        if (!Actor || Actor->GetOwner() != chara) continue;
        TArray<UMeshComponent*> Meshes;
        Actor->GetComponents(Meshes);
        for (auto* Entry : Meshes) Entry->SetRenderCustomDepth(bOnOff);
    }
}

bool UMIABlueprintLibrary::SetActorRootComponent(AActor* Actor, USceneComponent* newRootComp) {
    return Actor && Actor->SetRootComponent(newRootComp);
}

void UMIABlueprintLibrary::SetActorDisabled(AActor* InActor, bool bDisable) {
    if (!InActor) return;
    InActor->SetActorHiddenInGame(bDisable);
    InActor->SetActorEnableCollision(!bDisable);
    InActor->SetActorTickEnabled(!bDisable);
}

bool UMIABlueprintLibrary::ProjectWorldLocationToScreenWithDistance(UObject* WorldContextObject, FVector WorldLocation, FVector& ScreenLocation, bool bPlayerViewportRelative) {
    auto* PC = UGameplayStatics::GetPlayerController(WorldContextObject, 0);
    FVector2D Pixel;
    if (!PC || !UGameplayStatics::ProjectWorldToScreen(PC, WorldLocation, Pixel, bPlayerViewportRelative)) return false;
    FVector Camera;
    FRotator Rotation;
    PC->GetPlayerViewPoint(Camera, Rotation);
    ScreenLocation = FVector(Pixel.X, Pixel.Y, FVector::Dist(Camera, WorldLocation));
    return true;
}

bool UMIABlueprintLibrary::IsWithEditor() {
    return false;
}

bool UMIABlueprintLibrary::IsValid_ThreadSafe(const UObject* Obj) {
    return Obj && !Obj->IsPendingKill();
}

bool UMIABlueprintLibrary::IsBuildShipping() {
    return true;
}

UWorld* UMIABlueprintLibrary::GetWorldContextObject(const UObject* Target) {
    if (Target) return Target->GetWorld();
    return GEngine ? GEngine->GetWorld() : nullptr;
}

UObject* UMIABlueprintLibrary::GetDefaultObject(UClass* ObjectClass) {
    return ObjectClass ? ObjectClass->GetDefaultObject() : nullptr;
}

bool UMIABlueprintLibrary::GetDefaultComponentsByClass(const TSubclassOf<AActor> InActorClass, const TSubclassOf<UActorComponent> InComponentClass, TArray<UActorComponent*>& OutComponents) {
    OutComponents.Empty();
    if (!IsValid(InActorClass.Get()) || !InComponentClass) return false;
    InActorClass->GetDefaultObject<AActor>()->GetComponents(InComponentClass, OutComponents);
    if (OutComponents.Num() > 0) return true;
    auto* Generated = Cast<UBlueprintGeneratedClass>(InActorClass.Get());
    for (auto* Type = Generated; Type; Type = Cast<UBlueprintGeneratedClass>(Type->GetSuperClass())) {
        if (!Type->SimpleConstructionScript) continue;
        for (auto* Node : Type->SimpleConstructionScript->GetAllNodes()) {
            if (Node && Node->ComponentClass && Node->ComponentClass->IsChildOf(InComponentClass)) {
                OutComponents.Add(Node->GetActualComponentTemplate(Generated));
            }
        }
    }
    return OutComponents.Num() > 0;
}

void UMIABlueprintLibrary::GetAllAnimNotifies(UAnimSequenceBase* animSeqBase, TArray<FAnimNotifyEvent>& outNotifies) {
    outNotifies.Empty();
    if (animSeqBase) outNotifies = animSeqBase->Notifies;
}

UActorComponent* UMIABlueprintLibrary::FindDefaultComponentByClass(const TSubclassOf<AActor> InActorClass, const TSubclassOf<UActorComponent> InComponentClass) {
    if (!InActorClass || !InComponentClass) return nullptr;
    if (auto* Template = InActorClass->GetDefaultObject<AActor>()->GetComponentByClass(InComponentClass)) return Template;
    auto* Generated = Cast<UBlueprintGeneratedClass>(InActorClass.Get());
    for (auto* Type = Generated; Type; Type = Cast<UBlueprintGeneratedClass>(Type->GetSuperClass())) {
        if (!Type->SimpleConstructionScript) continue;
        for (auto* Node : Type->SimpleConstructionScript->GetAllNodes()) {
            if (Node && Node->ComponentClass && Node->ComponentClass->IsChildOf(InComponentClass)) return Node->GetActualComponentTemplate(Generated);
        }
    }
    return nullptr;
}

void UMIABlueprintLibrary::DisableComponentsSimulatePhysics(AActor* InActor) {
    if (!InActor) return;
    TArray<UPrimitiveComponent*> Components;
    InActor->GetComponents(Components);
    for (auto* Component : Components) {
        if (Component && Component->IsSimulatingPhysics()) {
            Component->SetSimulatePhysics(false);
            Component->AttachToComponent(InActor->GetRootComponent(), FAttachmentTransformRules::KeepWorldTransform);
        }
    }
}

bool UMIABlueprintLibrary::CopyStaticMeshByComponent(UStaticMeshComponent* srcMeshComp, AActor* dstActor) {
    if (!srcMeshComp || !dstActor) return false;
    auto* Dest = dstActor->FindComponentByClass<UStaticMeshComponent>();
    if (!Dest) {
        Dest = NewObject<UStaticMeshComponent>(dstActor);
        Dest->SetupAttachment(dstActor->GetRootComponent());
        Dest->RegisterComponent();
    }
    Dest->SetStaticMesh(srcMeshComp->GetStaticMesh());
    for (int32 I = 0; I < srcMeshComp->GetNumMaterials(); ++I) Dest->SetMaterial(I, srcMeshComp->GetMaterial(I));
    return true;
}

bool UMIABlueprintLibrary::CopyStaticMeshByClass(TSubclassOf<AActor> srcClass, AActor* dstActor) {
    if (!IsValid(srcClass.Get()) || !dstActor) return false;
    auto* Source = Cast<UStaticMeshComponent>(FindDefaultComponentByClass(srcClass, UStaticMeshComponent::StaticClass()));
    if (!Source) return false;
    auto* Destination = dstActor->FindComponentByClass<UStaticMeshComponent>();
    if (!Destination) return false;
    Destination->EmptyOverrideMaterials();
    Destination->SetStaticMesh(Source->GetStaticMesh());
    Destination->SetRelativeScale3D(Source->GetRelativeScale3D());
    return true;
}

bool UMIABlueprintLibrary::CopyStaticMesh(AActor* SrcActor, AActor* dstActor) {
    return SrcActor && CopyStaticMeshByComponent(SrcActor->FindComponentByClass<UStaticMeshComponent>(), dstActor);
}

bool UMIABlueprintLibrary::CopySkeletalMesh(AActor* SrcActor, AActor* dstActor) {
    if (!SrcActor || !dstActor) return false;
    auto* Source = SrcActor->FindComponentByClass<USkeletalMeshComponent>();
    if (!Source) return false;
    auto* Destination = dstActor->FindComponentByClass<USkeletalMeshComponent>();
    if (!Destination) return false;
    Destination->SetSkeletalMesh(Source->SkeletalMesh, true);
    Destination->SetRelativeScale3D(Source->GetRelativeScale3D());
    return true;
}

void UMIABlueprintLibrary::CalcProjectileLaunchVectorAndVelocity2(const FVector& StartLoc, const FVector& TargetLoc, float heightOffset, float InitialSpeed, FVector& outLaunchVec, float& outLaunchVel, float& outLaunchPitch) {
    const FVector Delta = TargetLoc - StartLoc;
    const float Aim = Delta.GetSafeNormal(KINDA_SMALL_NUMBER).Rotation().Pitch;
    const float Angle = FMath::DegreesToRadians(Aim);
    const float CosAim = FMath::Cos(Angle);
    const float Vertical = FMath::Sin(Angle) * InitialSpeed;
    const float Ratio = (980.f * Delta.Size() * CosAim) / (Vertical * Vertical);
    const float ExtraPitch = 0.5f * FMath::RadiansToDegrees(FMath::Asin(FMath::Clamp(Ratio, -1.f, 1.f)));
    outLaunchPitch = Aim + ExtraPitch;
    const float Height = FMath::Max(Delta.Z, heightOffset) * CosAim;
    outLaunchVel = (1.f / FMath::Sin(FMath::DegreesToRadians(ExtraPitch))) * FMath::Sqrt(Height * 1960.f);
    FRotator Direction = Delta.GetSafeNormal2D(KINDA_SMALL_NUMBER).Rotation();
    Direction.Pitch += outLaunchPitch;
    outLaunchVec = Direction.Vector();
}

void UMIABlueprintLibrary::CalcProjectileLaunchVectorAndVelocity(const FVector& StartLoc, const FVector& TargetLoc, float heightOffset, FVector& outLaunchVec, float& outLaunchVel, float& outLaunchPitch) {
    const FVector Delta = TargetLoc - StartLoc;
    const float Drop = FMath::Max(heightOffset - Delta.Z, Delta.Z);
    const float VerticalSpeedSq = 1960.f * (Drop + Delta.Z);
    const float InverseTime = 980.00006103515625f /
        (FMath::Sqrt(1960.f * Drop) + FMath::Sqrt(VerticalSpeedSq));
    const float SpeedSq = InverseTime * Delta.SizeSquared2D() * InverseTime + VerticalSpeedSq;
    const float SinPitch = FMath::Sqrt(VerticalSpeedSq / SpeedSq);
    outLaunchPitch = FMath::RadiansToDegrees(FMath::Asin(FMath::Clamp(SinPitch, -1.f, 1.f)));
    outLaunchVel = FMath::Sqrt(SpeedSq);
    FRotator Direction = Delta.GetSafeNormal2D(KINDA_SMALL_NUMBER).Rotation();
    Direction.Pitch += outLaunchPitch;
    outLaunchVec = Direction.Vector();
}

void UMIABlueprintLibrary::CalcProjectileLaunchVectorAndGravity(const FVector& StartLoc, const FVector& TargetLoc, float heightOffset, float InitialSpeed, FVector& outLaunchVec, float& outGravity, float& outLaunchPitch) {
    const FVector Delta = TargetLoc - StartLoc;
    const float Height = Delta.Z < 0.f ? heightOffset - Delta.Z : heightOffset;
    const float Drop = Height - Delta.Z;
    const float Span = (Drop + Height) + 2.f * FMath::Sqrt(FMath::Abs(Drop * Height));
    const float Gravity = ((2.f * InitialSpeed) * InitialSpeed * Span) /
                          (4.f * Height * Span + Delta.SizeSquared2D());
    const float SinPitch = FMath::Sqrt((2.f * Gravity) * Height / (InitialSpeed * InitialSpeed));
    outLaunchPitch = FMath::RadiansToDegrees(FMath::Asin(FMath::Clamp(SinPitch, -1.f, 1.f)));
    outGravity = Gravity;
    FRotator Direction = FRotationMatrix::MakeFromX(Delta.GetSafeNormal2D(KINDA_SMALL_NUMBER)).Rotator();
    Direction.Pitch += outLaunchPitch;
    outLaunchVec = Direction.Vector();
}

TArray<FActiveGameplayEffectHandle> UMIABlueprintLibrary::ApplyExternalEffectContainerSpec(const FMIAGameplayEffectContainerSpec& ContainerSpec) {
    TArray<FActiveGameplayEffectHandle> Applied;
    for (const auto& Effect : ContainerSpec.TargetGameplayEffectSpecs) {
        if (!Effect.Data.IsValid()) continue;
        for (int32 I = 0; I < ContainerSpec.TargetData.Num(); ++I) {
            auto* Data = ContainerSpec.TargetData.Get(I);
            if (Data) Applied.Append(const_cast<FGameplayAbilityTargetData*>(Data)->ApplyGameplayEffectSpec(*Effect.Data.Get()));
        }
    }
    return Applied;
}

FMIAGameplayEffectContainerSpec UMIABlueprintLibrary::AddTargetsToEffectContainerSpec(const FMIAGameplayEffectContainerSpec& ContainerSpec, const TArray<FHitResult>& HitResults, const TArray<AActor*>& TargetActors) {
    FMIAGameplayEffectContainerSpec Result = ContainerSpec;
    for (const FHitResult& Hit : HitResults) Result.TargetData.Add(new FGameplayAbilityTargetData_SingleTargetHit(Hit));
    if (TargetActors.Num()) {
        auto* Actors = new FGameplayAbilityTargetData_ActorArray();
        for (auto* Actor : TargetActors) Actors->TargetActorArray.Add(Actor);
        Result.TargetData.Add(Actors);
    }
    return Result;
}


