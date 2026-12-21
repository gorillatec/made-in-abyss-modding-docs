#include "MIABattleFunctionLibrary.h"
#include "Templates/SubclassOf.h"
#include "MIADamageTypeBase.h"
#include "MIADamageType_Normal.h"
#include "MIADamageType_Critical.h"
#include "MIADamageType_Weak.h"
#include "MIADamageType_WeakCritical.h"
#include "MIADamageType_BluePoison.h"
#include "MIADamageType_RedPoison.h"
#include "MIADamageType_TamaPoison.h"
#include "MIADamageType_Numbness.h"
#include "MIAEnemyBase.h"
#include "MIAPlayerBase.h"
#include "MIACharacterStatus.h"
#include "MIAAISupporterBase.h"
#include "MIAProjectileBase.h"
#include "MIADamageCauser.h"
#include "MIAHoldingItemBase.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAHoldingItemManagerComponent.h"
#include "Components/PrimitiveComponent.h"

namespace MIAPreviewCombat {
void Calculate(FAttackResult& Out, int32 Id, const AActor* Source, const AActor* Target, const UPrimitiveComponent* Hit, float Scale) {
    Out = FAttackResult();
    const auto Weapon = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Id);
    const auto* Player = Cast<AMIAPlayerBase>(Source);
    const auto* Enemy = Cast<AMIAEnemyBase>(Target);
    const float Attack = (Weapon.Offensive + (Player && Player->StatusManager ? Player->StatusManager->Parameter.Offensive : 0.f)) * Scale;
    const float Defense = Enemy ? UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(Enemy->EnemyId).DefensePower : 0.f;
    Out.WeaponKind = UMIADatabaseFunctionLibrary::GetItemWeaponKind(Id);
    Out.bCritical = FMath::RandRange(0,99) < Weapon.OccurCritical;
    Out.bWeak = Hit && Hit->ComponentHasTag(TEXT("Weak"));
    Out.Damage = Attack > 0.f ? Attack * Attack / FMath::Max(SMALL_NUMBER, Attack + Defense) : 0.f;
    if (FMath::RandRange(0,99) < Weapon.OccurAbnormal) {
        Out.bBluePoison = Weapon.AbnormalState == EMonsAbnormalState::MAS_BluePoison;
        Out.bRedPoison = Weapon.AbnormalState == EMonsAbnormalState::MAS_RedPoison;
        Out.bTamaPoison = Weapon.AbnormalState == EMonsAbnormalState::MAS_TamaPoison;
        Out.bNumbness = Weapon.AbnormalState == EMonsAbnormalState::MAS_Numbness;
    }
}
}

UMIABattleFunctionLibrary::UMIABattleFunctionLibrary() {
}

AActor* UMIABattleFunctionLibrary::GetOwnerCauserFromDamageCauser(const AActor* DamageCauser) {
    if (!DamageCauser) return nullptr;
    auto* Wrapper = Cast<AMIADamageCauser>(DamageCauser);
    AActor* Source = Wrapper ? Wrapper->Causer : const_cast<AActor*>(DamageCauser);
    if (!Source) Source = DamageCauser->GetOwner();
    if (Source && !Source->IsA<AMIACharacterBase>() && Source->GetOwner()) return Source->GetOwner();
    return Source;
}

FMIADamageType UMIABattleFunctionLibrary::GetDamageTypeFromAttackResult(const FAttackResult& AttackResult, const TSubclassOf<UDamageType> ExtraDamageTypeClass) {
    FMIADamageType Result{};
    Result.DamageValue = AttackResult.Damage;

    // The game merges the flags of the actual class defaults, including any extra damage type.
    auto Merge = [&Result](const UClass* Type) {
        const auto* Defaults = Type ? Cast<UMIADamageTypeBase>(Type->GetDefaultObject()) : nullptr;
        if (!Defaults) {
            Defaults = GetDefault<UMIADamageType_Normal>();
        }
        Result.bDoT |= Defaults->bDoT;
        Result.bCurse |= Defaults->bCurse;
        Result.bFatigue |= Defaults->bFatigue;
        Result.bArmInjury |= Defaults->bArmInjury;
        Result.bFootInjury |= Defaults->bFootInjury;
        Result.bBluePoison |= Defaults->bBluePoison;
        Result.bRedPoison |= Defaults->bRedPoison;
        Result.bTamaPoison |= Defaults->bTamaPoison;
        Result.bNumbness |= Defaults->bNumbness;
        Result.bFall |= Defaults->bFall;
        Result.bPhysiology |= Defaults->bPhysiology;
        Result.bWeak |= Defaults->bWeak;
        Result.bCritical |= Defaults->bCritical;
        Result.bQTE |= Defaults->bQTE;
        Result.bOzenCatchPC |= Defaults->bOzenCatchPC;
        Result.bOzenThrewPC |= Defaults->bOzenThrewPC;
    };

    if (AttackResult.bWeak) {
        Merge(AttackResult.bCritical ? UMIADamageType_WeakCritical::StaticClass() : UMIADamageType_Weak::StaticClass());
    } else {
        Merge(AttackResult.bCritical ? UMIADamageType_Critical::StaticClass() : UMIADamageType_Normal::StaticClass());
    }
    if (AttackResult.bBluePoison) Merge(UMIADamageType_BluePoison::StaticClass());
    if (AttackResult.bRedPoison) Merge(UMIADamageType_RedPoison::StaticClass());
    if (AttackResult.bTamaPoison) Merge(UMIADamageType_TamaPoison::StaticClass());
    if (AttackResult.bNumbness) Merge(UMIADamageType_Numbness::StaticClass());
    Merge(ExtraDamageTypeClass.Get());
    return Result;
}

TSubclassOf<UDamageType> UMIABattleFunctionLibrary::GetDamageTypeClassFromAttackResult(const FAttackResult& AttackResult) {
    if (AttackResult.bWeak) {
        if (AttackResult.bCritical) return UMIADamageType_WeakCritical::StaticClass();
        return UMIADamageType_Weak::StaticClass();
    }
    if (AttackResult.bCritical) return UMIADamageType_Critical::StaticClass();
    return UMIADamageType_Normal::StaticClass();
}

float UMIABattleFunctionLibrary::CalcDamageFromEnemy(const AMIAEnemyBase* Attacker, const AActor* DamagedActor) {
    const auto* Player = Cast<AMIAPlayerBase>(DamagedActor);
    const auto* Supporter = Cast<AMIAAISupporterBase>(DamagedActor);
    if (!Attacker) return Player || Supporter ? 1.f : 0.f;
    const float Attack = Attacker->GetAttackValue(Attacker->AttackID);
    if (!Player && !Supporter) return Attack;
    if (Attack <= 0.f) return 0.f;
    float Defense = 0.f;
    if (Player && Player->StatusManager) {
        const auto& Stats = *Player->StatusManager;
        Defense = Stats.Parameter.Defensive;
        for (int32 Id : Stats.Attribute.EquipCostume.EquipmentParts) {
            if (Id) Defense += UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Id).Defensive;
        }
    } else if (Supporter) {
        const auto Info = UMIADatabaseFunctionLibrary::GetMIASupporterInfo(Supporter->SupporterID);
        Defense = UMIADatabaseFunctionLibrary::GetLvParameter(Info.ExplorerLevel).Defensive + Info.AdjustDefensive;
    }
    return Attack * (Attack / FMath::Max(SMALL_NUMBER, Attack + Defense));
}

void UMIABattleFunctionLibrary::CalcAttackResultFromProjectile(FAttackResult& AttackResult, const AMIAProjectileBase* Projectile, const AActor* DamagedActor, const UPrimitiveComponent* Collision, const float OffensiveScale) {
    MIAPreviewCombat::Calculate(AttackResult, Projectile ? Projectile->OwnerId : 0, Projectile ? Projectile->GetOwner() : nullptr, DamagedActor, Collision, OffensiveScale);
}

void UMIABattleFunctionLibrary::CalcAttackResultFromMeleeWeapon(FAttackResult& AttackResult, const AActor* Attacker, const AActor* Target, const UPrimitiveComponent* Collision) {
    const auto* Item = Cast<AMIAHoldingItemBase>(Attacker);
    if (!Item && Attacker) {
        const auto* Manager = Attacker->FindComponentByClass<UMIAHoldingItemManagerComponent>();
        if (Manager) Item = Manager->CurrentHoldingItem;
    }
    MIAPreviewCombat::Calculate(AttackResult, Item ? Item->GetItemId() : 0, GetOwnerCauserFromDamageCauser(Attacker), Target, Collision, 1.f);
}


