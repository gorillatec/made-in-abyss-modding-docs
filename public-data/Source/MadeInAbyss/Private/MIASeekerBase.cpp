#include "MIASeekerBase.h"
#include "USoundVowelComponent.h"
#include "MIABloodyExpressionComponent.h"
#include "MIAFacialManagerComponent.h"
#include "MIAHoldingItemManagerComponent.h"
#include "MIAModularCharacterComponent.h"
#include "MIAWaterSurfaceEffectComponent.h"
#include "MIAHoldingItemBase.h"
#include "MIASeekerDamageReactInfoSet.h"
#include "MIASeekerDyingAndDeathInfoSet.h"
#include "MIASeekerComboInfoSet.h"
#include "MIASeekerMeleeAttackInfoSet.h"
#include "MIASeekerLayeredBlendInfoSet.h"
#include "MIASeekerMeleeAttackMontageInfoSet.h"
#include "MIAHoldingItemInfoSet.h"
#include "MIAAnimSeekerInterface.h"
#include "MIAAnimInstanceBase.h"
#include "MIASeekerJumpInfoSet.h"
#include "MIASeekerEvadeInfoSet.h"
#include "MIAPlayerBase.h"
#include "GameFramework/CharacterMovementComponent.h"

namespace MIASeekerLookup {
    template <typename Row>
    static const Row* FindParent(const TMap<FGameplayTag, Row>& Rows, FGameplayTag Key) {
        for (;;) {
            if (const Row* Match = Rows.Find(Key)) return Match;
            if (!Key.IsValid()) return nullptr;
            Key = Key.RequestDirectParent();
            if (!Key.IsValid()) return nullptr;
        }
    }

    template <typename Row>
    static const Row* FindMapped(const TMap<FGameplayTag, Row>& Rows,
        const TMap<FGameplayTag, FMIASeekerSimilarInfo>& Aliases, FGameplayTag Key) {
        const auto* Alias = FindParent(Aliases, Key);
        return FindParent(Rows, Alias ? Alias->SimilarTag : Key);
    }
}

AMIASeekerBase::AMIASeekerBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->DamageReactRateThresholdSmall = 0.30f;
    this->DamageReactRateThresholdMidium = 0.70f;
    this->DamageKnockbackSmall = 1000.00f;
    this->DamageKnockbackMidium = 2000.00f;
    this->DamageKnockbackLarge = 4000.00f;
    this->MovementParamSet = NULL;
    this->MeleeAttackInfoSet = NULL;
    this->MeleeAttackMontageInfoSet = NULL;
    this->RangedAttackInfoSet = NULL;
    this->ComboInfoSet = NULL;
    this->DamageReactInfoSet = NULL;
    this->DyingAndDeathInfoSet = NULL;
    this->EvadeInfoSet = NULL;
    this->LayeredBlendInfoSet = NULL;
    this->JumpInfoSet = NULL;
    this->LockOnInfoSet = NULL;
    this->MiddleWaistInfoSet = NULL;
    this->bFullCharged = false;
    this->bEquippingBackpack = false;
    this->HoldingItemManagerComponent = CreateDefaultSubobject<UMIAHoldingItemManagerComponent>(TEXT("HoldingItemManagerComponent"));
    this->ModularCharacterComponent = CreateDefaultSubobject<UMIAModularCharacterComponent>(TEXT("ModularCharacterComponent"));
    this->FacialManagerComponent = CreateDefaultSubobject<UMIAFacialManagerComponent>(TEXT("FacialManagerComponent"));
    this->WaterSurfaceEffectComponent = CreateDefaultSubobject<UMIAWaterSurfaceEffectComponent>(TEXT("WaterSurfaceEffectComponent"));
    this->BloodyExpressionComponent = CreateDefaultSubobject<UMIABloodyExpressionComponent>(TEXT("BloodyExpressionComponent"));
    this->USoundVowelComponent = CreateDefaultSubobject<UUSoundVowelComponent>(TEXT("USoundVowelComponent"));
    this->KnockbackLaunchPower = 400.00f;
    this->bIgnoreKnockback = false;
    this->NearDeathRate = 0.30f;
    this->CurrentFallDamageType = EMIASeekerFallDamageType::None;
    this->BindTimeByFootholdTrap = 5.00f;
    this->BindTimeBySpidersThreadTrap = 4.00f;
    this->BloodSplashEffectNumMax = 3;
    this->NearDeathEffectDurationTime = 30.00f;
    this->DetrimentalEffectDamageLimitScale = 0.10f;
    this->SettingInfoSet = NULL;
}

void AMIASeekerBase::UpdateJumpStatus() {
    SelectedJump.Reset();
    if (!JumpInfoSet) return;
    const auto* Row = MIASeekerLookup::FindMapped(JumpInfoSet->Infos, JumpInfoSet->SimilarInfos, CurrentLoadoutTag());
    if (!Row) return;
    const auto& Choices = Row->Normal;
    SelectedJump = Choices.VerticalJump;
    const auto* Player = Cast<AMIAPlayerBase>(this);
    if (!Player || HasMatchingGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Action.JumpDodge"), false))) return;
    const bool bMoving = Player->GetLastInputMoveVector().SizeSquared() > 0.1f ||
        HasMatchingGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Interacting.Gimmick"), false));
    if (HasMatchingGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Flag.LockOn"), false))) {
        const FVector2D Axis = Player->InputMoveAxis.GetSafeNormal();
        if (!bMoving || Axis.Y < -0.70710678f) SelectedJump = Choices.LockOnBackJump;
        else if (Axis.Y > 0.70710678f) SelectedJump = Choices.LockOnForwardJump;
        else if (Axis.X > 0.70710678f) SelectedJump = Choices.LockOnRightJump;
        else SelectedJump = Choices.LockOnLeftJump;
    } else if (bMoving) {
        SelectedJump = Choices.LongJump;
    }
}

void AMIASeekerBase::UpdateFallDamageType() {
}

void AMIASeekerBase::StopLayeredBlendMontage(EMIASeekerLayeredBlendType BlendType) {
    if (RefAnimInstance && RefAnimInstance->GetClass()->ImplementsInterface(UMIAAnimSeekerInterface::StaticClass())) {
        IMIAAnimSeekerInterface::Execute_StopLayeredBlendMontage(RefAnimInstance, BlendType);
    }
}

void AMIASeekerBase::SetFallDamageType(EMIASeekerFallDamageType Type) {
}

void AMIASeekerBase::SetCurrentDamageReactType(EMIADamageReactType Type) {
    DamageReactType = Type;
}

bool AMIASeekerBase::RemoveGameplayTagWithNotifyToAnimBP(FGameplayTag Tag) {
    if (!HasMatchingGameplayTag(Tag)) return false;
    RemoveGameplayTag(Tag);
    FGameplayTagContainer Current;
    GetOwnedGameplayTags(Current);
    OnStateEndDelegate.Broadcast(Current, FGameplayTagContainer(Tag));
    return true;
}

void AMIASeekerBase::OnStateAiming_Start() {
    const FGameplayTag Key = CurrentLoadoutTag();
    const auto* Row = AimAnims.Find(Key);
    if (!Row) return;
    AimingLoadouts.Add(Key);
    if (Row->BlendSpace && RefAnimInstance && RefAnimInstance->GetClass()->ImplementsInterface(UMIAAnimSeekerInterface::StaticClass())) {
        IMIAAnimSeekerInterface::Execute_SetAimOffset(RefAnimInstance, Row->BlendSpace);
    }
}

void AMIASeekerBase::OnStateAiming_End() {
    if (AimingLoadouts.Num()) AimingLoadouts.RemoveAt(0);
    if (!AimingLoadouts.Num()) return;
    const auto* Row = AimAnims.Find(AimingLoadouts.Last());
    if (Row && Row->BlendSpace && RefAnimInstance && RefAnimInstance->GetClass()->ImplementsInterface(UMIAAnimSeekerInterface::StaticClass())) {
        IMIAAnimSeekerInterface::Execute_SetAimOffset(RefAnimInstance, Row->BlendSpace);
    }
}

void AMIASeekerBase::OnJumpStart() {
}

void AMIASeekerBase::OnJumpEnd() {
}

void AMIASeekerBase::OnComboStart(EMIAComboAttackType attackType) {
    if (attackType == EMIAComboAttackType::Charge) NextComboIndex = 0;
    CurrentComboIndex = NextComboIndex - 1;
    ComboHitIndex = INDEX_NONE;
    CurrentCombo.Reset();
    ActiveAttack.Reset();
    if (ComboInfoSet && MeleeAttackInfoSet) {
        const auto* Combo = ComboInfoSet->Infos.Find(CurrentLoadoutTag());
        CurrentComboIndex = INDEX_NONE;
        if (Combo) {
            CurrentCombo = *Combo;
            if (const auto* Attack = FindComboRow(*Combo, NextComboIndex, attackType)) {
                ActiveAttack = *Attack;
                CurrentComboIndex = NextComboIndex;
                ComboAttackType = attackType;
            }
        }
    }
    OnComboStartDelegate.Broadcast(attackType);
    EnableFootIK(false);
}

void AMIASeekerBase::OnComboMotionPlayStart() {
    OnComboMotionPlayStartDelegate.Broadcast();
}

void AMIASeekerBase::OnComboMotionPlayEnd() {
    OnComboMotionPlayEndDelegate.Broadcast();
}

void AMIASeekerBase::OnComboEnd(bool bEnableFootIK) {
    CurrentCombo.Reset();
    ActiveAttack.Reset();
    CurrentComboIndex = ComboHitIndex = INDEX_NONE;
    CurrentComboTarget.Reset();
    if (bEnableFootIK) EnableFootIK(true);
    OnComboEndDelegate.Broadcast();
}

void AMIASeekerBase::OnChangedWeight() {
}

bool AMIASeekerBase::IsValidCurrentCombo() const {
    return ActiveAttack.IsSet();
}

bool AMIASeekerBase::IsOnFloor() const {
    const auto* Move = GetCharacterMovement();
    if (!Move) return false;
    FFindFloorResult FloorResult;
    Move->FindFloor(GetActorLocation(), FloorResult, false, nullptr);
    return FloorResult.bWalkableFloor;
}

bool AMIASeekerBase::IsNearDeath() const {
    return GetHealth() <= GetMaxHealth() * NearDeathRate;
}

bool AMIASeekerBase::IsExistNextCombo() const {
    return CurrentCombo.IsSet() && FindComboRow(CurrentCombo.GetValue(), CurrentComboIndex + 1, EMIAComboAttackType::Normal) != nullptr;
}

bool AMIASeekerBase::IsCurrentComboHit() const {
    return ComboHitIndex >= 0 && CurrentComboIndex == ComboHitIndex;
}

bool AMIASeekerBase::IsComboEnd() const {
    return !CurrentCombo.IsSet();
}

FMIASeekerAttackParam AMIASeekerBase::GetNextMeleeAttackParam() {
    if (CurrentCombo.IsSet() && MeleeAttackInfoSet) {
        const auto* Row = FindComboRow(CurrentCombo.GetValue(), CurrentComboIndex, EMIAComboAttackType::Normal);
        if (Row) {
            if (RemainingBloodSplashes > 0) --RemainingBloodSplashes;
            if (ComboInfoSet) return Row->Param;
        }
    }
    if (ComboInfoSet && MeleeAttackInfoSet) {
        const auto* Combo = ComboInfoSet->Infos.Find(CurrentLoadoutTag());
        if (Combo) {
            if (const auto* Initial = FindComboRow(*Combo, 0, EMIAComboAttackType::Normal)) return Initial->Param;
        }
    }
    return FMIASeekerAttackParam{};
}

FMIASeekerLoadedLayeredBlend AMIASeekerBase::GetLoadedLayeredBlend_Implementation(const FGameplayTag& ItemTag) {
    const auto Empty = FGameplayTag::RequestGameplayTag(TEXT("Item.Weapon.Empty"), false);
    auto Key = ItemTag;
    if (Key == Empty) {
        for (auto Name : {TEXT("Flag.Player.Stamina.Penalty"), TEXT("DetrimentalEffect.Player.Cold"), TEXT("DetrimentalEffect.Player.Hot"), TEXT("DetrimentalEffect.Player.Fatigue")}) {
            const auto Effect = FGameplayTag::RequestGameplayTag(Name, false);
            if (Effect.IsValid() && HasGameplayTag(Effect)) { Key = Effect; break; }
        }
    }
    const auto& Loaded = LoadedLayeredBlendInfo.LoadedLayeredBlend;
    if (const auto* Match = Loaded.Find(Key)) return *Match;
    if (const auto* Fallback = Loaded.Find(Empty)) return *Fallback;
    return FMIASeekerLoadedLayeredBlend();
}

UAnimMontage* AMIASeekerBase::GetEvadeMontage(EMIAEvadeType evadeType, bool IsInAir) const {
    if (!EvadeInfoSet) return nullptr;
    FGameplayTag ItemKey = CurrentLoadoutTag();
    const FGameplayTag Arm = FGameplayTag::RequestGameplayTag(TEXT("DetrimentalEffect.Player.Injured.Arm"), false);
    const FGameplayTag Leg = FGameplayTag::RequestGameplayTag(TEXT("DetrimentalEffect.Player.Injured.Leg"), false);
    if (HasMatchingGameplayTag(Arm)) ItemKey = Arm;
    else if (HasMatchingGameplayTag(Leg)) ItemKey = Leg;
    const auto* Row = MIASeekerLookup::FindMapped(EvadeInfoSet->Infos, EvadeInfoSet->SimilarInfos, ItemKey);
    if (!Row) {
        Row = MIASeekerLookup::FindMapped(EvadeInfoSet->Infos, EvadeInfoSet->SimilarInfos,
            FGameplayTag::RequestGameplayTag(TEXT("Item.Weapon.Empty"), false));
    }
    if (!Row) return nullptr;
    const auto& Evade = IsInAir ? Row->Air : Row->Land;
    switch (evadeType) {
    case EMIAEvadeType::Forward: return Evade.MontageForward;
    case EMIAEvadeType::Back: return Evade.MontageBack;
    case EMIAEvadeType::Left: return Evade.MontageLeft;
    case EMIAEvadeType::Right: return Evade.MontageRight;
    default: return nullptr;
    }
}

UAnimMontage* AMIASeekerBase::GetDyingAndDeathMontage(EMIASeekerDyingAndDeathType Type) const {
    if (!DyingAndDeathInfoSet) return nullptr;
    const auto* Row = DyingAndDeathInfoSet->Infos.Find(GetCurrentHoldingItemTag());
    if (!Row) return nullptr;
    switch (Type) {
    case EMIASeekerDyingAndDeathType::KnockdownLoop: return Row->Normal.MontageKnockdownLoop;
    case EMIASeekerDyingAndDeathType::KnockdownToStandup: return Row->Normal.MontageKnockdownToStandup;
    case EMIASeekerDyingAndDeathType::KnockdownToDead: return Row->Normal.MontageKnockdownToDead;
    case EMIASeekerDyingAndDeathType::StandingToDead: return Row->Normal.MontageStandingToDead;
    default: return nullptr;
    }
}

FMIASeekerMeleeAttackInfo AMIASeekerBase::GetCurrentMeleeAttackInfo(EMIAComboAttackType firstAttackType) const {
    if (!ComboInfoSet || !MeleeAttackInfoSet) return FMIASeekerMeleeAttackInfo();
    if (ActiveAttack.IsSet() && CurrentComboIndex != INDEX_NONE) return ActiveAttack.GetValue();
    const auto* Combo = ComboInfoSet->Infos.Find(CurrentLoadoutTag());
    if (Combo) {
        if (const auto* Row = FindComboRow(*Combo, 0, firstAttackType)) return *Row;
    }
    return FMIASeekerMeleeAttackInfo();
}

FMIASeekerLockOnMoveStatus AMIASeekerBase::GetCurrentLockOnMoveStatus() const {
    return FMIASeekerLockOnMoveStatus{};
}

FMIASeekerLoadedLayeredBlend AMIASeekerBase::GetCurrentLoadedLayeredBlend_Implementation() {
    return GetLoadedLayeredBlend_Implementation(CurrentLoadoutTag());
}

UAnimMontage* AMIASeekerBase::GetCurrentJumpMontage(EMIASeekerJumpStateType jumpStateType) {
    if (!SelectedJump.IsSet()) UpdateJumpStatus();
    if (jumpStateType == EMIASeekerJumpStateType::FatalLoop || jumpStateType == EMIASeekerJumpStateType::FatalEnd) {
        if (!JumpInfoSet) return nullptr;
        const auto* Row = MIASeekerLookup::FindMapped(JumpInfoSet->Infos, JumpInfoSet->SimilarInfos, CurrentLoadoutTag());
        if (!Row) return nullptr;
        return jumpStateType == EMIASeekerJumpStateType::FatalLoop ? Row->FatalLoopMontage : Row->FatalEndMontage;
    }
    if (!SelectedJump.IsSet()) return nullptr;
    switch (jumpStateType) {
    case EMIASeekerJumpStateType::Start: return SelectedJump->StartMontage;
    case EMIASeekerJumpStateType::Loop: return SelectedJump->LoopMontage;
    case EMIASeekerJumpStateType::End: return SelectedJump->EndMontage;
    case EMIASeekerJumpStateType::StartFromStagger: return SelectedJump->StartFromStaggerMontage;
    default: return nullptr;
    }
}

FGameplayTag AMIASeekerBase::GetCurrentHoldingItemTag() const {
    auto* Held = HoldingItemManagerComponent ? HoldingItemManagerComponent->CurrentHoldingItem : nullptr;
    return Held ? Held->GetItemTag() : FGameplayTag();
}

FMIAHoldingItemProjectileInfo AMIASeekerBase::GetCurrentHoldingItemProjectileInfo() const {
    const auto* HeldRow = HoldingItemManagerComponent ? HoldingItemManagerComponent->GetEquippedRow() : nullptr;
    return HeldRow ? HeldRow->ProjectileInfo : FMIAHoldingItemProjectileInfo{};
}

int32 AMIASeekerBase::GetCurrentHoldingItemId() const {
    if (!HoldingItemManagerComponent) return 0;
    if (const auto* Row = HoldingItemManagerComponent->GetEquippedRow()) return Row->ItemId;
    const auto* Held = HoldingItemManagerComponent->CurrentHoldingItem;
    return IsValid(Held) ? Held->GetItemId() : 0;
}

EMIADamageReactType AMIASeekerBase::GetCurrentDamageReactType() const {
    return DamageReactType;
}

UAnimMontage* AMIASeekerBase::GetCurrentDamageReactMontage() const {
    if (!DamageReactInfoSet) return nullptr;
    const auto* Row = DamageReactInfoSet->Infos.Find(GetCurrentHoldingItemTag());
    if (!Row) return nullptr;
    switch (GetCurrentDamageReactType()) {
    case EMIADamageReactType::SmallForward: return Row->Normal.MontageSmallForward;
    case EMIADamageReactType::SmallBack: return Row->Normal.MontageSmallBack;
    case EMIADamageReactType::SmallLeft: return Row->Normal.MontageSmallLeft;
    case EMIADamageReactType::SmallRight: return Row->Normal.MontageSmallRight;
    case EMIADamageReactType::SmallAbove: return Row->Normal.MontageSmallAbove;
    case EMIADamageReactType::SmallBelow: return Row->Normal.MontageSmallBelow;
    case EMIADamageReactType::MidiumForward: return Row->Normal.MontageMidiumForward;
    case EMIADamageReactType::MidiumBack: return Row->Normal.MontageMidiumBack;
    case EMIADamageReactType::LargeForward: return Row->Normal.MontageLargeForward;
    default: return nullptr;
    }
}

int32 AMIASeekerBase::GetCurrentComboNum() const {
    return CurrentCombo.IsSet() ? CurrentCombo->NormalCombos.Num() : 0;
}

UAnimMontage* AMIASeekerBase::GetCurrentComboMontage(FGameplayTag AttackTag) const {
    if (!MeleeAttackMontageInfoSet) return nullptr;
    if (!AttackTag.IsValid()) AttackTag = GetCurrentMeleeAttackInfo(EMIAComboAttackType::Normal).Tag;
    const auto* Set = MeleeAttackMontageInfoSet->Infos.Find(CurrentLoadoutTag());
    if (!Set) return nullptr;
    if (auto* Exact = Set->Montages.Find(AttackTag)) return *Exact;
    return AttackTag.IsValid() ? Set->Montages.FindRef(AttackTag.RequestDirectParent()) : nullptr;
}

int32 AMIASeekerBase::GetCurrentComboIndex() const {
    return CurrentComboIndex;
}

EMIAComboAttackType AMIASeekerBase::GetCurrentComboAttackType() const {
    return ComboAttackType;
}

UAnimMontage* AMIASeekerBase::GetCurrentChargeAttackMontage(bool inbFullCharged) const {
    if (!MeleeAttackMontageInfoSet) return nullptr;
    const auto* Set = MeleeAttackMontageInfoSet->Infos.Find(CurrentLoadoutTag());
    if (!Set) return nullptr;
    return inbFullCharged ? Set->FullChargedAttackMontage : Set->NormalChargeAttackMontage;
}

void AMIASeekerBase::EnableLayer(EMIASeekerLayeredBlendType BlendType, bool bEnable) {
    if (RefAnimInstance && RefAnimInstance->GetClass()->ImplementsInterface(UMIAAnimSeekerInterface::StaticClass())) {
        IMIAAnimSeekerInterface::Execute_EnableLayer(RefAnimInstance, BlendType, bEnable);
    }
}

void AMIASeekerBase::Dispatch_OnAttacked() {
    OnAttackedDelegate.Broadcast();
}

void AMIASeekerBase::DisableLayer(EMIASeekerLayeredBlendType BlendType, bool bDisable) {
}








FMIACauseOfDeath AMIASeekerBase::BP_GetCauseOfDeath() const {
    return CurrentDeathCause;
}

void AMIASeekerBase::AddGameplayTagWithNotifyToAnimBP(FGameplayTag Tag) {
    if (HasMatchingGameplayTag(Tag)) return;
    AddGameplayTag(Tag);
    FGameplayTagContainer Current;
    GetOwnedGameplayTags(Current);
    OnStateStartDelegate.Broadcast(Current, FGameplayTagContainer(Tag));
}

FGameplayTag AMIASeekerBase::CurrentLoadoutTag() const {
    if (HoldingItemManagerComponent && HoldingItemManagerComponent->GetEquippedRow()) {
        return HoldingItemManagerComponent->GetEquippedRow()->ItemTag;
    }
    const auto Held = GetCurrentHoldingItemTag();
    return Held.IsValid() ? Held : FGameplayTag::RequestGameplayTag(TEXT("Item.Weapon.Empty"), false);
}

const FMIASeekerMeleeAttackInfo* AMIASeekerBase::FindComboRow(const FMIASeekerComboInfo& Combo, int32 Stage, EMIAComboAttackType Attack) const {
    if (!MeleeAttackInfoSet || !Combo.NormalCombos.IsValidIndex(Stage)) return nullptr;
    const auto& Step = Combo.NormalCombos[Stage];
    const auto Tag = Attack == EMIAComboAttackType::Charge ? Step.TagChargeAttack : Step.TagAttack;
    if (!Tag.IsValid()) return nullptr;
    return MeleeAttackInfoSet->Infos.FindByPredicate([Tag](const FMIASeekerMeleeAttackInfo& Row) {
        return Row.Tag.MatchesTag(Tag);
    });
}
