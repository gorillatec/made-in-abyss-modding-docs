#include "MIASkillControl.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIACharacterStatus.h"
#include "MIAGameInstance.h"
#include "MIABackPackComponent.h"

UMIASkillControl::UMIASkillControl() {
    this->CanReleasedFlags.AddDefaulted(32);
}

bool UMIASkillControl::IsReleasedSkill(const int32 ID) const {
    const auto* Attr = SkillAttribute();
    return Attr && ID >= 0 && Attr->SkillManager.ReleaseFlags.IsValidIndex(ID/8) && (Attr->SkillManager.ReleaseFlags[ID/8] & (1 << (ID & 7))) != 0;
}

void UMIASkillControl::Initialize(UMIACharacterStatus* InStatus, const bool bInIsAbyss) {
    SkillStatus = InStatus;
    bSkillAbyss = bInIsAbyss;
    UpdateUnlocks();
}

void UMIASkillControl::GetSkillState(const int32 ID, int32& TabIdx, ESkillPlateState& State) {
    State = IsReleasedSkill(ID) ? ESkillPlateState::SPS_Mastery :
        CanReleaseSkill(ID) ? ESkillPlateState::SPS_Learnable : ESkillPlateState::SPS_Unlearnded;
    TabIdx = FMath::Max(0, int32(UMIADatabaseFunctionLibrary::GetMIASkillInfo(ID).Category) - 1);
}

void UMIASkillControl::GetSkillManagerInfo(int32& NowPt, int32& RelNum) const {
    auto* Attr = SkillAttribute();
    NowPt = Attr ? Attr->SkillManager.SkillPoint : 0;
    RelNum = 0;
    if (Attr) for (uint8 Byte : Attr->SkillManager.ReleaseFlags) for (; Byte; Byte &= Byte - 1) ++RelNum;
}

int32 UMIASkillControl::GetBackpackId() const {
    auto* Game = UMIAGameInstance::GetGameInstance();
    return Game ? Game->BackPackContents.ID : 0;
}

bool UMIASkillControl::CanReleaseSkill(const int32 ID) const {
    return ID >= 0 && CanReleasedFlags.IsValidIndex(ID / 8) && (CanReleasedFlags[ID / 8] & (1 << (ID & 7))) != 0;
}

ESkillEffectKind UMIASkillControl::AcquireSkill(const int32 ID) {
    auto* Attr = SkillAttribute();
    if (!Attr || !CanReleaseSkill(ID) || IsReleasedSkill(ID)) return ESkillEffectKind::SEK_None;
    const auto Skill = UMIADatabaseFunctionLibrary::GetMIASkillInfo(ID);
    auto& Manager = Attr->SkillManager;
    if (!Skill.ID || Manager.SkillPoint < Skill.NeedPoint) return ESkillEffectKind::SEK_None;
    Manager.SkillPoint -= Skill.NeedPoint;
    if (Manager.ReleaseFlags.Num() <= ID/8) Manager.ReleaseFlags.SetNumZeroed(ID/8 + 1);
    Manager.ReleaseFlags[ID/8] |= 1 << (ID & 7);
    UpdateUnlocks();
    Manager.OnReleasedSkillDelegate.Broadcast(ID);
    return ESkillEffectKind(Skill.EffectId);
}

FMIACharacterAttribute* UMIASkillControl::SkillAttribute() const {
    if (bSkillAbyss) return SkillStatus.IsValid() ? &SkillStatus->Attribute : nullptr;
    auto* Game = UMIAGameInstance::GetGameInstance();
    return Game ? &Game->PlayerAttribute : nullptr;
}
void UMIASkillControl::UpdateUnlocks() {
    CanReleasedFlags.Reset();
    const auto* Attr = SkillAttribute();
    if (!Attr) return;
    for (const auto& Row : UMIADatabaseFunctionLibrary::ReadRows<FMIASkillInfomation>(TEXT("SkillInfomation"))) {
        if (Row.ID < 0 || Row.ID > 65535 || Row.NeedWhistle > Attr->Whistle || IsReleasedSkill(Row.ID)) continue;
        if (Row.ReleaseConditionSkills.ContainsByPredicate([this](int32 Id){ return Id && !IsReleasedSkill(Id); })) continue;
        if (Row.ID/8 >= CanReleasedFlags.Num()) CanReleasedFlags.SetNumZeroed(Row.ID/8 + 1);
        CanReleasedFlags[Row.ID/8] |= 1 << (Row.ID & 7);
    }
}
