#include "MIACharacterStatus.h"
#include "MIABagInterface.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAGameInstance.h"
#include "MIABackPackComponent.h"
#include "MIAAbnormalState.h"
#include "MIAAccessoryEffect.h"
#include "MIAItemInfomation.h"
#include "MIAStatusFunctionLibrary.h"
#include "MIACharaStatusSetting.h"
#include "MIASkillFunctionLibrary.h"
#include "MIASingletonObject.h"
#include "MIAFlagManagerSubsystem.h"
#include "LibSound.h"
#include "MIAPlayerBase.h"

UMIACharacterStatus::UMIACharacterStatus() {
    this->Life = 1000.00f;
    this->bIsCalculate = true;
    this->bInitializeStatus = false;
    this->Satiety = 100.00f;
    this->Stamina = 100.00f;
    this->RisingLoadGauge = 0.00f;
    this->RisingLoadReleaseTimer = 10.00f;
    this->AccSuppRates.Init(1.f, 2);
    this->SubGaugeWorks.AddDefaulted(2);
    this->DurableRedRates.Init(1.f, 4);
}

bool UMIACharacterStatus::UseSelectWeapon() {
    return UseRingSlot(SelectedWeapon, false);
}

bool UMIACharacterStatus::UseSelectOthers() {
    return UseRingSlot(SelectedOther, false);
}

bool UMIACharacterStatus::UseSelectItem() {
    return UseRingSlot(FirstRingIndex, true);
}

bool UMIACharacterStatus::UseSelectBullet() {
    const int32 Group = AmmoGroup();
    if (Group < 0) return false;
    auto& Entries = AmmoList(Group);
    int32& Current = SettingIndices[Group];
    if (!Entries.IsValidIndex(Current)) return false;
    const auto Item = Entries[Current];
    if (Item.ID <= 0 || Item.Num <= 0 || !SpendOne(Item.ID)) return false;
    RefreshAmmo(Group);
    if (InventoryCount(Item.ID) <= 0 && Current != INDEX_NONE && !Entries.IsValidIndex(Current)) Current = Entries.Num() - 1;
    OnUpdateSelectItemDelegate.Broadcast();
    return true;
}

bool UMIACharacterStatus::UseItemByKind(const EItemKind InKind) {
    if (SelectedWeapon >= 0 && SelectedWeapon < 8 && KindMatches(SlotItem(SelectedWeapon).ID, InKind)) return UseSelectWeapon();
    if (SelectedOther >= 0 && SelectedOther < 8 && KindMatches(SlotItem(SelectedOther).ID, InKind)) return UseSelectOthers();
    auto& Slots = Attribute.EquipItem.AttachItemIds;
    for (int32 Index = 0; Index < Slots.Num(); ++Index) {
        const int32 Id = Slots[Index];
        if (!KindMatches(Id, InKind) || !SlotItem(Index).ID) continue;
        if (SpendOne(Id) && InventoryCount(Id) <= 0 && Slots.IsValidIndex(Index)) Slots[Index] = 0;
        AnnounceRingUse();
        return true;
    }
    return false;
}

bool UMIACharacterStatus::UseItemById(const int32 ItemId, bool bRuck) {
    auto& Slots = Attribute.EquipItem.AttachItemIds;
    if (!bRuck && !CanUseRingItemById(ItemId)) return false;
    if (SpendOne(ItemId) && InventoryCount(ItemId) <= 0) {
        for (int32& Slot : Slots) if (Slot == ItemId) Slot = 0;
    }
    // This entry returns true for a permitted attempt, including a non-consumable item.
    AnnounceRingUse();
    return true;
}

bool UMIACharacterStatus::UpdateSelectItemInfoWhenAdding(const int32 ItemId) {
    bool bChanged = false;
    if (SelectedWeapon >= 0 && SelectedWeapon < 8) {
        if (RingId(SelectedWeapon) == ItemId) bChanged = true;
        else if (UMIADatabaseFunctionLibrary::IsSettingItem(ItemId)) {
            const int32 Group = AmmoGroup();
            if (Group >= 0) {
                const auto& Items = AmmoList(Group);
                int32& Current = SettingIndices[Group];
                if (Items.IsValidIndex(Current) && Items[Current].ID == ItemId) {
                    RefreshAmmo(Group);
                    bChanged = true;
                } else if (Current == INDEX_NONE) {
                    const auto Kind = Group == 0 ? EItemKind::IK_Bullet : Group == 1 ? EItemKind::IK_Arrow : EItemKind::IK_FishingBait;
                    if (KindMatches(ItemId, Kind)) {
                        RefreshAmmo(Group);
                        Current = Items.Num() ? 0 : INDEX_NONE;
                        bChanged = true;
                    }
                }
            }
        }
    }
    if (SelectedOther >= 0 && SelectedOther < 8 && RingId(SelectedOther) == ItemId) bChanged = true;
    if (bChanged) OnUpdateSelectItemDelegate.Broadcast();
    return bChanged;
}

bool UMIACharacterStatus::UpdateSelectItemInfo(const int32 ItemId, const bool bUpdateEquip) {
    auto& Slots = Attribute.EquipItem.AttachItemIds;
    auto UpdateSelection = [&](int32& Active) {
        if (Active < 0 || Active >= 8 || RingId(Active) != ItemId) return false;
        if (InventoryCount(ItemId) <= 0) {
            if (bUpdateEquip && Slots.IsValidIndex(Active)) Slots[Active] = 0;
            Active = INDEX_NONE;
        }
        return true;
    };
    bool bChanged = UpdateSelection(SelectedWeapon);
    if (!bChanged && SelectedWeapon >= 0 && SelectedWeapon < 8) {
        const int32 Group = AmmoGroup();
        if (Group >= 0) {
            auto& Items = AmmoList(Group);
            int32& Current = SettingIndices[Group];
            if (Items.IsValidIndex(Current) && Items[Current].ID == ItemId) {
                bChanged = true;
                RefreshAmmo(Group);
                if (InventoryCount(ItemId) <= 0 && Current != INDEX_NONE && !Items.IsValidIndex(Current)) Current = Items.Num()-1;
            }
        }
    }
    if (UpdateSelection(SelectedOther)) bChanged = true;
    if (bChanged) OnUpdateSelectItemDelegate.Broadcast();
    else if (bUpdateEquip && InventoryCount(ItemId) <= 0) {
        for (int32& Slot : Slots) if (Slot == ItemId) Slot = 0;
    }
    return bChanged;
}

void UMIACharacterStatus::UpdateRisingLoadLocation(const FVector InLocation, const float InModifier) {
    if (!CanCalculateStatus()) return;
    if (!bLoadRulesReady) SetPreviewLoadFloor(LoadFloor);
    const float Climb = InLocation.Z - RisingLoadLocation.Z;
    if (!IsRisingLoad()) {
        if (Climb > 0.f) AscentRemainder += Climb;
        if (AscentRemainder >= 100.f && FMath::IsFinite(AscentRemainder) && LoadRule.RisingLoadGaugeMax > 0.f) {
            bool bTriggered = false;
            do {
                if (!bTriggered) {
                    RisingLoadGauge += InModifier * LoadRule.RisingLoadValue;
                    if (RisingLoadGauge >= LoadRule.RisingLoadGaugeMax) {
                        RisingLoadTimers.Add(LoadDuration);
                        RisingLoadGauge = 0.f;
                        bTriggered = true;
                    } else UpdateLoadSign(true);
                }
                // Once triggered the remaining steps carry no further side effects.
                if (bTriggered) AscentRemainder = FMath::Fmod(AscentRemainder, 100.f);
                else AscentRemainder -= 100.f;
            } while (AscentRemainder >= 100.f);
            RisingLoadReleaseTimer = ReleaseInterval;
            UpdateLoadRate();
            if (bTriggered) {
                OnTriggeredRisingLoadDelegate.Broadcast(true);
                const float Threshold = GetMaxLife() * LoadRule.LifeReductionLimiter;
                LoadLifeCost = Life <= Threshold ? 0.f : FMath::Min(Life - Threshold, LoadRule.LifeSubtraction);
                LoadSign = 0;
                OnSignOfRisingLoadDelegate.Broadcast(0);
                if (auto* Game = UMIAGameInstance::GetGameInstance()) {
                    if (auto* Flags = Game->GetSubsystem<UMIAFlagManagerSubsystem>()) Flags->TriggerRisingLoad(LoadFloor);
                }
            }
        }
        if (Climb > 0.f && LoadFloor > 0 && Attribute.RisingLoadResistances.IsValidIndex(LoadFloor-1)) {
            auto& Resistance = Attribute.RisingLoadResistances[LoadFloor-1];
            if (Resistance.Level < 10) {
                Resistance.RisingAccumulation += Climb;
                while (Resistance.RisingAccumulation >= 10000.f && Resistance.Level < 10) {
                    ++Resistance.Level;
                    Resistance.RisingAccumulation -= 10000.f;
                }
                if (Resistance.Level == 10) Resistance.RisingAccumulation = 0.f;
            }
        }
    }
    RisingLoadLocation = InLocation;
}

void UMIACharacterStatus::UpdateOrthParamater(const FMIACharacterAttribute& InAttribute) {
    Attribute = InAttribute;
    const float Previous = GetMaxLife();
    Parameter = UMIADatabaseFunctionLibrary::GetLvParameter(Attribute.ExplorerManager.Level);
    if (GetMaxLife() != Previous) OnChangedMaxLifeGaugeDelegate.Broadcast(GetMaxLife());
    Life = GetMaxLife();
    OnUpdateLifeGaugeDelegate.Broadcast(Life);
}

bool UMIACharacterStatus::UpdateEquipItemRemove(const int32 Index) {
    bool bChanged = false;
    for (int32* Selection : {&SelectedWeapon, &SelectedOther}) {
        if (*Selection == INDEX_NONE || (Index != INDEX_NONE && *Selection != Index)) continue;
        if (!RingId(*Selection)) {
            *Selection = INDEX_NONE;
            bChanged = true;
            if (Index != INDEX_NONE) break;
        }
    }
    if (bChanged) OnUpdateSelectItemDelegate.Broadcast();
    return bChanged;
}

bool UMIACharacterStatus::UpdateCarrySlot(const int32 Slot, const int32 OldSlot) {
    if (OldSlot == INDEX_NONE) {
        if (SelectedWeapon == Slot) SelectedWeapon = INDEX_NONE;
        else if (SelectedOther == Slot) SelectedOther = INDEX_NONE;
        else return false;
        return true;
    }
    for (int32* Focus : { &SelectedWeapon, &SelectedOther }) {
        if (*Focus == OldSlot) *Focus = Slot;
        else if (*Focus == Slot) *Focus = OldSlot;
    }
    return false;
}

void UMIACharacterStatus::UpdateAllSettingItemList() {
    auto* Bag = InventoryBag.Get();
    if (!Bag || !Bag->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())) return;
    BulletList.Reset(); ArrowList.Reset(); BaitList.Reset();
    for (const auto& Entry : IMIABagInterface::Execute_GetItems(Bag)) {
        auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Entry.ID);
        auto Has = [&](EItemKind K){return K == Row.Kind || K == Row.Kind2;};
        if (Has(EItemKind::IK_Bullet)) BulletList.Add(Entry);
        if (Has(EItemKind::IK_Arrow)) ArrowList.Add(Entry);
        if (Has(EItemKind::IK_FishingBait)) BaitList.Add(Entry);
    }
    for (int32 I = 0; I < 3; ++I) {
        const auto& Items = I == 0 ? BulletList : I == 1 ? ArrowList : BaitList;
        if (!Items.IsValidIndex(SettingIndices[I])) SettingIndices[I] = Items.Num() ? 0 : INDEX_NONE;
    }
}

void UMIACharacterStatus::UpdateAcquiredSkill() {
    auto EffectValue = [this](int32 Id, int32 Category = 0) {
        return GetSkillNewEffectValue(ESkillEffectKind(Id), ESkillSubCategory(Category));
    };
    SkillSatietyFactor = EffectValue(14);
    if (auto* State = RecoveryState.Get()) {
        State->ResistanceRates = {EffectValue(15), EffectValue(16), EffectValue(17), EffectValue(42), EffectValue(18), EffectValue(19)};
        AbnormalSatietyFactor = State->GetSatietyMagnification();
    }
    DurableRedRates = {EffectValue(28,3), EffectValue(28,4), EffectValue(28,12), EffectValue(28,13)};
}

void UMIACharacterStatus::UpdateAccessoryParamater() {
    float Bonus = 0.f;
    auto& Factors = AccSuppRates;
    Factors.Init(1.f, 2);
    auto Accumulate = [&](EAccEffectKind Key, float Amount) {
        if (Key == EAccEffectKind::AEK_Life) Bonus += Amount;
        else if (Key == EAccEffectKind::AEK_S_Satiety) Factors[0] *= Amount;
        else if (Key == EAccEffectKind::AEK_S_Stamina) Factors[1] *= Amount;
    };
    for (const auto& Equipped : Attribute.EquipCostume.Accessories) {
        const auto Row = UMIADatabaseFunctionLibrary::GetMIAAccessoryEffect(Equipped.ID);
        Accumulate(Row.Effect, Row.Value);
        Accumulate(Row.Effect2, Row.Value2);
    }
    if (MaxLifeBonus == Bonus) return;
    MaxLifeBonus = Bonus;
    OnChangedMaxLifeGaugeDelegate.Broadcast(GetMaxLife());
    Life = FMath::Min(GetMaxLife(), Life);
    OnUpdateLifeGaugeDelegate.Broadcast(Life);
}

void UMIACharacterStatus::SwapRingIndex(const int32 Origin, const int32 Target) {
    auto& Slots = Attribute.EquipItem.AttachItemIds;
    if (Origin == Target || !Slots.IsValidIndex(Origin) || !Slots.IsValidIndex(Target)) return;
    for (int32* Selection : {&SelectedWeapon, &SelectedOther}) {
        if (*Selection == Origin) *Selection = Target;
        else if (*Selection == Target) *Selection = Origin;
    }
    Slots.Swap(Origin, Target);
}

void UMIACharacterStatus::StatusTick(const float deltaTime) {
    if (!CanCalculateStatus()) return;
    if (!bLoadRulesReady && RisingLoadGauge > 0.f) SetPreviewLoadFloor(LoadFloor);
    const auto* Rules = GetStatusRules();
    if (Rules) {
        auto* Bag = InventoryBag.Get();
        const float Weight = Bag && Bag->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())
            ? IMIABagInterface::Execute_GetWeight(Bag) : 0.f;
        if (MeasuredBagWeight != Weight) {
            MeasuredBagWeight = Weight;
            MotionWeightIndex = 3;
            for (int32 Index = 0; Index < Rules->RucksackWeights.Num(); ++Index) {
                if (Weight <= Rules->RucksackWeights[Index] * 1000.f) { MotionWeightIndex = Index; break; }
            }
        }
    }
    if (SatietyThreshold <= 30.f) {
        StarvingDelay -= deltaTime;
        if (StarvingDelay <= 0.f) {
            PlayHungerSound();
            StarvingDelay += 10.f;
        }
    }
    if (Satiety > 0.f && !MotionRule.bIsTriggered &&
        (MotionRule.BaseValue > 0.f || (MotionRule.Value > 0.f && MotionRate > 0.f))) {
        const float Cost = (MotionRule.Value * MotionRate + MotionRule.BaseValue) * MotionWeight() * deltaTime;
        if (Cost > 0.f && Cost * AbnormalSatietyFactor > 0.f) DecSubGauge(ECharaStatusKind::CSK_Satiety, Cost);
    }
    if (Satiety > 0.f) {
        if (bRecoveryEnabled && Stamina < 100.f && RecoveryPerSecond > 0.f) {
            Stamina = FMath::Min(100.f, Stamina + RecoveryPerSecond * deltaTime);
            UpdatePreviewSubGauge(ECharaStatusKind::CSK_Stamina, Stamina);
        }
    } else {
        Stamina = FMath::Min(Stamina, 1.f);
        UpdatePreviewSubGauge(ECharaStatusKind::CSK_Stamina, 0.f);
    }
    if (IsRisingLoad()) {
        for (int32 Index = 0; Index < RisingLoadTimers.Num();) {
            RisingLoadTimers[Index] -= deltaTime;
            if (RisingLoadTimers[Index] <= 0.f) RisingLoadTimers.RemoveAtSwap(Index);
            else ++Index;
        }
        if (!IsRisingLoad()) {
            OnTriggeredRisingLoadDelegate.Broadcast(false);
            PreviousLoad = -1.f;
            OnCancelingRisingLoadSign.Broadcast();
        }
    }
    if (!IsRisingLoad() && RisingLoadGauge > 0.f) {
        LoadDecayDelay -= deltaTime;
        if (LoadDecayDelay <= 0.f) {
            const auto& Resistances = Attribute.RisingLoadResistances;
            const float Level = LoadFloor > 0 && Resistances.IsValidIndex(LoadFloor-1) ? float(Resistances[LoadFloor-1].Level) : 0.f;
            RisingLoadGauge = FMath::Max(0.f, RisingLoadGauge - Level * LoadRule.RisingLoadResistanceFctor * LoadMultiplier);
            UpdateLoadSign(false);
            LoadDecayDelay = RisingLoadGauge > 0.f ? LoadDecayDelay + 1.f : 1.f;
        }
        RisingLoadReleaseTimer -= deltaTime;
        if (RisingLoadReleaseTimer <= 0.f) {
            RisingLoadGauge = 0.f;
            UpdateLoadSign(false);
            if (PreviousLoad != -1.f) {
                PreviousLoad = -1.f;
                OnCancelingRisingLoadSign.Broadcast();
            }
            RisingLoadReleaseTimer = ReleaseInterval;
        }
    }
    UpdateLoadRate();
    const bool bFatigue = Rules && Satiety <= Rules->SatietyFatigueThreshold;
    if (bShowFatigueMotion != bFatigue) {
        bShowFatigueMotion = bFatigue;
        OnChangedFatigueMotionDelegate.Broadcast(bFatigue ? ESettingMotionKind::SMK_Fatigue : ESettingMotionKind::SMK_Normal);
    }
}

float UMIACharacterStatus::SetTimeLifeDecrease(const float deltaTime, const bool bUpdateLife) {
    float Delta = 0.f;
    if (IsRisingLoad()) Delta -= LoadCost(ECharaStatusKind::CSK_Life, deltaTime);
    else if (auto* State = RecoveryState.Get()) Delta = -State->GetLifeDecreaseValue(deltaTime);
    if (Delta != 0.f && bUpdateLife) {
        Life = FMath::Clamp(Life + Delta, 0.f, GetMaxLife());
        if (Delta < 0.f) {
            auto* Game = UMIAGameInstance::GetGameInstance();
            if (Game && !Game->IsTutorialViewed(461) && Life > 0.f && Life / GetMaxLife() <= .5f) {
                OnTutorialDelegate.Broadcast(461);
            }
        }
    }
    return Delta;
}

void UMIACharacterStatus::SetSubtractionMotion(const ESubtractionMotionKind Motion, const float Rate, const bool bExport) {
    if (LastMotion != Motion) {
        LastMotion = Motion;
        if (const auto* Rules = GetStatusRules()) {
            const auto* Found = Rules->SatietySubtractions.FindByPredicate(
                [Motion](const FMIAMotionSubtraction& Entry) { return Entry.Motion == Motion; });
            MotionRule = Found ? *Found : FMIAMotionSubtraction{};
        }
    }
    if (MotionRule.bIsTriggered && !bExport) {
        DecSubGauge(ECharaStatusKind::CSK_Satiety, MotionWeight() * MotionRule.Value);
    }
    MotionRate = Rate;
}

void UMIACharacterStatus::SetStaminaPenalty(const bool bFlag) {
    if (bStaminaPenaltyActive == bFlag) return;
    bStaminaPenaltyActive = bFlag;
    RefreshRecoverySpeed();
    OnStaminaPenaltyDelegate.Broadcast(bFlag);
}

void UMIACharacterStatus::SetShortcut(const int32 Index, const int32 SlotIdx) {
}

void UMIACharacterStatus::SetSettingIndex(const int32 Index, const EItemKind itemKind) {
    const int32 Group = itemKind == EItemKind::IK_Bullet ? 0 : itemKind == EItemKind::IK_Arrow ? 1 : 2;
    const int32 Old = SettingIndices[Group];
    SettingIndices[Group] = Index;
    if (Old == Index) return;
    const auto& Items = Group == 0 ? BulletList : Group == 1 ? ArrowList : BaitList;
    OnSetSettingIndexDelegate.Broadcast(Items.IsValidIndex(Old) ? Items[Old].ID : 0,
        Items.IsValidIndex(Index) ? Items[Index].ID : 0, itemKind);
}

void UMIACharacterStatus::SetRisingLoadOccurTime(const float Value) {
    LoadDuration = Value;
}

void UMIACharacterStatus::SetRisingLoadDecreaseRate(const float Rate) {
    LoadMultiplier = Rate;
}

void UMIACharacterStatus::SetRecoveryStamina(const bool bFlag) {
    bRecoveryEnabled = bFlag;
}

void UMIACharacterStatus::SetOrthParameter() {
}

void UMIACharacterStatus::SetLimitFunction(const ELimitFuncKind Kind, const bool bFlag) {
    const uint32 Before = LimitFunctionMask;
    const uint32 Bit = 1u << (uint32(Kind) & 31u);
    if (bFlag) LimitFunctionMask |= Bit;
    else LimitFunctionMask &= ~Bit;
    if (Before != LimitFunctionMask) OnUpdateSelectItemDelegate.Broadcast();
}

int32 UMIACharacterStatus::SetEmptyEquipSlot(const int32 ItemId) {
    auto& Slots = Attribute.EquipItem.AttachItemIds;
    if (Slots.Contains(ItemId)) return INDEX_NONE;
    const int32 Empty = Slots.IndexOfByKey(0);
    if (Empty != INDEX_NONE) Slots[Empty] = ItemId;
    return Empty;
}

void UMIACharacterStatus::SetDamage(const float Damage) {
    const float Remaining = Life - Damage;
    Life = Remaining > 0.f ? Remaining : 0.f;
    if (!(Damage > 0.f)) return;

    constexpr int32 LowHealthTutorial = 461;
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (Game && !Game->IsTutorialViewed(LowHealthTutorial) && Life > 0.f && Life / GetMaxLife() <= 0.5f) {
        OnTutorialDelegate.Broadcast(LowHealthTutorial);
    }
}

void UMIACharacterStatus::SelectRingPoint(const int32 Index) {
    if (Index < 0 || Index >= 8) return;
    OnPreSelectRingPointDelegate.Broadcast();
    FirstRingIndex = Index;
    if (Attribute.EquipItem.AttachItemIds.IsValidIndex(Index)) {
        const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Attribute.EquipItem.AttachItemIds[Index]);
        if (Row.SlotCategory == ESlotCategory::SCA_Weapon) SelectedWeapon = Index;
        else if (Row.SlotCategory == ESlotCategory::SCA_Others) SelectedOther = Index;
    }
    OnUpdateSelectItemDelegate.Broadcast();
}

void UMIACharacterStatus::ResetRisingLoadTimer() {
    RisingLoadGauge = 0.f;
    RisingLoadReleaseTimer = ReleaseInterval;
    LoadMultiplier = 1.f;
    PreviousLoad = -1.f;
    RisingLoadTimers.Empty();
    OnCancelingRisingLoadSign.Broadcast();
}

void UMIACharacterStatus::RecoverySubGauge(const ECharaStatusKind InKind, const float Value) {
    if (InKind == ECharaStatusKind::CSK_Satiety) {
        Satiety = FMath::Clamp(Satiety + Value, 0.f, 100.f);
        UpdatePreviewSubGauge(InKind, Satiety);
        const float Next = Satiety <= 30.f ? 30.f : Satiety <= 50.f ? 50.f : 100.f;
        if (Next < SatietyThreshold && Next == 30.f) StarvingDelay = 10.f;
        SatietyThreshold = Next;
    } else if (InKind == ECharaStatusKind::CSK_Stamina) {
        Stamina = FMath::Clamp(Stamina + Value, 0.f, 100.f);
        UpdatePreviewSubGauge(InKind, Stamina);
    }
}

void UMIACharacterStatus::RecoveryLife(float deltaLife) {
    Life = FMath::Clamp(Life + deltaLife, 0.f, GetMaxLife());
}

void UMIACharacterStatus::RecoveryItem(const FMIAItem& SetItem) {
    if (!SetItem.ID) return;
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(SetItem.ID);
    if (!Row.ID || (Row.Kind != EItemKind::IK_Cuisine && Row.Kind2 != EItemKind::IK_Cuisine && !(Row.Property & 32))) return;
    const auto Recipe = UMIADatabaseFunctionLibrary::GetMIACookingRecipeInfo(SetItem.ID);
    if (!Recipe.ID) return;
    if (Recipe.RecoveryLife > 0.f) RecoveryLife(Recipe.RecoveryLife);
    if (Recipe.RecoverySatiety > 0.f) Satiety = FMath::Clamp(Satiety + Recipe.RecoverySatiety, 0.f, 100.f);
    if (Recipe.RecoveryStamina > 0.f) Stamina = FMath::Clamp(Stamina + Recipe.RecoveryStamina, 0.f, 100.f);
    if (Recipe.Detoxification && RecoveryState.IsValid()) RecoveryState->RecoveryAbnormalStates(Recipe.Detoxification);
    const auto* Rules = GetStatusRules();
    const bool bFatigue = Rules && Satiety <= Rules->SatietyFatigueThreshold;
    if (bShowFatigueMotion != bFatigue) {
        bShowFatigueMotion = bFatigue;
        OnChangedFatigueMotionDelegate.Broadcast(bFatigue ? ESettingMotionKind::SMK_Fatigue : ESettingMotionKind::SMK_Normal);
    }
    OnUpdateLifeGaugeDelegate.Broadcast(Life);
    UpdatePreviewSubGauge(ECharaStatusKind::CSK_Satiety, Satiety);
    if (FMath::CeilToFloat(Satiety) != RecoverySatiety) RefreshRecoverySpeed();
    UpdatePreviewSubGauge(ECharaStatusKind::CSK_Stamina, Stamina);
    const float Next = Satiety <= 30.f ? 30.f : Satiety <= 50.f ? 50.f : 100.f;
    if (Next < SatietyThreshold) {
        PlayHungerSound();
        if (Next == 30.f) StarvingDelay = 10.f;
    }
    SatietyThreshold = Next;
}

void UMIACharacterStatus::OnChangeAbnormalState() {
    const auto* State = RecoveryState.Get();
    if (!State) return;
    const int32 Current = State->GetAbnormalStateBitMask();
    const int32 Changed = Current ^ PriorAbnormalMask;
    PriorAbnormalMask = Current;
    if (!Changed) return;
    if (Changed & Current) {
        auto* Game = UMIAGameInstance::GetGameInstance();
        if (Game && !Game->IsTutorialViewed(171)) OnTutorialDelegate.Broadcast(171);
    }
    AbnormalSatietyFactor = State->GetSatietyMagnification();
}

bool UMIACharacterStatus::IsSetBackpackComponent() const {
    return InventoryBag.IsValid();
}

bool UMIACharacterStatus::IsRisingLoad() const {
    return RisingLoadTimers.Num() > 0;
}

void UMIACharacterStatus::InitializeRisingLoadLocation(const FVector InLocation) {
    RisingLoadLocation = InLocation;
}

void UMIACharacterStatus::Initialize(const FMIACharacterAttribute& InAttribute, const int32 Floor, UMIAAbnormalState* State) {
    Attribute = InAttribute;
}

float UMIACharacterStatus::GetWeaponSkillEffectValue(const EWeaponKind WpKind, const ESkillEffectKind Effect) const {
    const auto Category = UMIASkillFunctionLibrary::ConvertWeaponKind2SkillSubCate(WpKind);
    return int32(Category) ? GetSkillNewEffectValue(Effect, Category) : 0.f;
}

float UMIACharacterStatus::GetSubGaugeValue(const ECharaStatusKind InKind) const {
    if (static_cast<uint8>(InKind) == 0) return Satiety;
    if (static_cast<uint8>(InKind) == 1) return Stamina;
    return 0.f;
}

float UMIACharacterStatus::GetSubGaugeRate(const ECharaStatusKind InKind) const {
    return FMath::Max(0.f, GetSubGaugeValue(InKind)) * .01f;
}

void UMIACharacterStatus::GetStatusInfo(const ECharaStatusKind Kind, float& Value, float& Rate) {
    Value = 0.f;
    Rate = 1.f;
    switch (Kind) {
    case ECharaStatusKind::CSK_Satiety:
        Value = FMath::CeilToFloat(Satiety);
        Rate = GetSubGaugeRate(Kind);
        break;
    case ECharaStatusKind::CSK_Stamina:
        Value = UMIAStatusFunctionLibrary::ConvDisplayValueOfGauge(Stamina);
        Rate = GetSubGaugeRate(Kind);
        break;
    case ECharaStatusKind::CSK_Life:
        Value = UMIAStatusFunctionLibrary::ConvDisplayValueOfGauge(Life);
        Rate = UMIAStatusFunctionLibrary::CalcHealthRate(Life, GetMaxLife());
        break;
    default: break;
    }
}

float UMIACharacterStatus::GetStaminaRecoveryRemainingTime(float overrideStamina) const {
    if (!(RecoveryPerSecond > 0.f)) return 10.f;
    return (100.f - (overrideStamina < 0.f ? Stamina : overrideStamina)) / RecoveryPerSecond;
}

int32 UMIACharacterStatus::GetSkillRank(const ESkillKind Kind, const bool bSupporter) const {
    return 0;
}

float UMIACharacterStatus::GetSkillNewEffectValue(const ESkillEffectKind Effect, const ESkillSubCategory SubCate) const {
    float Result = GetSkillEffectValue(ESkillKind(0), Effect);
    const auto& Bits = Attribute.SkillManager.ReleaseFlags;
    for (const auto& Row : UMIADatabaseFunctionLibrary::ReadRows<FMIASkillInfomation>(TEXT("SkillInfomation"))) {
        if (Row.EffectId != int32(Effect) || Row.SubCategory != SubCate || Row.ID < 0) continue;
        if (Bits.IsValidIndex(Row.ID / 8) && (Bits[Row.ID / 8] & (1 << (Row.ID & 7)))) Result = Row.EffectValue;
    }
    return Result;
}

float UMIACharacterStatus::GetSkillEffectValue(const ESkillKind Kind, const ESkillEffectKind Effect) const {
    const uint8 E = uint8(Effect);
    if (E < 43 && (0x4101a0fd620ull & (1ull << E))) return 1.f;
    return E == 1 ? 100.f : 0.f;
}

void UMIACharacterStatus::GetShortcutInfo(const EShortcutKey Key, int32& SlotIdx, int32& ItemId) {
    SlotIdx = INDEX_NONE;
    ItemId = 0;
}

int32 UMIACharacterStatus::GetShortcutIndex(const int32 Index) {
    return INDEX_NONE;
}

int32 UMIACharacterStatus::GetShortcutId(const EShortcutKey Key) {
    return 0;
}

int32 UMIACharacterStatus::GetSettingIndex(const EItemKind itemKind) {
    const int32 Group = itemKind == EItemKind::IK_Bullet ? 0 : itemKind == EItemKind::IK_Arrow ? 1 : 2;
    return SettingIndices[Group];
}

void UMIACharacterStatus::GetSelectWeapon(FMIAItem& Item, FMIAItem& Setting) {
    Item = SlotItem(SelectedWeapon);
    Setting = FMIAItem();
    Setting.ID = Setting.Work = INDEX_NONE;
    if (!Item.ID) return;
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Item.ID);
    const int32 Group = Row.Kind == EItemKind::IK_Gun ? 0 : Row.Kind == EItemKind::IK_Bow ? 1 : Row.Kind == EItemKind::IK_FishingRod ? 2 : -1;
    if (Group < 0) return;
    const auto& Items = Group == 0 ? BulletList : Group == 1 ? ArrowList : BaitList;
    if (Items.IsValidIndex(SettingIndices[Group])) Setting = Items[SettingIndices[Group]];
}

FMIAItem UMIACharacterStatus::GetSelectOthers() {
    return SlotItem(SelectedOther);
}

FString UMIACharacterStatus::GetRisingLoadInfoToString() const {
    return FString::Printf(TEXT("RisingLoad %.3f Release %.3f"), RisingLoadGauge, RisingLoadReleaseTimer);
}

void UMIACharacterStatus::GetRecoveryInfo(const ECharaStatusKind Kind, const float SetVal, const bool bCalc, float& Value, float& Rate) {
    Value = SetVal;
    Rate = 1.f;
    if (Kind == ECharaStatusKind::CSK_Life) {
        if (bCalc) Value = UMIAStatusFunctionLibrary::ConvDisplayValueOfGauge(FMath::Min(GetMaxLife(), Life + SetVal));
        Rate = FMath::Clamp(UMIAStatusFunctionLibrary::CalcHealthRate(Value, GetMaxLife()), 0.f, 1.f);
    } else {
        if (bCalc && Kind == ECharaStatusKind::CSK_Satiety) Value = FMath::Min(100.f, Satiety + SetVal);
        Rate = FMath::Max(0.f, Value) * .01f;
    }
}

void UMIACharacterStatus::GetOffensivePower(const bool bWeapon, int32& Value, int32& Correction) {
    Value = 0;
    Correction = 0;
    float WeaponPower = 0.f;
    if (bWeapon && SelectedWeapon >= 0 && SelectedWeapon < 8) {
        FMIAItem Weapon, Setting;
        GetSelectWeapon(Weapon, Setting);
        if (Weapon.ID != 0) {
            WeaponPower = UMIADatabaseFunctionLibrary::GetWeaponOffensive(Weapon.ID, Setting.ID);
        }
    }
    Value = FMath::TruncToInt(Parameter.Offensive);
    Correction = FMath::TruncToInt(OffensiveAccessoryBonus() + WeaponPower);
}

float UMIACharacterStatus::GetMaxStamina() const {
    return 100.f;
}

float UMIACharacterStatus::GetMaxLife() const {
    return MaxLifeBonus + Parameter.Life;
}

int32 UMIACharacterStatus::GetLimitFuncBit() const {
    return 0;
}

FMIAItemRingMenuInfo UMIACharacterStatus::GetItemRingMenuInfo() {
    FMIAItemRingMenuInfo Ring;
    Ring.FirstIndex = FirstRingIndex;
    Ring.WeaponIndex = SelectedWeapon;
    Ring.OthersIndex = SelectedOther;
    Ring.Bullets = BulletList;
    Ring.Arrows = ArrowList;
    Ring.Baits = BaitList;
    for (int32 I = 0; I < 8; ++I) {
        auto Item = SlotItem(I);
        FMIARingItemInfo Entry;
        Entry.ID = Attribute.EquipItem.AttachItemIds.IsValidIndex(I) ? Attribute.EquipItem.AttachItemIds[I] : 0;
        Entry.Num = Item.Num;
        Entry.Work = Item.Work;
        Entry.bCanUse = Item.ID != 0;
        Ring.RingItems.Add(Entry);
    }
    return Ring;
}

int32 UMIACharacterStatus::GetItemIdByKind(const EItemKind InKind) {
    UObject* Bag = InventoryBag.Get();
    if (!Bag || !Bag->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())) return INDEX_NONE;
    const auto& Slots = Attribute.EquipItem.AttachItemIds;
    auto TrySlot = [&](int32 Index) -> int32 {
        if (!Slots.IsValidIndex(Index) || !Slots[Index]) return INDEX_NONE;
        const int32 ID = Slots[Index];
        const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ID);
        if (!Row.ID || (Row.Kind != InKind && Row.Kind2 != InKind)) return INDEX_NONE;
        return UMIADatabaseFunctionLibrary::CanUseItem(ID) &&
            IMIABagInterface::Execute_GetHaveItemNum(Bag, ID) > 0 ? ID : INDEX_NONE;
    };
    for (int32 Index : { SelectedWeapon, SelectedOther }) {
        const int32 ID = TrySlot(Index);
        if (ID != INDEX_NONE) return ID;
    }
    for (int32 Index = 0; Index < Slots.Num(); ++Index) {
        const int32 ID = TrySlot(Index);
        if (ID != INDEX_NONE) return ID;
    }
    return INDEX_NONE;
}

void UMIACharacterStatus::GetEquipCostumeInfo(const ECostumePart Part, int32& ItemId) {
    const auto& Parts = Attribute.EquipCostume.EquipmentParts;
    ItemId = Parts.IsValidIndex(int32(Part)) ? Parts[int32(Part)] : 0;
}

void UMIACharacterStatus::GetDefensePower(int32& Value, int32& Correction) {
    Value = 0;
    Correction = 0;
    Value = FMath::TruncToInt(Parameter.Defensive);
    const auto& Parts = Attribute.EquipCostume.EquipmentParts;
    float Armor = 0.f;
    for (int32 Index = 0; Index < 5 && Index < Parts.Num(); ++Index) {
        if (Parts[Index] != 0) {
            Armor += UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Parts[Index]).Defensive;
        }
    }
    // The defense branch of the attribute switch returns zero for accessories.
    Correction = FMath::TruncToInt(Armor);
}

float UMIACharacterStatus::GetAttackFactor() const {
    const auto* Rules = GetStatusRules();
    if (!Rules) return 1.f;
    const auto& Rows = Rules->SatietyAttackInfo;
    for (int32 Index = Rows.Num() - 1; Index >= 0; --Index) {
        if (Satiety <= Rows[Index].Gauge) return Rows[Index].Rise;
    }
    return 1.f;
}

void UMIACharacterStatus::ForcedRecoveryStatus() {
    Life = GetMaxLife();
    Satiety = Stamina = SatietyThreshold = 100.f;
    StarvingDelay = 0.f;
    RisingLoadGauge = 0.f;
    LoadMultiplier = 1.f;
    RisingLoadReleaseTimer = ReleaseInterval;
    RisingLoadTimers.Empty();
    if (RecoveryState.IsValid()) RecoveryState->ClearPreviewAbnormalStates();
    OnUpdateLifeGaugeDelegate.Broadcast(Life);
    UpdatePreviewSubGauge(ECharaStatusKind::CSK_Satiety, Satiety);
    UpdatePreviewSubGauge(ECharaStatusKind::CSK_Stamina, Stamina);
    PreviousLoad = -1.f;
}

bool UMIACharacterStatus::DecSubGauge(const ECharaStatusKind InKind, const float Value) {
    if (!CanCalculateStatus()) return false;
    if (InKind == ECharaStatusKind::CSK_Satiety) {
        const bool HadSatiety = Satiety > 0.f;
        Satiety = FMath::Max(0.f, Satiety - Value * AbnormalSatietyFactor * SkillSatietyFactor * AccSuppRates[0]);
        UpdatePreviewSubGauge(InKind, Satiety);
        if (FMath::CeilToFloat(Satiety) != RecoverySatiety) RefreshRecoverySpeed();
        auto* Game = UMIAGameInstance::GetGameInstance();
        if (Game && !Game->IsTutorialViewed(141) && Satiety <= 50.f) OnTutorialDelegate.Broadcast(141);
        const float Next = Satiety <= 30.f ? 30.f : Satiety <= 50.f ? 50.f : 100.f;
        if (Next < SatietyThreshold) {
            PlayHungerSound();
            if (Next == 30.f) StarvingDelay = 10.f;
        }
        SatietyThreshold = Next;
        if (Satiety <= 0.f) OnStarvingDelegate.Broadcast();
        return HadSatiety;
    }
    if (InKind != ECharaStatusKind::CSK_Stamina) return false;
    const bool HadStamina = Stamina > 0.f;
    Stamina = FMath::Max(0.f, Stamina - Value * AccSuppRates[1]);
    UpdatePreviewSubGauge(InKind, Stamina);
    return HadStamina;
}

bool UMIACharacterStatus::DecSelectWeaponDurable() {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (Game && Game->bIsHelloMode) return false;
    const auto* Singleton = UMIASingletonObject::GetInstance();
    if (Singleton && Singleton->DebugFlag.bSkipCalculate) return false;
    if (SelectedWeapon < 0 || SelectedWeapon >= 8) return false;
    const int32 Id = RingId(SelectedWeapon);
    if (!UMIADatabaseFunctionLibrary::IsDurableValue(Id) || InventoryCount(Id) <= 0) return false;
    auto* Bag = InventoryBag.Get();
    if (!Bag || !Bag->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())) return false;
    int32 Slot = INDEX_NONE;
    switch (UMIADatabaseFunctionLibrary::GetItemWeaponKind(Id)) {
    case EWeaponKind::WK_Bow: Slot = 0; break;
    case EWeaponKind::WK_Gun: Slot = 1; break;
    case EWeaponKind::WK_Pickel: Slot = 2; break;
    case EWeaponKind::WK_Machete: Slot = 3; break;
    default: break;
    }
    const float Cost = DurableRedRates.IsValidIndex(Slot) ? DurableRedRates[Slot] : 1.f;
    if (Game && !Game->IsTutorialViewed(101)) OnTutorialDelegate.Broadcast(101);
    if (!IsValid(Bag)) return false;
    const bool bBroken = IMIABagInterface::Execute_DecDurableValue(Bag, Id, Cost);
    if (bBroken && InventoryCount(Id) <= 0) {
        auto& Slots = Attribute.EquipItem.AttachItemIds;
        if (Slots.IsValidIndex(SelectedWeapon)) Slots[SelectedWeapon] = 0;
        SelectedWeapon = INDEX_NONE;
    }
    OnUpdateSelectItemDelegate.Broadcast();
    if (bBroken) {
        if (auto* CurrentGame = UMIAGameInstance::GetGameInstance()) CurrentGame->UpdateQuestMark();
    }
    return bBroken;
}

void UMIACharacterStatus::DecFastTravel(const float InLife, const float InSatiety) {
    if (auto* Game = UMIAGameInstance::GetGameInstance()) Game->SetFastTravelParam(Life, GetMaxLife(), InLife, Satiety, InSatiety);
    Life = FMath::Max(0.f, Life - InLife);
    Satiety = FMath::Max(0.f, Satiety - InSatiety);
}

FString UMIACharacterStatus::Conv_CharaStatusToString() const {
    return FString::Printf(TEXT("Life:%.2f/%.2f[SA:%.2f ST:%.2f]"), Life, GetMaxLife(), Satiety, Stamina);
}

bool UMIACharacterStatus::ChangeSelectItemToFirstValidItem() {
    for (int32 Index = 0; Index < 8; ++Index) {
        if (!SlotItem(Index).ID) continue;
        FirstRingIndex = Index;
        OnUpdateSelectItemDelegate.Broadcast();
        return true;
    }
    return false;
}

bool UMIACharacterStatus::ChangeSelectItemByKind(const EItemKind InKind) {
    const auto& Ids = Attribute.EquipItem.AttachItemIds;
    auto Choose = [&](int32 Index) {
        const int32 Id = RingId(Index);
        if (!KindMatches(Id, InKind) || !SlotItem(Index).ID) return false;
        FirstRingIndex = Index;
        if (UMIADatabaseFunctionLibrary::IsWeaponSlot(Id)) SelectedWeapon = Index;
        else SelectedOther = Index;
        OnUpdateSelectItemDelegate.Broadcast();
        return true;
    };
    if (Choose(SelectedWeapon) || Choose(SelectedOther)) return true;
    for (int32 Index = 0; Index < Ids.Num(); ++Index) {
        if (Index != SelectedWeapon && Index != SelectedOther && Choose(Index)) return true;
    }
    return false;
}

bool UMIACharacterStatus::ChangeSelectItemById(const int32 ItemId) {
    const int32 Slot = Attribute.EquipItem.AttachItemIds.IndexOfByKey(ItemId);
    if (Slot < 0 || Slot >= 8 || SlotItem(Slot).ID == 0) return false;
    SelectRingPoint(Slot);
    return true;
}

bool UMIACharacterStatus::ChangeSelectBullet(const bool bAdd) {
    const int32 Group = AmmoGroup();
    if (Group < 0) return false;
    const int32 Count = AmmoList(Group).Num();
    if (Count <= 1) return false;
    int32& Current = SettingIndices[Group];
    if (bAdd) Current = Current >= Count - 1 ? 0 : Current + 1;
    else Current = (Current <= 0 ? Count : Current) - 1;
    OnUpdateSelectItemDelegate.Broadcast();
    return true;
}

bool UMIACharacterStatus::CanUseShortcut(const EShortcutKey Key) {
    return false;
}

bool UMIACharacterStatus::CanUseRingItemByKind(const EItemKind itemKind) {
    return GetItemIdByKind(itemKind) != INDEX_NONE;
}

bool UMIACharacterStatus::CanUseRingItemById(const int32 ItemId) {
    return Attribute.EquipItem.AttachItemIds.Contains(ItemId) &&
        UMIADatabaseFunctionLibrary::CanUseItem(ItemId) && InventoryCount(ItemId) > 0;
}

int32 UMIACharacterStatus::CanSelectActionMenu(const EStatusActionItem Item) const {
    return 1;
}

bool UMIACharacterStatus::CanRecoveryItem(const int32 ID) {
    if (!ID) return false;
    FMIAItem Item;
    Item.ID = ID; Item.Num = 1; Item.Work = INDEX_NONE;
    const auto Recovery = UMIADatabaseFunctionLibrary::GetItemRecoveryInfo(Item);
    float HealthValue, SatietyValue, StaminaValue, Rate;
    GetStatusInfo(ECharaStatusKind::CSK_Life, HealthValue, Rate);
    GetStatusInfo(ECharaStatusKind::CSK_Satiety, SatietyValue, Rate);
    GetStatusInfo(ECharaStatusKind::CSK_Stamina, StaminaValue, Rate);
    if (Recovery.Life > 0.f && HealthValue < GetMaxLife()) return true;
    if (Recovery.Satiety > 0.f && SatietyValue < 100.f) return true;
    if (Recovery.Stamina > 0.f && StaminaValue < 100.f) return true;
    const auto* State = RecoveryState.Get();
    return State && (State->GetAbnormalStateBitMask() & Recovery.Detoxification & 0x3f) != 0;
}

bool UMIACharacterStatus::AddExplorerExp(const int32 Value, const bool bEvent) {
    auto& Explorer = Attribute.ExplorerManager;
    if (Explorer.Level >= 99 || !bAcceptExplorerExp) return false;
    const int32 OldLevel = Explorer.Level;
    UMIAStatusFunctionLibrary::CalcExplorerLv(OldLevel, Explorer.Experiences, Value, Explorer.Level, Explorer.Experiences);
    if (Explorer.Level == OldLevel) return false;
    auto& Skills = Attribute.SkillManager;
    for (int32 Level = Skills.ExplorerLv + 1; Level <= Explorer.Level; ++Level) {
        Skills.SkillPoint += UMIADatabaseFunctionLibrary::GetLvParameter(Level).SkillPoint;
    }
    Skills.ExplorerLv = FMath::Max(Skills.ExplorerLv, Explorer.Level);
    const float PreviousBaseLife = Parameter.Life;
    Parameter = UMIADatabaseFunctionLibrary::GetLvParameter(Explorer.Level);
    if (auto* State = RecoveryState.Get()) State->SetDamageBaseLife(GetMaxLife());
    Life = FMath::Clamp((Parameter.Life - PreviousBaseLife) + Life, 0.f, GetMaxLife());
    if (bEvent) OnExplorerLevelUpDelegate.Broadcast();
    return true;
}

void UMIACharacterStatus::ActivateShortcut(const EShortcutKey Key) {
}

void UMIACharacterStatus::SetInventoryContext(const FMIACharacterAttribute& SourceAttribute, UObject* Bag, const FMIAItemRingMenuInfo& Ring) {
    Attribute = SourceAttribute;
    InventoryBag = Bag;
    SelectedWeapon = Ring.WeaponIndex;
    SelectedOther = Ring.OthersIndex;
    BulletList = Ring.Bullets;
    ArrowList = Ring.Arrows;
    BaitList = Ring.Baits;
}

FMIAItem UMIACharacterStatus::SlotItem(int32 Index) const {
    FMIAItem Item;
    Item.Work = -1;
    const auto& Ids = Attribute.EquipItem.AttachItemIds;
    auto* OwnerBag = InventoryBag.Get();
    if (!Ids.IsValidIndex(Index) || !OwnerBag || !OwnerBag->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())) return Item;
    const int32 Id = Ids[Index];
    if (!Id || !UMIADatabaseFunctionLibrary::CanUseItem(Id)) return Item;
    const int32 N = IMIABagInterface::Execute_GetHaveItemNum(OwnerBag,Id);
    if (N > 0) { Item.ID = Id; Item.Num = N; }
    return Item;
}

void UMIACharacterStatus::SetPreviewRecoveryContext(UMIAAbnormalState* State, float ReleaseDelay) {
    RecoveryState = State;
    ReleaseInterval = ReleaseDelay;
}
void UMIACharacterStatus::UpdatePreviewSubGauge(ECharaStatusKind Kind, float NewValue) {
    const int32 Slot = int32(Kind);
    if (!SubGaugeWorks.IsValidIndex(Slot)) return;
    const bool Changed = SubGaugeWorks[Slot].GaugeValue != NewValue;
    SubGaugeWorks[Slot].GaugeValue = NewValue;
    if (Changed) OnChangedSubGaugeValue.Broadcast(Kind, NewValue);
    if (SubGaugeWorks.IsValidIndex(Slot)) SubGaugeWorks[Slot].GaugeRate = NewValue * .01f;
}

float UMIACharacterStatus::OffensiveAccessoryBonus() const {
    float Bonus = 0.f;
    for (const auto& Accessory : Attribute.EquipCostume.Accessories) {
        const auto Row = UMIADatabaseFunctionLibrary::GetMIAAccessoryEffect(Accessory.ID);
        if (Row.Effect == EAccEffectKind::AEK_Offensive) Bonus += Row.Value;
        if (Row.Effect2 == EAccEffectKind::AEK_Offensive) Bonus += Row.Value2;
    }
    return Bonus;
}

const UMIACharaStatusSetting* UMIACharacterStatus::GetStatusRules() const {
    if (StatusInfo || !IsInGameThread()) return StatusInfo;
    return LoadObject<UMIACharaStatusSetting>(nullptr,
        TEXT("/Game/MadeInAbyss/Core/Status/BP_CharaStatusSetting.BP_CharaStatusSetting"));
}

void UMIACharacterStatus::RefreshRecoverySpeed() {
    RecoverySatiety = FMath::CeilToFloat(Satiety);
    const auto* Rules = GetStatusRules();
    if (!Rules) return;
    RecoveryPerSecond = 0.f;
    for (const auto& Entry : Rules->RecoveryStaminaInfos) {
        if (RecoverySatiety < Entry.Value) continue;
        RecoveryPerSecond = bStaminaPenaltyActive ? Entry.PenaltyRecovery : Entry.Recovery;
        break;
    }
}

bool UMIACharacterStatus::CanCalculateStatus() const {
    if (!bIsCalculate) return false;
    const auto* Singleton = UMIASingletonObject::GetInstance();
    return !Singleton || !Singleton->DebugFlag.bSkipCalculate;
}

void UMIACharacterStatus::SetPreviewSubGauge(ECharaStatusKind Kind, float NewValue) {
    if (Kind == ECharaStatusKind::CSK_Satiety) {
        Satiety = FMath::Clamp(NewValue, 0.f, 100.f);
        UpdatePreviewSubGauge(Kind, Satiety);
        if (FMath::CeilToFloat(Satiety) != RecoverySatiety) RefreshRecoverySpeed();
        SatietyThreshold = Satiety > 50.f ? 100.f : Satiety > 30.f ? 50.f : 30.f;
    } else if (Kind == ECharaStatusKind::CSK_Stamina) {
        Stamina = FMath::Clamp(NewValue, 0.f, 100.f);
        UpdatePreviewSubGauge(Kind, Stamina);
    }
}

void UMIACharacterStatus::SetPreviewExplorerLevel(int32 Value) {
    Attribute.ExplorerManager.Level = Value;
    Attribute.ExplorerManager.Experiences = 0;
    Parameter = UMIADatabaseFunctionLibrary::GetLvParameter(Value);
    if (auto* State = RecoveryState.Get()) State->SetDamageBaseLife(GetMaxLife());
    Life = GetMaxLife();
    OnChangedMaxLifeGaugeDelegate.Broadcast(Life);
    OnUpdateLifeGaugeDelegate.Broadcast(Life);
}

void UMIACharacterStatus::SetPreviewLoadFloor(int32 Floor) {
    LoadFloor = FMath::Clamp(Floor, 1, 5);
    const auto* Rules = GetStatusRules();
    if (!Rules) return;
    bLoadRulesReady = true;
    const int32 Index = LoadFloor - 1;
    LoadRule = Rules->RisingLoadSettings.IsValidIndex(Index) ? Rules->RisingLoadSettings[Index] : FMIARisingLoadSetting{};
    LoadLifeCost = LoadRule.LifeSubtraction;
    const auto Whistle = Attribute.Whistle;
    const auto& ReleaseTimes = Whistle == EWhistleRank::WR_Blue ? Rules->BlueWhistleTimes :
        Whistle == EWhistleRank::WR_Moon ? Rules->MoonWhistleTimes :
        Whistle == EWhistleRank::WR_Black ? Rules->BlackWhistleTimes :
        Whistle == EWhistleRank::WR_White ? Rules->WhiteWhistleTimes : Rules->RedWhistleTimes;
    ReleaseInterval = ReleaseTimes.IsValidIndex(Index) ? ReleaseTimes[Index] : 10.f;
    RisingLoadReleaseTimer = ReleaseInterval;
    const auto* Game = UMIAGameInstance::GetGameInstance();
    bAcceptExplorerExp = !Game || !Game->bIsHelloMode;
}

void UMIACharacterStatus::PlayHungerSound() const {
    auto* Bag = Cast<UMIABackPackComponent>(InventoryBag.Get());
    auto* Player = Bag ? Cast<AMIAPlayerBase>(Bag->GetOwner()) : nullptr;
    if (Player && Life > 0.f) ULibSound::PlayActionSe(Player, EActionSeKind(5), 27);
}

float UMIACharacterStatus::MotionWeight() const {
    const auto& Values = MotionRule.WeightCoefficients;
    return Values.IsValidIndex(MotionWeightIndex) ? Values[MotionWeightIndex] : 1.f;
}

float UMIACharacterStatus::LoadCost(ECharaStatusKind Kind, float DeltaSeconds) const {
    if (LoadDuration == 0.f) return 0.f;
    const float PerSecond = (Kind == ECharaStatusKind::CSK_Life ? LoadLifeCost : LoadRule.SatietySubtraction) / LoadDuration;
    float Sum = 0.f;
    for (float Remaining : RisingLoadTimers) Sum += PerSecond * FMath::Min(Remaining, DeltaSeconds);
    return Sum;
}

void UMIACharacterStatus::UpdateLoadSign(bool bAscending) {
    const auto* Rules = GetStatusRules();
    if (!Rules || LoadRule.RisingLoadGaugeMax <= 0.f) return;
    const float Remaining = 100.f - RisingLoadGauge * 100.f / LoadRule.RisingLoadGaugeMax;
    int32 Step = Rules->SignOfRemainingRates.Num();
    while (Step > 0 && Remaining > Rules->SignOfRemainingRates[Step-1] + (bAscending ? 0.f : Rules->SignOfMarginRate)) --Step;
    if (LoadSign == Step) return;
    LoadSign = Step;
    OnSignOfRisingLoadDelegate.Broadcast(Step);
}

void UMIACharacterStatus::UpdateLoadRate() {
    if (LoadRule.RisingLoadGaugeMax <= 0.f) return;
    const float Percent = RisingLoadGauge * 100.f / LoadRule.RisingLoadGaugeMax;
    const float Rate = IsRisingLoad() ? 1.f :
        Percent < 20.f ? -1.f : FMath::Clamp((Percent - 20.f) * .0125f, 0.f, 1.f);
    if (PreviousLoad == Rate) return;
    PreviousLoad = Rate;
    OnRateOfRisingLoadDelegate.Broadcast(Rate, IsRisingLoad());
}

int32 UMIACharacterStatus::RingId(int32 Index) const {
    const auto& Ids = Attribute.EquipItem.AttachItemIds;
    return Ids.IsValidIndex(Index) ? Ids[Index] : 0;
}

int32 UMIACharacterStatus::InventoryCount(int32 Id) const {
    auto* Bag = InventoryBag.Get();
    return Bag && Bag->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())
        ? IMIABagInterface::Execute_GetHaveItemNum(Bag, Id) : 0;
}

bool UMIACharacterStatus::KindMatches(int32 Id, EItemKind Kind) const {
    if (!Id) return false;
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Id);
    return Row.ID && (Row.Kind == Kind || Row.Kind2 == Kind);
}

int32 UMIACharacterStatus::AmmoGroup() const {
    if (SelectedWeapon < 0 || SelectedWeapon >= 8) return INDEX_NONE;
    const int32 Id = RingId(SelectedWeapon);
    if (KindMatches(Id, EItemKind::IK_Bow)) return 1;
    if (KindMatches(Id, EItemKind::IK_Gun)) return 0;
    if (KindMatches(Id, EItemKind::IK_FishingRod)) return 2;
    return INDEX_NONE;
}

TArray<FMIAItem>& UMIACharacterStatus::AmmoList(int32 Group) {
    return Group == 0 ? BulletList : Group == 1 ? ArrowList : BaitList;
}

void UMIACharacterStatus::RefreshAmmo(int32 Group) {
    auto* Bag = InventoryBag.Get();
    if (!Bag || !Bag->GetClass()->ImplementsInterface(UMIABagInterface::StaticClass())) return;
    const auto Kind = Group == 0 ? EItemKind::IK_Bullet : Group == 1 ? EItemKind::IK_Arrow : EItemKind::IK_FishingBait;
    auto& Items = AmmoList(Group);
    if (Bag->GetClass() == UMIABackPackComponent::StaticClass()) {
        Items.Reset();
        for (const auto& Item : IMIABagInterface::Execute_GetItems(Bag)) {
            if (KindMatches(Item.ID, Kind)) Items.Add(Item);
        }
    } else {
        Items = IMIABagInterface::Execute_GetItemIdList(Bag, Kind);
    }
}

bool UMIACharacterStatus::SpendOne(int32 Id) {
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Id);
    if (!Row.ID || !(Row.Property & 2) || InventoryCount(Id) <= 0) return false;
    auto* Bag = InventoryBag.Get();
    if (!Bag) return false;
    if (Bag->GetClass() == UMIABackPackComponent::StaticClass()) {
        auto* Pack = CastChecked<UMIABackPackComponent>(Bag);
        Pack->BackPack.Take(Id,1);
        Pack->UpdateBackpackWeight_Implementation();
    } else {
        IMIABagInterface::Execute_DecItemById(Bag, Id, 1);
    }
    return true;
}

void UMIACharacterStatus::AnnounceRingUse() {
    OnUpdateSelectItemDelegate.Broadcast();
    if (auto* Game = UMIAGameInstance::GetGameInstance()) Game->UpdateQuestMark();
}

bool UMIACharacterStatus::UseRingSlot(int32& Selected, bool bGeneral) {
    if (Selected < 0 || Selected >= 8) return false;
    const int32 Id = RingId(Selected);
    if (!UMIADatabaseFunctionLibrary::CanUseItem(Id) || !SpendOne(Id)) return false;
    if (InventoryCount(Id) <= 0) {
        auto& Slots = Attribute.EquipItem.AttachItemIds;
        if (Slots.IsValidIndex(Selected)) Slots[Selected] = 0;
        if (bGeneral) {
            if (SelectedWeapon == Selected) SelectedWeapon = INDEX_NONE;
            else if (SelectedOther == Selected) SelectedOther = INDEX_NONE;
        }
        Selected = INDEX_NONE;
    }
    AnnounceRingUse();
    return true;
}

void UMIACharacterStatus::ResetPreviewSelection() {
    SelectedWeapon = SelectedOther = INDEX_NONE;
    for (int32 Index = 0; Index < 8; ++Index) {
        const int32 Id = SlotItem(Index).ID;
        if (!Id) continue;
        int32& Selection = UMIADatabaseFunctionLibrary::IsWeaponSlot(Id) ? SelectedWeapon : SelectedOther;
        if (Selection == INDEX_NONE) Selection = Index;
    }
    ChangeSelectItemToFirstValidItem();
}
