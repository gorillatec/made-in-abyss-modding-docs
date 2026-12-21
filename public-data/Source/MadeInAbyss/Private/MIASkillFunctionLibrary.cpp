#include "MIASkillFunctionLibrary.h"
#include "Kismet/GameplayStatics.h"
#include "MIAPlayerBase.h"
#include "MIACharacterStatus.h"
#include "MIAGameInstance.h"
#include "MIABackPackComponent.h"

UMIASkillFunctionLibrary::UMIASkillFunctionLibrary() {
}

void UMIASkillFunctionLibrary::ReflectSkillEffect(const UObject* WorldContextObject, const ESkillEffectKind Effect, const bool bIsAbyss) {
    auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(WorldContextObject, 0));
    auto* Status = Player ? Player->StatusManager : nullptr;
    if (!Status) return;
    if (!bIsAbyss) {
        if (auto* Game = UMIAGameInstance::GetGameInstance()) Status->UpdateOrthParamater(Game->PlayerAttribute);
    } else if (Player->BackpackComponent && Effect == ESkillEffectKind::SEK_Load_Weight_Increase_Rate) {
        Player->BackpackComponent->BackPack.WeightIncreaseRate = Status->GetSkillNewEffectValue(Effect, ESkillSubCategory(0));
    } else Status->UpdateAllSettingItemList();
}

void UMIASkillFunctionLibrary::GetSkillKindIconId(const ESkillKind Kind, const int32 Rank, int32& IconId, bool& bShowRank) {
    bShowRank = true;
    switch (static_cast<uint8>(Kind)) {
    case 10: IconId = 9; break;
    case 11: IconId = 1; break;
    case 12: IconId = 13; break;
    case 13: IconId = 8; break;
    case 14: IconId = 11; break;
    case 16: IconId = 7; break;
    case 17: IconId = 6; break;
    case 18: IconId = 10; break;
    case 19: IconId = 14; break;
    case 20: IconId = 2; break;
    case 21: IconId = 5; break;
    case 22: IconId = 12; break;
    case 23: IconId = 3; break;
    case 24: IconId = 4; break;
    case 30: IconId = Rank == 2 ? 16 : 15; break;
    case 31: IconId = Rank == 2 ? 18 : 17; break;
    case 32: IconId = 19; break;
    case 33: IconId = 20; break;
    case 35: IconId = Rank == 2 ? 22 : 21; break;
    case 36: IconId = Rank == 2 ? 24 : 23; break;
    default: IconId = 0; break;
    }
}

ESkillSubCategory UMIASkillFunctionLibrary::ConvertWeaponKind2SkillSubCate(const EWeaponKind WpKind) {
    switch (WpKind) {
    case EWeaponKind::WK_Pickel: return ESkillSubCategory::SSC_Pickel;
    case EWeaponKind::WK_Bow: return ESkillSubCategory::SSC_Bow;
    case EWeaponKind::WK_Gun: return ESkillSubCategory::SSC_Gun;
    case EWeaponKind::WK_Machete: return ESkillSubCategory::SSC_Machete;
    default: return ESkillSubCategory::SSC_None;
    }
}

ESkillKind UMIASkillFunctionLibrary::ConvertWeaponKind2SkillKind(const EWeaponKind WpKind) {
    return ESkillKind::SK_None;
}


