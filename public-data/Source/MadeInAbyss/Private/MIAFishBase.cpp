#include "MIAFishBase.h"
#include "Components/SceneComponent.h"
#include "Templates/SubclassOf.h"
#include "MIAFishAnimBase.h"
#include "MIAFishControllerBase.h"
#include "MIAPlayerBase.h"
#include "MIACharacterStatus.h"
#include "MIADatabaseFunctionLibrary.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Kismet/GameplayStatics.h"
#include "BehaviorTree/BlackboardComponent.h"

AMIAFishBase::AMIAFishBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->BTAsset = NULL;
    this->BBAsset = NULL;
    this->IdleSwimAsset = NULL;
    this->MontageSprint = NULL;
    this->AnimPeck = NULL;
    this->AnimEat = NULL;
    this->AnimTumble = NULL;
    this->AnimFishedUp = NULL;
    this->FishID = 2010;
    this->bEating = false;
    this->bCaught = false;
    this->RefAnim = NULL;
    this->DefaultSwimSpeed = 120.00f;
    this->bOverwriteSpeed = false;
    this->ApproachRate = 0.00f;
    this->ApproachSpeedScale = 1.00f;
    this->AIController = NULL;
    this->HookPoint = CreateDefaultSubobject<USceneComponent>(TEXT("HookPoint"));
    this->HookPointSocketName = TEXT("HookPointSocket");
}

int32 AMIAFishBase::SubclassToFishID(const TSubclassOf<AMIAFishBase> SubClass) {
    if (!SubClass.Get()) return 0;
    return FCString::Atoi(*SubClass->GetName().Mid(3, 4));
}

void AMIAFishBase::StartedEat() {
    bStartedEating = true;
    if (AIController) AIController->StopMovement();
}

void AMIAFishBase::SetTargetPoint_Implementation(AActor* TargetPoint) {
    SwimTarget = TargetPoint;
    if (AIController && TargetPoint) AIController->SetFocus(TargetPoint);
}

void AMIAFishBase::SetApproachSpeed() {
    if (auto* Movement = GetCharacterMovement()) Movement->MaxSwimSpeed = DefaultSwimSpeed * ApproachSpeedScale;
}

void AMIAFishBase::RotateToFishhook(const FVector Fishhook, const float Interp) {
    const auto Goal = (Fishhook - GetActorLocation()).Rotation();
    SetActorRotation(FMath::RInterpTo(GetActorRotation(), Goal, UGameplayStatics::GetWorldDeltaSeconds(this), Interp));
}

void AMIAFishBase::OverwriteAnimSpeed(const float Speed) {
    if (RefAnim) RefAnim->SwimSpeed = Speed;
    bOverwriteSpeed = true;
}

void AMIAFishBase::MoveToFishhook(const FVector Fishhook) {
    HookTarget = Fishhook;
    if (AIController) AIController->MoveToLocation(Fishhook, 0.f, false, false);
}

void AMIAFishBase::MoveStopAndReset() {
    if (AIController) AIController->StopMovement();
    bStartedEating = false;
    if (auto* Movement = GetCharacterMovement()) { Movement->StopMovementImmediately(); Movement->MaxSwimSpeed = DefaultSwimSpeed; }
}

float AMIAFishBase::GetBitingTime() const {
    const auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this,0));
    if (!Player) return 0.f;
    const bool Skilled = Player->StatusManager && Player->StatusManager->GetSkillNewEffectValue(ESkillEffectKind::SEK_Good_At_Fishing, ESkillSubCategory(11)) != 0.f;
    return UMIADatabaseFunctionLibrary::GetMIAFishInfomation(FishID).BitingTime * (Skilled ? 4.f : 1.f);
}

void AMIAFishBase::FishhookThrown(const bool InFlag, const FVector InPoint) {
    bHookActive = InFlag;
    HookTarget = InPoint;
    if (!InFlag) MoveStopAndReset();
}


