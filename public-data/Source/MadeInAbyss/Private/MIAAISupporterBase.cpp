#include "MIAAISupporterBase.h"
#include "USoundVowelComponent.h"
#include "MIABloodyExpressionComponent.h"
#include "MIAFacialManagerComponent.h"
#include "MIAModularCharacterComponent.h"
#include "MIAWaterSurfaceEffectComponent.h"
#include "Templates/SubclassOf.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAActionVoiceComponent.h"
#include "MIAHoldingItemManagerComponent.h"
#include "MIAHoldingItemBase.h"
#include "Kismet/GameplayStatics.h"
#include "NavigationSystem.h"
#include "MIAAnimAIBase.h"
#include "MIAAIControllerBase.h"
#include "Components/CapsuleComponent.h"
#include "UCelCharaComponent.h"
#include "MIAPlayerBase.h"

AMIAAISupporterBase::AMIAAISupporterBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->SupporterID = 0;
    this->Index = 0;
    this->CharaID = 10;
    this->bIsAppearance = false;
    this->ResurrectionTime = 60.00f;
    this->ResurrectionTimer = 0.00f;
    this->CheckHeadLightTimer = 0.00f;
    this->CheckCrouchTimer = 0.00f;
    this->CrouchingStartAsset = NULL;
    this->CrouchingEndAsset = NULL;
    this->ModularCharacterComponent = CreateDefaultSubobject<UMIAModularCharacterComponent>(TEXT("ModularCharacterComponent"));
    this->FacialManagerComponent = CreateDefaultSubobject<UMIAFacialManagerComponent>(TEXT("FacialManagerComponent"));
    this->WaterSurfaceEffectComponent = CreateDefaultSubobject<UMIAWaterSurfaceEffectComponent>(TEXT("WaterSurfaceEffectComponent"));
    this->BloodyExpressionComponent = CreateDefaultSubobject<UMIABloodyExpressionComponent>(TEXT("BloodyExpressionComponent"));
    this->USoundVowelComponent = CreateDefaultSubobject<UUSoundVowelComponent>(TEXT("USoundVowelComponent"));
}

void AMIAAISupporterBase::StorePoseSnapshot() {
    if (RefAnimAI) RefAnimAI->SavePoseSnapshot(TEXT("PoseSnapshot"));
}


void AMIAAISupporterBase::ShowAndTeleport(const AActor* Target) {
    if (!IsValid(Target) || GetIsDead()) return;
    StopAI();
    bIsAppearance = true;
    LastDamageCauser.Reset();
    if (RefAnimAI) RefAnimAI->Montage_Stop(0.f);
    RemoveGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Crouching"), false));
    FVector Location = Target->GetActorLocation();
    auto* Nav = FNavigationSystem::GetCurrent<UNavigationSystemV1>(GetWorld());
    FNavLocation Projected;
    if (Nav && AIController && Nav->ProjectPointToNavigation(Location, Projected, FVector::ZeroVector, &AIController->GetNavAgentPropertiesRef())) {
        Location = Projected.Location;
    }
    if (GetCapsuleComponent()) Location.Z += GetCapsuleComponent()->GetUnscaledCapsuleHalfHeight();
    SetActorLocationAndRotation(Location, Target->GetActorRotation(), false, nullptr, ETeleportType::TeleportPhysics);
    if (auto* Cel = FindComponentByClass<UUCelCharaComponent>()) Cel->Alpha = 1.f;
    RestartAI();
}

void AMIAAISupporterBase::RestorePitchRoll() {
    SetActorRotation(FRotator(0.f, GetActorRotation().Yaw, 0.f));
}

void AMIAAISupporterBase::OnSupporterTeleport_Implementation(const FVector Location) {
    const auto* Local = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this,0));
    if (!IsValid(Local) || Local->GetIsDead() || !GetCapsuleComponent()) return;
    const FRotator Facing(0.f, (Local->GetActorLocation() - Location).Rotation().Yaw, 0.f);
    const auto Center = Location + FVector::UpVector * GetCapsuleComponent()->GetUnscaledCapsuleHalfHeight();
    SetActorLocationAndRotation(Center, Facing, false, nullptr, ETeleportType::TeleportPhysics);
}


void AMIAAISupporterBase::HeadLightOnOff() {
    auto* Manager = FindComponentByClass<UMIAHoldingItemManagerComponent>();
    if (Manager && Manager->CurrentHeadLightItem) Manager->CurrentHeadLightItem->Hide(!bIsAppearance || GetIsDead());
    CheckHeadLightTimer = 0.f;
}

bool AMIAAISupporterBase::FindTeleportableLocation(FVector& OutLocation) {
    auto* Player = UGameplayStatics::GetPlayerCharacter(this,0);
    auto* Nav = FNavigationSystem::GetCurrent<UNavigationSystemV1>(GetWorld());
    FNavLocation Point;
    if (!Nav || !Player || !Nav->GetRandomReachablePointInRadius(Player->GetActorLocation(), 300.f, Point)) return false;
    OutLocation = Point.Location;
    return true;
}

int32 AMIAAISupporterBase::ComboLottery() {
    const auto Row = UMIADatabaseFunctionLibrary::GetMIASupporterInfo(SupporterID);
    float Sum = 0.f;
    for (const auto& Entry : Row.ComboInfo) Sum += FMath::Max(0.f,Entry.Rate);
    if (Sum <= 0.f) return INDEX_NONE;
    float Draw = FMath::FRand() * Sum;
    for (const auto& Entry : Row.ComboInfo) if ((Draw -= FMath::Max(0.f,Entry.Rate)) <= 0.f) return Entry.ID;
    return Row.ComboInfo.Last().ID;
}

void AMIAAISupporterBase::CalcDamage(EMIADamageResultEnum& OutPin, float damageAmount, TSubclassOf<UDamageType> DamageTypeClass, AActor* DamageCauser) {
    OutPin = EMIADamageResultEnum::NoDamaged;
    if (damageAmount <= 0.f || GetIsDead() || bIsDisabled) return;
    SetHealth(FMath::Max(0.f, GetHealth() - damageAmount));
    OutPin = GetHealth() > 0.f ? EMIADamageResultEnum::Damaged : EMIADamageResultEnum::Deaded;
    if (OutPin == EMIADamageResultEnum::Deaded && ActionVoiceComponent) ActionVoiceComponent->PlayLotVoice(ESupporterVoiceKind(9));
}


