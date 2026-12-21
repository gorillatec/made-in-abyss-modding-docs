#include "MIASpawnKassho.h"
#include "Components/SceneComponent.h"
#include "Components/SphereComponent.h"
#include "Components/StaticMeshComponent.h"
#include "Engine/World.h"
#include "MIAEnemyBase.h"
#include "Engine/TargetPoint.h"
#include "Kismet/GameplayStatics.h"
#include "MIAPlayerBase.h"
#include "MIAProjectileBase.h"
#include "MIADatabaseFunctionLibrary.h"

AMIASpawnKassho::AMIASpawnKassho(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("SceneComp"));
    this->QTE_SupporterLocations.AddDefaulted(3);
    this->bRidingOnCap = false;
    this->bIsBreaked = false;
    this->bIsSpawned = false;
    this->MaxLife = 300.00f;
    this->Life = 0.00f;
    this->OverlapCollision = CreateDefaultSubobject<USphereComponent>(TEXT("MIASpawnKassho::OverlapCollision"));
    this->BulletCheckCollision = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("MIASpawnKassho::BulletCheckCollision"));
    this->OverlapCollision->SetupAttachment(RootComponent);
    this->BulletCheckCollision->SetupAttachment(RootComponent);
}

void AMIASpawnKassho::SpawnKassho() {
    if (!GetWorld() || bIsSpawned) return;
    for (int32 I = 0; I < SpawnEnemies.Num(); ++I) {
        if (!SpawnEnemies[I]) continue;
        FTransform Pose = SpawnTargets.IsValidIndex(I) && SpawnTargets[I] ? SpawnTargets[I]->GetActorTransform() : GetActorTransform();
        if (auto* Spawned = GetWorld()->SpawnActor<AMIAEnemyBase>(SpawnEnemies[I], Pose)) {
            Spawned->OwnerSpawner = this;
            SpawnedList.Add(Spawned);
        }
    }
    bIsSpawned = true;
}

void AMIASpawnKassho::RemovePlayerDelegates() {
    auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this, 0));
    if (!Player) return;
    Player->OnStateStartDelegate.RemoveDynamic(this, &AMIASpawnKassho::OnStateStart);
    Player->OnStateEndDelegate.RemoveDynamic(this, &AMIASpawnKassho::OnStateEnd);
    Player->OnAttackedDelegate.RemoveDynamic(this, &AMIASpawnKassho::OnAttacked);
}


void AMIASpawnKassho::OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags) {
    if (inAddedTags.HasTag(FGameplayTag::RequestGameplayTag(TEXT("State.Jumping.Start"), false)) ||
        inAddedTags.HasTag(FGameplayTag::RequestGameplayTag(TEXT("State.Jumping.End"), false))) {
        CalcDamage(50.f);
    }
    if (inAddedTags.HasTag(FGameplayTag::RequestGameplayTag(TEXT("State.Dodging"), false))) CalcDamage(80.f);
}

void AMIASpawnKassho::OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags) {
}

void AMIASpawnKassho::OnEndPlayerOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex) {
    if (!Cast<AMIAPlayerBase>(OtherActor)) return;
    RemovePlayerDelegates();
    bRidingOnCap = false;
}



void AMIASpawnKassho::OnBulletHit(UPrimitiveComponent* HitComp, AActor* OtherActor, UPrimitiveComponent* OtherComp, FVector NormalImpulse, const FHitResult& Hit) {
    const auto* Projectile = Cast<AMIAProjectileBase>(OtherActor);
    if (!Projectile) return;
    const auto Item = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Projectile->ID);
    if (Item.ID != 0) CalcDamage(Item.Offensive);
}

void AMIASpawnKassho::OnBeginPlayerOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
    if (!Cast<AMIAPlayerBase>(OtherActor)) return;
    AddPlayerDelegates();
    bRidingOnCap = true;
}

void AMIASpawnKassho::OnAttacked() {
    CalcDamage(80.f);
}

int32 AMIASpawnKassho::GetLifeRate() {
    return FMath::TruncToInt(Life / MaxLife * 100.f);
}

void AMIASpawnKassho::CalcDamage(float damageAmount) {
    Life -= damageAmount;
    if (!bIsBreaked && Life <= 0.f) {
        bIsBreaked = true;
        OnCoverBraek();
    }
    OnDamaged();
}

void AMIASpawnKassho::AddPlayerDelegates() {
    auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this, 0));
    if (!Player) return;
    Player->OnStateStartDelegate.AddUniqueDynamic(this, &AMIASpawnKassho::OnStateStart);
    Player->OnStateEndDelegate.AddUniqueDynamic(this, &AMIASpawnKassho::OnStateEnd);
    Player->OnAttackedDelegate.AddUniqueDynamic(this, &AMIASpawnKassho::OnAttacked);
}


