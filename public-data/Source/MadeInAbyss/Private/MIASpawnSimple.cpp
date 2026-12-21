#include "MIASpawnSimple.h"
#include "MIAGameModeBase.h"
#include "MIAPlayerBase.h"
#include "MIAEnemyBase.h"
#include "MIACharacterStatus.h"
#include "Engine/TargetPoint.h"
#include "GameFramework/Controller.h"
#include "Components/CapsuleComponent.h"
#include "Kismet/GameplayStatics.h"
#include "MIAGameInstance.h"

AMIASpawnSimple::AMIASpawnSimple(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->StartInhabitNum = 1;
    this->RandomGroup = -1;
    this->RandomIndex = 0;
    this->bCheckStopRandomSpawn = false;
    this->bInfiniteSpawn = false;
    this->QTE_PlayLocation = NULL;
    this->QTE_PlayerLocation = NULL;
    this->QTE_SupporterLocations.AddDefaulted(3);
    this->QTE_EnemyLocation = NULL;
    this->QTE_DeathMotion = true;
}

void AMIASpawnSimple::PartyLocationReset() {
    auto Place = [](AMIACharacterBase* Character, const ATargetPoint* Point) {
        if (!IsValid(Character) || !Point || !Character->GetCapsuleComponent()) return;
        FTransform Pose = Point->GetActorTransform();
        const auto* Capsule = Character->GetCapsuleComponent();
        const float OffsetZ = Capsule->GetComponentScale().Z * Capsule->GetUnscaledCapsuleHalfHeight();
        Pose.AddToTranslation(FVector(0.f, 0.f, OffsetZ));
        Character->SetActorTransform(Pose, false, nullptr, ETeleportType::TeleportPhysics);
    };
    if (SpawnedList.Num() > 0) Place(SpawnedList[0], QTE_EnemyLocation);
    const auto* Mode = Cast<AMIAGameModeBase>(UGameplayStatics::GetGameMode(this));
    TArray<AMIACharacterBase*> Members;
    if (!Mode || !Mode->GetParty(false, Members)) return;
    if (QTE_PlayerLocation) {
        if (auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(this, 0))) {
            Place(Player, QTE_PlayerLocation);
            if (Player->StatusManager) {
                Player->StatusManager->InitializeRisingLoadLocation(QTE_PlayerLocation->GetActorLocation());
            }
            if (Player->GetController()) Player->GetController()->SetControlRotation(Player->GetActorRotation());
        }
    }
    // Party slot zero belongs to the player. The game moves at most three supporters.
    for (int32 Slot = 1; Slot < FMath::Min(4, Members.Num()); ++Slot) {
        if (QTE_SupporterLocations.IsValidIndex(Slot - 1)) {
            Place(Members[Slot], QTE_SupporterLocations[Slot - 1]);
        }
    }
}


bool AMIASpawnSimple::ConvertReinforceToSimple(const AActor* Actor) {
    return false;
}

void AMIASpawnSimple::KillEnemy(AMIAEnemyBase* Actor) {
    if (Actor && RandomGroup >= 0 && !bInfiniteSpawn) {
        if (auto* Instance = UMIAGameInstance::GetGameInstance()) {
            const int32 MapIndex = Instance->PlayMapNo - 1;
            if (Instance->EnemyLotteryList.IsValidIndex(MapIndex)) {
                Instance->EnemyLotteryList[MapIndex] |= 8u << ((static_cast<uint32>(RandomGroup) * 4u) & 31u);
            }
        }
    }
    Super::KillEnemy(Actor);
}
