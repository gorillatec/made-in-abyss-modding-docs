#include "MIAAbnormalState.h"
#include "MIAAbnormalInfomation.h"

UMIAAbnormalState::UMIAAbnormalState() {
    this->Timer.AddDefaulted(6);
    this->ResistanceRates.Init(1.f, 6);
}

void UMIAAbnormalState::StateTick(const float deltaTime) {
    if ((ActiveStateMask & 0x3f) == 0) return;
    bool bExpired = false;
    const int32 Count = FMath::Min(Timer.Num(), static_cast<int32>(EAbnormalState::Num));
    for (int32 Index = 0; Index < Count; ++Index) {
        const int32 Bit = 1 << Index;
        if (!(ActiveStateMask & Bit) || Timer[Index] == -1.f) continue;
        Timer[Index] -= deltaTime;
        if (Timer[Index] <= 0.f) {
            ActiveStateMask &= ~Bit;
            Timer[Index] = 0.f;
            bExpired = true;
        }
    }
    if (bExpired) OnChangeStateDelegate.Broadcast();
}

void UMIAAbnormalState::SetFractureSites(const int32 Sites) {
    if (!Sites) return;
    // The compiled loop decrements from zero. Index 1 is unreachable and
    // every nonempty input eventually visits an arm bit. Repeating it is idempotent.
    ApplyDefaultState(4);
    OnChangeStateDelegate.Broadcast();
}

void UMIAAbnormalState::SetFractureSite(const EFractureSite Site) {
    ApplyDefaultState(Site == EFractureSite::FSB_Leg ? 5 : 4);
    OnChangeStateDelegate.Broadcast();
}

void UMIAAbnormalState::SetAbnormalStates(const int32 States) {
    if (!States) return;
    for (int32 Index = 2; Index >= 0; --Index) {
        if (!(States & (1 << Index))) continue;
        if (Index == 2 || !(ActiveStateMask & 4)) {
            for (int32 Other = 0; Other < 2; ++Other) {
                if (Other == Index) continue;
                if (Index < 2 && !(ActiveStateMask & (1 << Other))) continue;
                ActiveStateMask &= ~(1 << Other);
                if (Timer.IsValidIndex(Other)) Timer[Other] = 0.f;
            }
            ApplyDefaultState(Index);
        }
        break;
    }
    if (States & 8) ApplyDefaultState(3);
    OnChangeStateDelegate.Broadcast();
}

void UMIAAbnormalState::SetAbnormalState(const EAbnormalState State, const float EffectTime) {
    const int32 Index = static_cast<int32>(State);
    if (Index >= static_cast<int32>(EAbnormalState::Num)) return;
    const int32 Bit = 1 << Index;
    if (Index <= 1 && IsAbnormalState(EAbnormalState::AS_TamaPoison)) {
        OnChangeStateDelegate.Broadcast();
        return;
    }
    // Blue and red poison replace each other. Tama poison supersedes both.
    if (Index <= 2) {
        for (int32 Other = 0; Other < 2; ++Other) {
            if (Other == Index) continue;
            ActiveStateMask &= ~(1 << Other);
            if (Timer.IsValidIndex(Other)) Timer[Other] = 0.f;
        }
    }
    if (!(ActiveStateMask & Bit)) {
        ActiveStateMask |= Bit;
        const float Factor = Index >= 3 && ResistanceRates.IsValidIndex(Index) ? ResistanceRates[Index] : 1.f;
        const auto* Default = AbnormalInfo ? AbnormalInfo->GetSetting(Index, bEnemySettings) : nullptr;
        const float Duration = EffectTime != 0.f ? EffectTime : Default ? Default->EffectTime : 0.f;
        if (Timer.IsValidIndex(Index)) {
            Timer[Index] = Duration == -1.f ? -1.f : Duration * Factor;
        }
    }
    OnChangeStateDelegate.Broadcast();
}

void UMIAAbnormalState::RecoveryAbnormalStates(const int32 States) {
    const int32 Requested = States & 0x3f;
    const int32 Removed = ActiveStateMask & Requested;
    ActiveStateMask &= ~Requested;
    for (int32 Index = 0; Index < 6; ++Index) {
        if ((Requested & (1 << Index)) && Timer.IsValidIndex(Index)) Timer[Index] = 0.f;
    }
    if (Removed) OnChangeStateDelegate.Broadcast();
}

void UMIAAbnormalState::RecoveryAbnormalState(const EAbnormalState State) {
    const int32 Index = static_cast<uint8>(State);
    if (Index >= static_cast<int32>(EAbnormalState::Num)) return;
    const int32 Bit = 1 << Index;
    const bool WasActive = (ActiveStateMask & Bit) != 0;
    ActiveStateMask &= ~Bit;
    if (Timer.IsValidIndex(Index)) Timer[Index] = 0.f;
    if (WasActive) OnChangeStateDelegate.Broadcast();
}

bool UMIAAbnormalState::IsSiteInjury() const {
    return (ActiveStateMask & 0x30) != 0;
}

bool UMIAAbnormalState::IsPoisoning() const {
    return (ActiveStateMask & 15) != 0;
}

bool UMIAAbnormalState::IsAbnormalStates() const {
    return (ActiveStateMask & 0x3f) != 0;
}

bool UMIAAbnormalState::IsAbnormalState(const EAbnormalState State) const {
    const int32 Index = static_cast<int32>(State);
    return Index < static_cast<int32>(EAbnormalState::Num) && (ActiveStateMask & (1 << Index)) != 0;
}

void UMIAAbnormalState::InitParamater() {
    ActiveStateMask = 0;
    for (float& Remaining : Timer) Remaining = 0.f;
}

float UMIAAbnormalState::GetSatietyMagnification() const {
    float Magnification = 1.f;
    for (int32 Index = 0; Index < 6; ++Index) {
        if (!(ActiveStateMask & (1 << Index))) continue;
        const auto* Row = StatusRow(Index);
        if (Row && Row->SatietyDecreaseMag > 1.f) {
            Magnification *= Row->SatietyDecreaseMag;
            if ((Index == 0 || Index == 2) && ResistanceRates.IsValidIndex(Index)) Magnification *= ResistanceRates[Index];
        }
    }
    return Magnification;
}

float UMIAAbnormalState::GetMovementSpeedReductionRate() const {
    float Speed = 1.f;
    for (int32 Index = 0; Index < 6; ++Index) {
        if (!(ActiveStateMask & (1 << Index))) continue;
        const auto* Row = StatusRow(Index);
        if (Row && Row->SpeedReductionRate < 1.f) Speed *= Row->SpeedReductionRate;
    }
    return Speed;
}

float UMIAAbnormalState::GetLifeDecreaseValue(const float deltaTime) {
    if (!(deltaTime > 0.f)) return 0.f;
    for (int32 Index = 0; Index < 6; ++Index) {
        if (!(ActiveStateMask & (1 << Index))) continue;
        const auto* Row = StatusRow(Index);
        if (!Row || !(Row->LifeDecreaseRatio > 0.f)) continue;
        LifeDecreaseCooldown -= deltaTime;
        if (LifeDecreaseCooldown > 0.f) return 0.f;
        LifeDecreaseCooldown = Row->LifeDecreaseInterval;
        const float Scale = (Index == 1 || Index == 2) && ResistanceRates.IsValidIndex(Index) ? ResistanceRates[Index] : 1.f;
        return Row->LifeDecreaseRatio * DamageBaseLife * Scale;
    }
    return 0.f;
}

int32 UMIAAbnormalState::GetAbnormalStateBitMask() const {
    return ActiveStateMask;
}

void UMIAAbnormalState::SetEnemyResistance(const TArray<float>& Rates) {
    bEnemySettings = true;
    ResistanceRates = Rates;
}

void UMIAAbnormalState::ClearPreviewAbnormalStates() {
    const bool HadState = (ActiveStateMask & 0x3f) != 0;
    ActiveStateMask = 0;
    for (float& Value : Timer) Value = 0.f;
    if (HadState) OnChangeStateDelegate.Broadcast();
}

const FMIAAbnormalSetting* UMIAAbnormalState::StatusRow(int32 Index) const {
    const auto* Info = AbnormalInfo;
    if (!Info && IsInGameThread()) {
        Info = LoadObject<UMIAAbnormalInfomation>(nullptr,
            TEXT("/Game/MadeInAbyss/Core/Status/BP_AbnormalInfomation.BP_AbnormalInfomation"));
    }
    return Info ? Info->GetSetting(Index, bEnemySettings) : nullptr;
}

void UMIAAbnormalState::ApplyDefaultState(int32 Index) {
    const int32 Bit = 1 << Index;
    if (ActiveStateMask & Bit) return;
    ActiveStateMask |= Bit;
    const auto* Row = StatusRow(Index);
    if (!Row) return;
    const float Scale = Index >= 3 && ResistanceRates.IsValidIndex(Index) ? ResistanceRates[Index] : 1.f;
    if (Timer.IsValidIndex(Index)) Timer[Index] = Row->EffectTime == -1.f ? -1.f : Row->EffectTime * Scale;
    if (Index < 3 && Row->LifeDecreaseRatio > 0.f) LifeDecreaseCooldown = Row->LifeDecreaseInterval;
}
