#include "MIAEnemyBase.h"
#include "Templates/SubclassOf.h"
#include "MIAAnimAIBase.h"
#include "MIAAIHumanBareHandsSet.h"
#include "MIAAbnormalState.h"
#include "MIASpawnSimple.h"
#include "MIASingletonObject.h"
#include "MIAMonsterInfomation.h"
#include "MIAEnemyAIController.h"
#include "MIADamageCauser.h"
#include "MIAGameInstance.h"
#include "MIAFlagManagerSubsystem.h"
#include "MIAPlayerBase.h"
#include "MIAAISupporterBase.h"
#include "MIAPlayerInterface.h"
#include "MIADatabaseFunctionLibrary.h"
#include "Kismet/GameplayStatics.h"
#include "Engine/World.h"
#include "LibMovement.h"
#include "MIAWallCrawlerComponent.h"
#include "MIABattleFunctionLibrary.h"
#include "MIADamageTypeBase.h"
#include "MIADamageType_Normal.h"
#include "MIADamageType_BluePoison.h"
#include "MIADamageType_RedPoison.h"
#include "MIADamageType_TamaPoison.h"
#include "MIADamageType_Numbness.h"
#include "MIADamageType_ArmInjury.h"
#include "MIADamageType_FootInjury.h"
#include "Components/PrimitiveComponent.h"
#include "MIASpawnBase.h"

AMIAEnemyBase::AMIAEnemyBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->DamageAsset.AddDefaulted(3);
    this->bIsEnemy = true;
    this->DeadAsset = NULL;
    this->NumbnessDeadAsset = NULL;
    this->DeadAssetQTE = NULL;
    this->EnemySoundAsset = NULL;
    this->DamageFromPickel = NULL;
    this->DamageFromMachete = NULL;
    this->DamageFromGun = NULL;
    this->DamageFromBow = NULL;
    this->DamageFromReg = NULL;
    this->BloodyEffectParticle = NULL;
    this->EnemyId = 1010;
    this->PlateOffsetZ = 0.00f;
    this->SpawnCheckRadius = 100.00f;
    this->Rank = EMonsterRank::MR_Enemy;
    this->bEnableGauge = false;
    this->bInitializedHPGauge = false;
    this->bEndOfDeath = false;
    this->bKilledByPlayer = false;
    this->KilledWeapon = EWeaponKind::WK_Not;
    this->KillZ = 0.00f;
    this->bNumbnessDeath = false;
    this->AttackID = 1;
    this->OwnerSpawner = NULL;
    this->TargetPointActor = NULL;
    this->EnemyController = NULL;
}

void AMIAEnemyBase::SuccessQTE() {
    const auto* Spawner = Cast<AMIASpawnSimple>(OwnerSpawner);
    if (!Spawner) return;
    if (!Spawner->QTE_DeathMotion && Spawner->GetSpawnedNum() < 1) {
        DeadAsset = nullptr;
    } else if (DeadAssetQTE) {
        DeadAsset = DeadAssetQTE;
    }
}

int32 AMIAEnemyBase::SubclassToEnemyID(const TSubclassOf<AMIAEnemyBase> SubClass) {
    if (!SubClass) return 0;
    return FCString::Atoi(*SubClass->GetName().Left(7).Mid(3));
}

void AMIAEnemyBase::SetSneakingMarkUpdate(bool bIsUpdate) {
    bUpdateSneakingMark = bIsUpdate;
}

void AMIAEnemyBase::SetPenddingKill(bool flag) {
    bPenddingKill = flag;
    if (!flag && CurrentHealth <= 1.f) {
        SetHealth(0.f);
        OnShowGauge(false);
        OnDeaded();
    }
}

UAudioComponent* AMIAEnemyBase::PlayEnemySe(EEnemySeKind Kind, int32 ID) {
    auto* Singleton = UMIASingletonObject::GetInstance();
    return Singleton ? Singleton->PlayEnemySe(this, EnemySoundAsset, static_cast<int32>(Kind), ID) : nullptr;
}






void AMIAEnemyBase::OnPreDisappear() {
    OnPreDisappearDelegate.Broadcast();
    OnPreDisappearDelegate.Clear();
}





void AMIAEnemyBase::OnHitCollisionOverlap(UPrimitiveComponent* OverlappedComp, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
    if (!IsValid(OtherActor) || OtherActor == this || !OtherComp || GetIsDead()) return;
    float Damage = 0.f;
    TSubclassOf<UMIADamageTypeBase> Type;
    GetCalcedAttackValue(OtherActor, Damage, Type);
    const FHitResult Hit = bFromSweep ? SweepResult : FHitResult(OtherActor, OtherComp, OtherActor->GetActorLocation(), -GetActorForwardVector());
    if (Damage > 0.f) EventSendDamage(OtherActor, Damage, (OtherActor->GetActorLocation()-GetActorLocation()).GetSafeNormal(), Hit, Type);
}



void AMIAEnemyBase::LotteryMaterials(TArray<int32>& Materials) {
    Materials.Reset();
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(EnemyId);
    for (int32 I = 0; I < Row.Materials.Num() && Row.MaterialDropRates.IsValidIndex(I); ++I) {
        if (Row.Materials[I] && FMath::RandRange(0,99) < Row.MaterialDropRates[I]) Materials.Add(Row.Materials[I]);
    }
}

void AMIAEnemyBase::KillEnemy_Implementation() {
    if (OwnerSpawner) {
        OwnerSpawner->KillEnemy(this);
    }
    bEndOfDeath = true;
}

bool AMIAEnemyBase::IsTerritoryInside(float Offset) const {
    if (!EnemyController) return false;
    if (const auto* Crawler = FindComponentByClass<UMIAWallCrawlerComponent>()) {
        return Crawler->IsInWallTerritory();
    }
    return EnemyController->IsTerritoryInside(GetActorLocation(), Offset);
}

bool AMIAEnemyBase::IsTaking() {
    return TakingWait > 0.f && bHasDismantlingDrops;
}

bool AMIAEnemyBase::IsSneaking(const AMIACharacterBase* TargetActor) const {
    if (!IsValid(TargetActor)) return false;
    const auto Has = [TargetActor](const TCHAR* Name) {
        return TargetActor->HasGameplayTag(FGameplayTag::RequestGameplayTag(FName(Name), false));
    };
    if (!Has(TEXT("Actor.Character.Seeker"))) return false;
    if (SneakingParam.bSmokeCandle && Has(TEXT("Event.Overlap.Gimmick.SmokeCandle"))) return true;
    if (!SneakingParam.bCrouching || (!Has(TEXT("State.Crouching")) && !Has(TEXT("Flag.Player.MiddleWaist.InMotion")))) {
        return false;
    }
    return true;
}

bool AMIAEnemyBase::IsSignOfPlayer() const {
    return OwnerSpawner && OwnerSpawner->HasPlayerSign();
}

bool AMIAEnemyBase::IsPlayQTE(AMIASpawnSimple*& Spawner, AActor*& CameraActor) {
    if (!bKilledByPlayer || !OwnerSpawner) {
        return false;
    }
    Spawner = Cast<AMIASpawnSimple>(OwnerSpawner);
    if (!Spawner || !Spawner->QTE_PlayLocation) {
        return false;
    }
    TArray<AActor*> Cameras;
    UGameplayStatics::GetAllActorsWithTag(this, TEXT("SequenceCameraRoot"), Cameras);
    CameraActor = Cameras.Num() ? Cameras[0] : nullptr;
    return true;
}

float AMIAEnemyBase::GetTakingWait() {
    return TakingWait;
}

UAnimMontage* AMIAEnemyBase::GetDeadMontage() {
    const int32 Numbness = 1 << static_cast<int32>(EAbnormalState::AS_Numbness);
    return NumbnessDeadAsset && AbnormalState && (AbnormalState->GetAbnormalStateBitMask() & Numbness)
        ? NumbnessDeadAsset : DeadAsset;
}

TSubclassOf<UMIADamageTypeBase> AMIAEnemyBase::GetDamageType(int32 InAttackID, const AActor* Target) {
    FMIAMonsterAttackInfomation Info;
    if (GetAttackInfo(InAttackID, Info)) {
        if (FMath::RandRange(0,99) < Info.OccurAbnormal) {
            switch (Info.AbnormalState) {
            case EMonsAbnormalState::MAS_BluePoison: return UMIADamageType_BluePoison::StaticClass();
            case EMonsAbnormalState::MAS_RedPoison: return UMIADamageType_RedPoison::StaticClass();
            case EMonsAbnormalState::MAS_TamaPoison: return UMIADamageType_TamaPoison::StaticClass();
            case EMonsAbnormalState::MAS_Numbness: return UMIADamageType_Numbness::StaticClass();
            default: break;
            }
        }
        if (FMath::RandRange(0,99) < Info.FractureProbability) {
            if (Info.FractureSite == EMonsFractureSite::MFS_Arm) return UMIADamageType_ArmInjury::StaticClass();
            if (Info.FractureSite == EMonsFractureSite::MFS_Leg) return UMIADamageType_FootInjury::StaticClass();
        }
    }
    return UMIADamageType_Normal::StaticClass();
}

void AMIAEnemyBase::GetCalcedAttackValue(const AActor* Target, float& DamageValue, TSubclassOf<UMIADamageTypeBase>& DamageType) {
    DamageValue = UMIABattleFunctionLibrary::CalcDamageFromEnemy(this,Target);
    DamageType = GetDamageType(AttackID,Target);
}

float AMIAEnemyBase::GetAttackValue(int32 InAttackID) const {
    FMIAMonsterAttackInfomation Attack;
    return GetAttackInfo(InAttackID, Attack) ? Attack.AttackPower : 0.f;
}

bool AMIAEnemyBase::GetAttackInfo(int32 InAttackID, FMIAMonsterAttackInfomation& OutAttackInfo) const {
    if (InAttackID < 1 || InAttackID > 8 || !AttackInfoBySlot.IsValidIndex(InAttackID - 1)) return false;
    OutAttackInfo = AttackInfoBySlot[InAttackID - 1];
    return true;
}

void AMIAEnemyBase::FailedQTE(const float RecoveryAmount) {
    SetHealth(RecoveryAmount * MaximumHealth);
    RemoveGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Death"), false));
    RemoveGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Damage"), false));
    RemoveGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.PausedAI"), false));
    SetDisable(false);
    RestartAI();
    OnShowGauge(true);
    OnUpdateGauge(true);
    bKilledByPlayer = false;
}


bool AMIAEnemyBase::CheckSneaking(const AMIACharacterBase* TargetActor) const {
    if (!IsValid(TargetActor)) return false;
    const auto Has = [TargetActor](const TCHAR* Name) {
        return TargetActor->HasGameplayTag(FGameplayTag::RequestGameplayTag(FName(Name), false));
    };
    if (!Has(TEXT("Actor.Character.Seeker"))) return false;
    if (SneakingParam.bSmokeCandle && Has(TEXT("Event.Overlap.Gimmick.SmokeCandle"))) return true;
    if (!SneakingParam.bCrouching || (!Has(TEXT("State.Crouching")) && !Has(TEXT("Flag.Player.MiddleWaist.InMotion")))) {
        return false;
    }
    if (Has(TEXT("Actor.Character.Seeker.Supporter"))) return true;
    const float Distance = ULibMovement::GetDistanceToTarget(this, TargetActor, false, true, SneakingParam.CrouchingInvalidOffset);
    return Distance > SneakingParam.CrouchingInvalidRadius;
}


namespace {
const AActor* ResolveDamageSource(const AActor* Source) {
    if (!Source) return nullptr;
    const AActor* Candidate = Source;
    if (const auto* Hit = Cast<AMIADamageCauser>(Source)) {
        Candidate = Hit->Causer ? Hit->Causer : Source->GetInstigator();
        if (!Candidate) return Source->GetOwner();
    }
    if (Candidate->IsA<AMIACharacterBase>()) return Candidate;
    const AActor* Owner = Candidate->GetOwner();
    if (!Owner) return Candidate;
    if (Owner->IsA<AMIACharacterBase>()) return Owner;
    return Owner->GetOwner() ? Owner->GetOwner() : Owner;
}

EWeaponKind DamageWeapon(const AMIADamageCauser* Hit, const AActor* Attacker, AMIAPlayerBase* Player) {
    if (Hit) return Hit->AttackResult.WeaponKind;
    if (Attacker && Attacker == Player) {
        FMIAItem Item, Setting;
        IMIAPlayerInterface::Execute_GetSelectItem(Player, Item, Setting);
        return Item.ID > 0 ? UMIADatabaseFunctionLibrary::GetItemWeaponKind(Item.ID) : EWeaponKind::WK_Not;
    }
    if (const auto* Supporter = Cast<AMIAAISupporterBase>(Attacker)) {
        return Supporter->GetEquippedWeaponKind();
    }
    return EWeaponKind::WK_Not;
}
}

void AMIAEnemyBase::CalcDamage(EMIADamageResultEnum& OutPin, float damageAmount, TSubclassOf<UDamageType> DamageTypeClass, const AActor* DamageCauser) {
    OutPin = EMIADamageResultEnum::NoDamaged;
    AMIAPlayerBase* Player = GetWorld() ? Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(this, 0)) : nullptr;
    const AActor* Attacker = ResolveDamageSource(DamageCauser);
    const bool bPlayerHit = Player && Attacker == Player;
    if (bPlayerHit) {
        if (auto* Instance = UMIAGameInstance::GetGameInstance()) {
            if (auto* Flags = Instance->GetSubsystem<UMIAFlagManagerSubsystem>()) {
                if (!Flags->IsEncountedMonster(EnemyId)) Flags->SetEncounteMonster(EnemyId);
            }
        }
    }

    const auto* Hit = Cast<AMIADamageCauser>(DamageCauser);
    const EWeaponKind Weapon = DamageWeapon(Hit, Attacker, Player);
    const bool bMelee = Weapon == EWeaponKind::WK_Pickel || Weapon == EWeaponKind::WK_Machete;
    const bool bRanged = Weapon == EWeaponKind::WK_Bow || Weapon == EWeaponKind::WK_Gun || Weapon == EWeaponKind::WK_Throwing;
    const auto Tag = [](const TCHAR* Name) { return FGameplayTag::RequestGameplayTag(FName(Name), false); };
    const auto Death = Tag(TEXT("State.Death"));
    const auto Damage = Tag(TEXT("State.Damage"));
    const auto Guard = Tag(TEXT("State.Guard"));
    const auto Invincible = Tag(TEXT("State.Invincible"));

    // Sound is decided before the immunity check. The local tag set and combined tag set are distinct.
    if (auto* Singleton = UMIASingletonObject::GetInstance()) {
        if (EnemyId == 1650 && HasGameplayTag(Guard)) {
            Singleton->PlayEnemySe(this, EnemySoundAsset, 4, 3);
        } else if (!HasGameplayTag(Death) && (!HasGameplayTag(Damage) || bMelee || bRanged)) {
            USoundCue* Cue = DamageFromBow;
            switch (Weapon) {
            case EWeaponKind::WK_Pickel: Cue = DamageFromPickel; break;
            case EWeaponKind::WK_Gun: Cue = DamageFromGun; break;
            case EWeaponKind::WK_Machete: Cue = DamageFromMachete; break;
            case EWeaponKind::WK_FireCannon: Cue = DamageFromReg; break;
            default: break;
            }
            Singleton->PlayEnemySe(this, Cue, DamageAnimIndex, 0);
        }
    }

    FGameplayTagContainer Blocked;
    Blocked.AddTag(Death);
    Blocked.AddTag(Tag(TEXT("State.Sleeping")));
    Blocked.AddTag(Guard);
    if (!bMelee && !bRanged) Blocked.AddTag(Damage);
    if (HasAnyMatchingGameplayTags(Blocked)) return;

    if (AbnormalState && Hit) {
        const auto& Attack = Hit->AttackResult;
        auto Apply = [this](EAbnormalState State, int32 TimerIndex) {
            if (AbnormalStateEffectTimes.IsValidIndex(TimerIndex)) {
                AbnormalState->SetAbnormalState(State, AbnormalStateEffectTimes[TimerIndex]);
            }
        };
        if (Attack.bRedPoison) Apply(EAbnormalState::AS_RedPoison, 0);
        if (Attack.bBluePoison) Apply(EAbnormalState::AS_BluePoison, 1);
        if (Attack.bNumbness) {
            if (NumbnessAsset) Apply(EAbnormalState::AS_Numbness, 2);
            if (bNumbnessDeath) SetHealth(0.f);
        }
        if (Attack.bRedPoison || Attack.bBluePoison || (Attack.bNumbness && NumbnessAsset)) {
            RemoveGameplayTag(Invincible);
        }
    }

    // Species 1170 skips ordinary HP subtraction. Pending kills retain at least one HP.
    if (EnemyId != 1170) SetHealth(CurrentHealth - damageAmount);
    if (GetIsDead() && bPlayerHit) {
        bKilledByPlayer = true;
        KilledWeapon = Weapon;
    }
    if (bPenddingKill) return;

    if (GetIsDead()) {
        OnShowGauge(false);
        OutPin = EMIADamageResultEnum::Deaded;
    } else {
        // These flags suppress a hit reaction after damage is applied.
        if (HasMatchingGameplayTag(Invincible) || HasMatchingGameplayTag(Tag(TEXT("Flag.Seeker.Invincible")))) return;
        AddGameplayTag(Damage);
        AddGameplayTag(Tag(TEXT("State.PausedAI")));
        AddGameplayTag(Tag(TEXT("State.Attacked")));
        OutPin = EMIADamageResultEnum::Damaged;
    }
    if (bMelee) AddGameplayTag(Tag(TEXT("Event.Damage")));
}

void AMIAEnemyBase::BeginPlay() {
    EnemyController = Cast<AMIAEnemyAIController>(GetController());
    if (EnemyController && OwnerSpawner) {
        EnemyController->SetTerritoryExtent(OwnerSpawner->TerritoryRadius, OwnerSpawner->TerritoryHeight);
        EnemyController->SetTerritoryLocation(OwnerSpawner->GetActorLocation());
    }
    const int32 Status = OwnerSpawner && OwnerSpawner->StatusID > 0 ? OwnerSpawner->StatusID : EnemyId;
    const UDataTable* Table = LoadObject<UDataTable>(nullptr,
        TEXT("/Game/MadeInAbyss/Core/Database/DT_MonsterInfomation.DT_MonsterInfomation"));
    const FName Key(*FString::Printf(TEXT("Mons_%04d"), Status));
    const auto* Row = Table ? Table->FindRow<FMIAMonsterInfomation>(Key, TEXT("Enemy status"), false) : nullptr;
    if (Row) {
        CurrentHealth = MaximumHealth = Row->PhysicalStrength;
        Rank = Row->Rank;
        AttackInfoBySlot = Row->AttackInfomations;
        bEnableGauge = !bSpawnSequence && (Rank == EMonsterRank::MR_MediumBoss || Rank == EMonsterRank::MR_Boss);
        if (const auto* Singleton = UMIASingletonObject::GetInstance()) {
            bEnableGauge |= Singleton->DebugFlag.bShowEnemyName;
        }
        AbnormalStateEffectTimes = Row->AbnormalStateEffectTimes;
        if (AbnormalState) AbnormalState->SetEnemyResistance(Row->ResistantAbnormalStates);
        bHasDismantlingDrops = Row->Materials.Num() > 0 && Row->MaterialDropRates.Num() > 0;
    }
    Super::BeginPlay();
    if (Row && Row->DismantlingWaiting.Num() == 2) {
        TakingWait = static_cast<float>(FMath::RandRange(Row->DismantlingWaiting[0], Row->DismantlingWaiting[1]));
    }
}

void AMIAEnemyBase::RestartAI() {
    const auto* Singleton = UMIASingletonObject::GetInstance();
    if (!Singleton || !Singleton->DebugFlag.bPauseEnemyAI) {
        Super::RestartAI();
    }
}

void AMIAEnemyBase::SetHealth(float NewHealth) {
    if (bPenddingKill && NewHealth < 1.f) {
        NewHealth = 1.f;
    }
    if (NewHealth <= 0.f && SneakingParam.bShowSneakingMark) {
        OnHideSneakingMark();
    }
    Super::SetHealth(NewHealth);
}

void AMIAEnemyBase::GetDamageMontageAndSection(EMIAErrorCodeEnum& OutPin, UAnimMontage*& OutMontage, FName& OutSection) {
    if (HumanBareHandsSet) {
        Super::GetDamageMontageAndSection(OutPin, OutMontage, OutSection);
        return;
    }
    OutPin = EMIAErrorCodeEnum::Failed;
    if (RefAnimAI && RefAnimAI->bIsBind) {
        OutMontage = RefAnimAI->BindTrapType == ETrapType::DrillBambooShoot ? BindDamageAsset : TrapDamageAsset;
    } else if (EnemyId == 1110) {
        // This species uses the selected slot directly, even if the first one is empty.
        if (!DamageAsset.IsValidIndex(DamageAnimIndex)) return;
        OutMontage = DamageAsset[DamageAnimIndex];
    } else {
        if (!DamageAsset.Num() || !DamageAsset[0]) return;
        for (int32 Index = FMath::Min(DamageAnimIndex, DamageAsset.Num() - 1); Index >= 0; --Index) {
            if (DamageAsset[Index]) {
                OutMontage = DamageAsset[Index];
                break;
            }
        }
    }
    OutSection = FName(*FString::Printf(TEXT("Damage%d"), DamageSectionIndex));
    OutPin = EMIAErrorCodeEnum::Succsess;
}
