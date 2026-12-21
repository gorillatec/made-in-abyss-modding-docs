#include "MIASingletonObject.h"
#include "Engine/Engine.h"
#include "Kismet/GameplayStatics.h"
#include "Engine/World.h"
#include "Components/AudioComponent.h"
#include "MIACharacterBase.h"
#include "MIATargetedInterface.h"
#include "Sound/SoundCue.h"
#include "LibCollision.h"
#include "MIAPlayerBase.h"
#include "MIAGameoverLevelCommon.h"
#include "MIAGameoverLevelUnique.h"
#include "LibSound.h"

UMIASingletonObject::UMIASingletonObject() {
    this->SystemSoundAsset = NULL;
    this->ActionSoundAsset = NULL;
    this->FootstepSoundAsset = NULL;
    this->AdvSoundAsset = NULL;
    this->AngelScriptLevel = NULL;
    this->GameoverLevelCommon = NULL;
    this->GameoverLevelUnique = NULL;
    this->bSoundfxMuted = false;
}






UAudioComponent* UMIASingletonObject::PlaySystemSe(int32 ID) {
    UWorld* World = GetWorld();
    if (!World || !SystemSoundAsset) return nullptr;
    UAudioComponent* Audio = UGameplayStatics::SpawnSound2D(World, SystemSoundAsset, 1.f, 1.f, 0.f, nullptr, true, true);
    if (Audio) {
        Audio->SetIntParameter(TEXT("High"), ID / 10);
        Audio->SetIntParameter(TEXT("Low"), ID % 10);
    }
    return Audio;
}

UAudioComponent* UMIASingletonObject::PlayEnemySe(const AActor* Actor, USoundCue* SoundCue, int32 Kind, int32 ID) {
    if (!IsValid(Actor) || !IsValid(SoundCue) || bSoundfxMuted || Actor->IsHidden()) return nullptr;
    const auto* Character = Cast<AMIACharacterBase>(Actor);
    if (Character && Character->bDisableSoundNotify) return nullptr;

    auto* Audio = UGameplayStatics::SpawnSoundAttached(SoundCue, Actor->GetRootComponent());
    if (!Audio) return nullptr;
    Audio->SetIntParameter(TEXT("Kind"), Kind);
    Audio->SetIntParameter(TEXT("ID"), ID);
    UWorld* World = GetWorld();
    if (World && Kind == 0 && ID == 0) {
        int32 Surface = -1;
        if (Actor->GetClass()->ImplementsInterface(UMIATargetedInterface::StaticClass())) {
            const FVector Center = IMIATargetedInterface::Execute_GetUnderLocation(Actor);
            const FVector Vertical(0.f, 0.f, 50.f);
            FCollisionQueryParams Query(TEXT("GetSurfaceType"), false, Actor);
            Query.bReturnPhysicalMaterial = true;
            FHitResult Ground;
            if (World->LineTraceSingleByChannel(Ground, Center + Vertical, Center - Vertical, ECC_Visibility, Query)
                && Ground.PhysMaterial.IsValid()) {
                Surface = static_cast<int32>(UGameplayStatics::GetSurfaceType(Ground));
            }
        }
        Audio->SetIntParameter(TEXT("SurfaceType"), Surface);
    }
    return Audio;
}

void UMIASingletonObject::PlayCharacterFootStep(const AActor* Actor, bool bIsLeft, bool bIsCrouching, const int32 InSurface) {
    auto* World = GetWorld();
    if (bSoundfxMuted || !World || !IsValid(Actor) || Actor->IsHidden() || !IsValid(FootstepSoundAsset)) return;
    const auto* Character = Cast<AMIACharacterBase>(Actor);
    if (Character && Character->bDisableSoundNotify) return;
    const int32 Surface = InSurface != INDEX_NONE ? InSurface : ULibCollision::GetSurfaceType(World, Actor);
    if (Surface == INDEX_NONE && World->WorldType != EWorldType::Editor && World->WorldType != EWorldType::EditorPreview) return;
    if (auto* Audio = UGameplayStatics::SpawnSoundAttached(FootstepSoundAsset, Actor->GetRootComponent())) {
        Audio->SetIntParameter(TEXT("SurfaceType"), Surface);
        Audio->SetBoolParameter(TEXT("LeftFoot"), bIsLeft);
        Audio->SetBoolParameter(TEXT("Crouching"), bIsCrouching);
    }
}

UAudioComponent* UMIASingletonObject::PlayAdvSe(const int32 ID, const float Volume) {
    if (!AdvSoundAsset || !GetWorld() || bSoundfxMuted) return nullptr;
    auto* Audio = UGameplayStatics::SpawnSound2D(GetWorld(), AdvSoundAsset, Volume);
    if (Audio) {
        Audio->SetIntParameter(TEXT("High"), ID / 10);
        Audio->SetIntParameter(TEXT("Low"), ID % 10);
    }
    return Audio;
}

UAudioComponent* UMIASingletonObject::PlayActionSe(const AActor* Actor, int32 Kind, int32 ID, int32 WeaponType) {
    if (!Actor || !ActionSoundAsset || bSoundfxMuted) return nullptr;
    auto* Audio = UGameplayStatics::SpawnSoundAttached(ActionSoundAsset, Actor->GetRootComponent());
    if (Audio) {
        Audio->SetIntParameter(TEXT("Kind"), Kind);
        Audio->SetIntParameter(TEXT("ID"), ID);
        Audio->SetIntParameter(TEXT("WeaponType"), WeaponType);
        Audio->SetIntParameter(TEXT("SurfaceType"), ULibCollision::GetSurfaceType(Actor, Actor));
    }
    return Audio;
}

UMIASingletonObject* UMIASingletonObject::GetInstance() {
    return GEngine ? Cast<UMIASingletonObject>(GEngine->GameSingleton) : nullptr;
}

FString UMIASingletonObject::GetGameBuildDate() {
    return TEXT("2022/12/13 16:14");
}

void UMIASingletonObject::DeathEvent(bool bBeforeAnim) {
    auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(GetWorld(), 0));
    if (!Player) return;
    if (bBeforeAnim) ULibSound::PlayReactionVoice(GetWorld(), ESupporterVoiceKind(22), 1.f);
    else if (LastDeathKind != 1) return;
    if (LastDeathKind == 1 || LastDeathKind == 6) {
        if (bBeforeAnim && LastDeathKind == 1) return;
        if (!GameoverLevelUnique) return;
        GameoverLevelUnique->EnemyDeath(LastDeathId);
    } else if (LastDeathKind == 2) {
        if (!GameoverLevelUnique) return;
        GameoverLevelUnique->GimmickDeath(LastDeathId);
    } else {
        if (!GameoverLevelCommon) return;
        switch (LastDeathKind) {
        case 0: GameoverLevelCommon->UnknownDeath(); break;
        case 3: GameoverLevelCommon->CurseDeath(); break;
        case 4: GameoverLevelCommon->FallingDeath(); break;
        case 5: GameoverLevelCommon->PhysiologyDeath(); break;
        default: return;
        }
    }
    Player->AddGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Flag.Gameover"), false));
}


