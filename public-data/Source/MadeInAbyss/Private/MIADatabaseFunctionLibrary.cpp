#include "MIADatabaseFunctionLibrary.h"
#include "Engine/DataTable.h"
#include "MIALvParameter.h"
#include "MIAGameInstance.h"
#include "MIADefeatReward.h"
#include "MIALocationDescription.h"
#include "MIAWeaponGuideInfo.h"
#include "MIAPictureBookInfo.h"
#include "MIAPlayerBase.h"
#include "MIACharacterStatus.h"
#include "Kismet/GameplayStatics.h"
#include "MIAThrowingEffect.h"
#include "MIAFishInfomation.h"
#include "MIAEnemyBaitInfo.h"
#include "MIAInterDeviceReward.h"
#include "MIASupporterVoiceInfo.h"
#include "MIASupporterVoiceInfos.h"
#include "Misc/Parse.h"


namespace MIARows {
template<typename T>
const T* Find(const TCHAR* Asset, const FString& Key) {
    if (!IsInGameThread()) return nullptr;
    const UDataTable* Table = LoadObject<UDataTable>(nullptr, Asset);
    return Table ? Table->FindRow<T>(FName(*Key), TEXT("MIA database"), false) : nullptr;
}

const FMIAItemInfomation* MIAItemInfomation(int32 ID) {
    return Find<FMIAItemInfomation>(TEXT("/Game/MadeInAbyss/Core/Database/DT_ItemInfomation.DT_ItemInfomation"), FString::Printf(TEXT("Item_%04d"), ID));
}

const FMIAMonsterInfomation* MIAMonsterInfomation(int32 ID) {
    return Find<FMIAMonsterInfomation>(TEXT("/Game/MadeInAbyss/Core/Database/DT_MonsterInfomation.DT_MonsterInfomation"), FString::Printf(TEXT("Mons_%04d"), ID));
}

const FMIACharacterInfomation* MIACharacterInfomation(int32 ID) {
    return Find<FMIACharacterInfomation>(TEXT("/Game/MadeInAbyss/Core/Database/DT_CharaInfomation.DT_CharaInfomation"), FString::Printf(TEXT("Chara_%03d"), ID));
}

const FMIAFishInfomation* MIAFishInfomation(int32 ID) {
    return Find<FMIAFishInfomation>(TEXT("/Game/MadeInAbyss/Core/Database/DT_FishInfomation.DT_FishInfomation"), FString::Printf(TEXT("Fish_%04d"), ID));
}

const FMIAAccessoryEffect* MIAAccessoryEffect(int32 ID) {
    return Find<FMIAAccessoryEffect>(TEXT("/Game/MadeInAbyss/Core/Database/DT_AccessoryEffect.DT_AccessoryEffect"), FString::Printf(TEXT("AccEff_%04d"), ID));
}

const FMIACookingRecipeInfo* MIACookingRecipeInfo(int32 ID) {
    return Find<FMIACookingRecipeInfo>(TEXT("/Game/MadeInAbyss/Core/Database/DT_CookingRecipe.DT_CookingRecipe"), FString::Printf(TEXT("Recipe_%04d"), ID));
}

const FMIAModularCharaInfo* MIAModularCharaInfo(int32 ID) {
    return Find<FMIAModularCharaInfo>(TEXT("/Game/MadeInAbyss/Core/Database/DT_ModularCharaInfo.DT_ModularCharaInfo"), FString::Printf(TEXT("CharaBP_%04d"), ID));
}

const FMIAQuestInfo* MIAQuestInfo(int32 ID) {
    return Find<FMIAQuestInfo>(TEXT("/Game/MadeInAbyss/Core/Database/DT_QuestInfomation.DT_QuestInfomation"), FString::Printf(TEXT("Quest_%03d"), ID));
}

const FMIASkillInfomation* MIASkillInfo(int32 ID) {
    return Find<FMIASkillInfomation>(TEXT("/Game/MadeInAbyss/Core/Database/DT_SkillInfomation.DT_SkillInfomation"), FString::Printf(TEXT("Skill_%04d"), ID));
}

const FMIASupporterInfo* MIASupporterInfo(int32 ID) {
    return Find<FMIASupporterInfo>(TEXT("/Game/MadeInAbyss/Core/Database/DT_SupporterInfo.DT_SupporterInfo"), FString::Printf(TEXT("Support_%03d"), ID));
}

const FMIASyntheticItemInfo* MIASyntheticItemInfo(int32 ID) {
    return Find<FMIASyntheticItemInfo>(TEXT("/Game/MadeInAbyss/Core/Database/DT_SyntheticItem.DT_SyntheticItem"), FString::Printf(TEXT("Synthesis_%03d"), ID));
}

const FMIAMapInfomation* MIAMapInfomation(int32 ID, int32 SubId) {
    return Find<FMIAMapInfomation>(TEXT("/Game/MadeInAbyss/Core/Database/DT_MapInfomation.DT_MapInfomation"), FString::Printf(TEXT("Map_%02d%02d"), ID, SubId));
}

const FMIAMappingAreaInfo* MappingAreaInfo(int32 ID) {
    return Find<FMIAMappingAreaInfo>(TEXT("/Game/MadeInAbyss/Core/Database/DT_MappingAreaInfo.DT_MappingAreaInfo"), FString::Printf(TEXT("Map%02d"), ID));
}

const FMIATutorialInfo* TutorialInfo(int32 ID) {
    return Find<FMIATutorialInfo>(TEXT("/Game/MadeInAbyss/Core/Database/DT_TutorialInfo.DT_TutorialInfo"), FString::Printf(TEXT("Tutorial_%03d"), ID));
}

bool HasKind(const FMIAItemInfomation& Row, EItemKind Kind) {
    return Row.Kind == Kind || Row.Kind2 == Kind;
}

int32 Durability(const FMIAItemInfomation& Row) {
    EItemKind Weapon = EItemKind::IK_Not;
    for (int32 I = int32(EItemKind::IK_Pickel); I <= int32(EItemKind::IK_FireCannon); ++I) {
        if (HasKind(Row, EItemKind(I))) {
            Weapon = EItemKind(I);
            break;
        }
    }
    if (Weapon == EItemKind::IK_Pickel || Weapon == EItemKind::IK_Bow ||
        Weapon == EItemKind::IK_Gun || Weapon == EItemKind::IK_Machete ||
        HasKind(Row, EItemKind::IK_FishingRod)) {
        if (Row.GeneralValue > 0.f) return FMath::TruncToInt(Row.GeneralValue * 100.f);
    }
    return -1;
}
}

UMIADatabaseFunctionLibrary::UMIADatabaseFunctionLibrary() {
}

bool UMIADatabaseFunctionLibrary::NotEqual_MIAItem(const FMIAItem& A, const FMIAItem& B) {
    return !EqualEqual_MIAItem(A, B);
}

FMIAItem UMIADatabaseFunctionLibrary::MakeMIAItem(const int32 ID, const int32 Num, const int32 Work) {
    FMIAItem Result;
    Result.ID = ID;
    Result.Num = Num;
    Result.Work = Work;
    if (Work == -1) {
        if (const auto* Info = MIARows::MIAItemInfomation(ID)) Result.Work = MIARows::Durability(*Info);
    }
    return Result;
}

bool UMIADatabaseFunctionLibrary::IsWeaponSlot(const int32 ID) {
    const auto* Row = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Row && (Row->SlotCategory == ESlotCategory::SCA_Weapon);
}

bool UMIADatabaseFunctionLibrary::IsTutorialGid(const int32 Gid) {
    for (const auto& Row : ReadRows<FMIATutorialInfo>(TEXT("TutorialInfo"))) if (Row.Gid == Gid) return true;
    return false;
}

int32 UMIADatabaseFunctionLibrary::IsSynthesizeItem(const int32 ID) {
    const auto* Row = MIARows::MIAItemInfomation(ID);
    if (!Row) return INDEX_NONE;
    if (MIARows::HasKind(*Row, EItemKind::IK_Cuisine)) {
        if (!GetCookingRecipetList().Contains(ID)) return INDEX_NONE;
        const auto* Recipe = MIARows::MIACookingRecipeInfo(ID);
        return Recipe && Recipe->skillId != 1000 ? Recipe->skillId : INDEX_NONE;
    }
    for (const auto& Entry : ReadRows<FMIASyntheticItemInfo>(TEXT("SyntheticItem"))) {
        if (Entry.Synthesis == ID) return Entry.skillId;
    }
    return INDEX_NONE;
}

bool UMIADatabaseFunctionLibrary::IsShowWeight(const int32 ID) {
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item && Item->Weight > 0 && !MIARows::HasKind(*Item, EItemKind::IK_Important);
}

bool UMIADatabaseFunctionLibrary::IsShowGetRareEffect(const int32 ID) {
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item && MIARows::HasKind(*Item, EItemKind::IK_Relic) && Item->Grade < 4;
}

bool UMIADatabaseFunctionLibrary::IsShowBulletMark(const int32 ID) {
    const auto* Row = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Row && (MIARows::HasKind(*Row, EItemKind::IK_Bullet) || MIARows::HasKind(*Row, EItemKind::IK_Arrow));
}

bool UMIADatabaseFunctionLibrary::IsShopDisplayWhistle(const ERetailersKind Retailers, const EWhistleRank Whistle) {
    for (const auto& Row : ReadRows<FMIAItemInfomation>(TEXT("ItemInfomation"))) {
        if (Row.Retailers == Retailers && Row.ReleaseCondition == static_cast<int32>(Whistle)) return true;
    }
    return false;
}

bool UMIADatabaseFunctionLibrary::IsSettingItem(const int32 ID) {
    const auto* Row = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Row && (MIARows::HasKind(*Row, EItemKind::IK_Arrow) || MIARows::HasKind(*Row, EItemKind::IK_Bullet) || MIARows::HasKind(*Row, EItemKind::IK_FishingBait));
}

bool UMIADatabaseFunctionLibrary::IsRelicItem(const int32 ID) {
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item && MIARows::HasKind(*Item, EItemKind::IK_Relic);
}

bool UMIADatabaseFunctionLibrary::IsPictureBookProtist(const int32 ID) {
    for (const auto& Row : ReadRows<FMIAPictureBookInfo>(TEXT("PBProtistInfo"))) if (Row.ID == ID) return true;
    return false;
}

bool UMIADatabaseFunctionLibrary::IsItemThrownAway(const int32 ID) {
    const auto* Row = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Row && ((Row->Property & (1 << 3)) == 0);
}

bool UMIADatabaseFunctionLibrary::IsItemShowNumber(const int32 ID) {
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item && Item->MaxHave > 1;
}

bool UMIADatabaseFunctionLibrary::IsInSubpack(const int32 ID) {
    return false;
}

bool UMIADatabaseFunctionLibrary::IsImportantItem(const int32 ID) {
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item && MIARows::HasKind(*Item, EItemKind::IK_Important);
}

bool UMIADatabaseFunctionLibrary::IsExplorationUnionWhistle(const EWhistleRank Whistle) {
    for (const auto& Row : ReadRows<FMIAQuestInfo>(TEXT("QuestInfomation"))) {
        if (Row.Terms == EQuestTerms::QT_ExplorationUnion && Row.Whistle == Whistle) return true;
    }
    return false;
}

bool UMIADatabaseFunctionLibrary::IsExistCostumeData(const int32 ID) {
    const auto* Row = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    if (!Row) return false;
    auto IsCostume = [](EItemKind Kind) {
        return Kind >= EItemKind::IK_Hat && Kind <= EItemKind::IK_Shoes;
    };
    return IsCostume(Row->Kind) || IsCostume(Row->Kind2);
}

bool UMIADatabaseFunctionLibrary::IsDurableValue(const int32 ID) {
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item && MIARows::Durability(*Item) >= 0;
}

bool UMIADatabaseFunctionLibrary::IsCuisineItem(const int32 ID) {
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item && MIARows::HasKind(*Item, EItemKind::IK_Cuisine);
}

bool UMIADatabaseFunctionLibrary::IsAcceEffectMultiply(const EAccEffectKind Effect) {
    return Effect == EAccEffectKind::AEK_S_Stamina || Effect == EAccEffectKind::AEK_S_Satiety;
}

TArray<FIconMessageInfomation> UMIADatabaseFunctionLibrary::InterpretIconMessage(const FString& Message) {
    TArray<FIconMessageInfomation> Result;
    Result.Reserve(16);
    int32 Start = 0;
    const auto EmitText = [&](int32 End) {
        if (Start >= End) return;
        auto& Part = Result.AddDefaulted_GetRef();
        Part.ButtonId = INDEX_NONE;
        Part.Message = Message.Mid(Start, End - Start);
    };
    for (int32 I = 0; I + 2 < Message.Len(); ++I) {
        if (Message[I] != TEXT('@') || !FChar::IsHexDigit(Message[I + 1]) || !FChar::IsHexDigit(Message[I + 2])) continue;
        EmitText(I);
        const int32 Code = FParse::HexDigit(Message[I + 1]) * 16 + FParse::HexDigit(Message[I + 2]);
        auto& Icon = Result.AddDefaulted_GetRef();
        Icon.ButtonId = Code == 0xff ? 26 : Code == 0xfe ? 27 : Code;
        I += 2;
        Start = I + 1;
    }
    EmitText(Message.Len());
    return Result;
}

float UMIADatabaseFunctionLibrary::GetWeaponOffensive(const int32 ID, const int32 BulletID) {
    const auto* Weapon = MIARows::MIAItemInfomation(ID);
    if (!Weapon) return 0.f;
    for (int32 Index = 1; Index < static_cast<int32>(EWeaponKind::WK_Num); ++Index) {
        const EWeaponKind Kind = static_cast<EWeaponKind>(Index);
        const EItemKind ItemKind = ConvertItemKindFromWeaponKind(Kind);
        if (Weapon->Kind != ItemKind && Weapon->Kind2 != ItemKind) continue;
        switch (Kind) {
        case EWeaponKind::WK_Pickel:
        case EWeaponKind::WK_Machete:
            return Weapon->Offensive;
        case EWeaponKind::WK_Bow:
        case EWeaponKind::WK_Gun: {
            const auto* Ammo = BulletID > 0 ? MIARows::MIAItemInfomation(BulletID) : nullptr;
            return Weapon->Offensive + (Ammo ? Ammo->Offensive : 0.f);
        }
        default:
            return 0.f;
        }
    }
    return 0.f;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetWeaponGideButtonIds(const int32 ID, const bool bAttention) {
    const auto Item = GetMIAItemInfomation(ID);
    TArray<int32> Fallback;
    for (const auto& Guide : ReadRows<FMIAWeaponGuideInfo>(TEXT("WeaponGuideInfo"))) {
        if (Guide.bAttention != bAttention) continue;
        if (Guide.ItemId == ID && ID) return Guide.BtnIds;
        if (!Guide.ItemId && (Guide.itemKind == Item.Kind || Guide.itemKind == Item.Kind2)) Fallback = Guide.BtnIds;
    }
    return Fallback;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetTutorialListOfFlagNo(const int32 ID) {
    TArray<int32> Ids;
    for (const auto& Row : ReadRows<FMIATutorialInfo>(TEXT("TutorialInfo"))) if (Row.FlagNo == ID) Ids.Add(Row.ID);
    return Ids;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetTutorialList() {
    auto Rows = ReadRows<FMIATutorialInfo>(TEXT("TutorialInfo"));
    Rows.StableSort([](const FMIATutorialInfo& Left, const FMIATutorialInfo& Right) { return Left.SortId < Right.SortId; });
    TArray<int32> Ids;
    for (const auto& Row : Rows) Ids.Add(Row.ID);
    return Ids;
}

FMIATutorialInfo UMIADatabaseFunctionLibrary::GetTutorialInfo(const int32 ID) {
    const auto* Row = MIARows::TutorialInfo(ID);
    return Row ? *Row : FMIATutorialInfo{};
}

int32 UMIADatabaseFunctionLibrary::GetTradePrice(const int32 ID, const bool bSell) {
    const auto* Entry = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    if (!Entry) return 0;
    return bSell ? Entry->Price * 40 / 100 : Entry->Price;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetSyntheticIdListByCategory(const ESyntheticCategory Category) {
    if (Category == ESyntheticCategory::SC_Cuisine) return GetCookingRecipetList();
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIASyntheticItemInfo>(TEXT("SyntheticItem"))) {
        if (Row.Category == Category) Result.Add(Row.ID);
    }
    return Result;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetSyntheticIdList() {
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIASyntheticItemInfo>(TEXT("SyntheticItem"))) {
        Result.Add(Row.ID);
    }
    return Result;
}

int32 UMIADatabaseFunctionLibrary::GetSynthesizeItemIndex(const int32 ID) {
    const auto* Row = ID ? MIARows::MIASyntheticItemInfo(ID) : nullptr;
    return Row ? Row->Index : INDEX_NONE;
}

void UMIADatabaseFunctionLibrary::GetSupporterVoiceTable(FMIASupporterVoiceTable& VoiceTable, const int32 CharaID) {
    VoiceTable.LotTable.Empty();
    VoiceTable.LotTable.SetNum(static_cast<int32>(ESupporterVoiceKind::EnumMax));
    const auto* Instance = UMIAGameInstance::GetGameInstance();
    if (!Instance) return;
    for (const auto& Row : ReadRows<FMIASupporterVoiceInfo>(TEXT("SupporterVoiceInfo"))) {
        if (Row.CharaID != CharaID || Row.bIsHelloMode != Instance->bIsHelloMode) continue;
        const int32 Index = static_cast<int32>(Row.Kind);
        if (VoiceTable.LotTable.IsValidIndex(Index)) VoiceTable.LotTable[Index].VoiceInfo.Add(Row);
    }
}

FText UMIADatabaseFunctionLibrary::GetSupporterName(const int32 ID) {
    const auto* Supporter = MIARows::MIASupporterInfo(ID);
    return Supporter ? GetMIACharacterName(Supporter->CharaID) : FText::GetEmpty();
}

FMIALvParameter UMIADatabaseFunctionLibrary::GetSupporterLvParameter(const int32 ID, const int32 Level) {
    FMIALvParameter Result;
    Result.Life = 80.f;
    Result.Offensive = 25.f;
    Result.Defensive = 10.f;
    Result.NextExpPoint = 100;
    Result.SkillPoint = 0;
    const auto* Supporter = MIARows::MIASupporterInfo(ID);
    if (!Supporter) return Result;
    if (const auto* Row = MIARows::Find<FMIALvParameter>(TEXT("/Game/MadeInAbyss/Core/Database/DT_LvParameter.DT_LvParameter"), FString::Printf(TEXT("LvPara_%02d"), Level))) {
        Result = *Row;
    }
    Result.Life *= Supporter->AdjustLife;
    Result.Offensive *= Supporter->AdjustOffensive;
    Result.Defensive *= Supporter->AdjustDefensive;
    return Result;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetSkillIdList() {
    TArray<int32> Ids;
    for (const auto& Row : ReadRows<FMIASkillInfomation>(TEXT("SkillInfomation"))) Ids.Add(Row.ID);
    return Ids;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetSameMonsterList(const int32 ID) {
    if (ID == 1370 || ID == 1371) return {1370, 1371};
    return {};
}

TArray<int32> UMIADatabaseFunctionLibrary::GetSameFishList(const int32 ID) {
    switch (ID) {
    case 2010: case 2020: case 2030: return {2010, 2020, 2030};
    case 2040: case 2050: case 2060: return {2040, 2050, 2060};
    case 2070: case 2080: case 2090: return {2070, 2080, 2090};
    case 2120: case 2130: return {2120, 2130};
    case 2150: case 2160: case 2170: return {2150, 2160, 2170};
    default: return {ID};
    }
}

TArray<int32> UMIADatabaseFunctionLibrary::GetRelicIdList() {
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIAItemInfomation>(TEXT("ItemInfomation"))) {
        if (MIARows::HasKind(Row, EItemKind::IK_Relic)) Result.Add(Row.ID);
    }
    return Result;
}

int32 UMIADatabaseFunctionLibrary::GetRelicGradeIconId(const int32 ID) {
    const auto* Row = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Row && MIARows::HasKind(*Row, EItemKind::IK_Relic) && Row->Grade >= 1 && Row->Grade <= 6 ? 6 - Row->Grade : INDEX_NONE;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetQuestList() {
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIAQuestInfo>(TEXT("QuestInfomation"))) {
        Result.Add(Row.ID);
    }
    return Result;
}

FText UMIADatabaseFunctionLibrary::GetProtistName(const int32 ID) {
    if (ID >= 2000) {
        const auto* Fish = MIARows::MIAFishInfomation(ID);
        return Fish ? Fish->Name : FText::GetEmpty();
    }
    if (ID) {
        if (const auto* Monster = MIARows::MIAMonsterInfomation(ID)) return Monster->Name;
    }
    const auto* Fallback = MIARows::MIACharacterInfomation(560);
    return Fallback ? Fallback->Name : FText::GetEmpty();
}

TArray<int32> UMIADatabaseFunctionLibrary::GetPictureBookList(const EPBCategory Category) {
    if (Category != EPBCategory::PBC_Enemy && Category != EPBCategory::PBC_Character) {
        return GetPictureBookItemList(Category == EPBCategory::PBC_Relics);
    }
    TArray<int32> Result;
    const TCHAR* Table = Category == EPBCategory::PBC_Enemy ? TEXT("PBProtistInfo") : TEXT("PBCharaInfo");
    for (const auto& Row : ReadRows<FMIAPictureBookInfo>(Table)) Result.Add(Row.ID);
    return Result;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetPictureBookItemList(const bool bRelic) {
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIAItemInfomation>(TEXT("ItemInfomation"))) {
        if (Row.bPictureBook && MIARows::HasKind(Row, EItemKind::IK_Relic) == bRelic) Result.Add(Row.ID);
    }
    return Result;
}

int32 UMIADatabaseFunctionLibrary::GetNextLvNeedExp(const int32 Lv) {
    const auto* Row = MIARows::Find<FMIALvParameter>(TEXT("/Game/MadeInAbyss/Core/Database/DT_LvParameter.DT_LvParameter"),
        FString::Printf(TEXT("LvPara_%02d"), Lv));
    return Row ? Row->NextExpPoint : 0;
}

FText UMIADatabaseFunctionLibrary::GetMonsterName(const int32 ID) {
    if (!ID) return FText::GetEmpty();
    const auto* Monster = MIARows::MIAMonsterInfomation(ID);
    return Monster ? Monster->Name : GetMIACharacterName(ID);
}

TArray<int32> UMIADatabaseFunctionLibrary::GetMonsterList() {
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIAMonsterInfomation>(TEXT("MonsterInfomation"))) {
        Result.Add(Row.ID);
    }
    return Result;
}

FMIAThrowingEffect UMIADatabaseFunctionLibrary::GetMIAThrowingEffect(const int32 ID) {
    const auto* Effect = MIARows::Find<FMIAThrowingEffect>(TEXT("/Game/MadeInAbyss/Core/Database/DT_ThrowingEffect.DT_ThrowingEffect"),
        FString::Printf(TEXT("ThrowEff_%04d"), ID));
    if (Effect) return *Effect;
    FMIAThrowingEffect Result;
    Result.Stage = 1;
    return Result;
}

FMIASyntheticItemInfo UMIADatabaseFunctionLibrary::GetMIASyntheticItemInfo(const int32 ID) {
    const auto* Row = MIARows::MIASyntheticItemInfo(ID);
    return Row ? *Row : FMIASyntheticItemInfo{};
}

FMIASupporterInfo UMIADatabaseFunctionLibrary::GetMIASupporterInfo(const int32 ID) {
    const auto* Row = MIARows::MIASupporterInfo(ID);
    return Row ? *Row : FMIASupporterInfo{};
}

FMIASkillInfomation UMIADatabaseFunctionLibrary::GetMIASkillInfo(const int32 ID) {
    const auto* Row = MIARows::MIASkillInfo(ID);
    return Row ? *Row : FMIASkillInfomation{};
}

FMIAQuestInfo UMIADatabaseFunctionLibrary::GetMIAQuestInfo(const int32 ID) {
    const auto* Row = MIARows::MIAQuestInfo(ID);
    return Row ? *Row : FMIAQuestInfo{};
}

FMIAPictureBookInfo UMIADatabaseFunctionLibrary::GetMIAPictureBookInfo(const int32 ID) {
    const auto* Row = ID < 1000
        ? MIARows::Find<FMIAPictureBookInfo>(TEXT("/Game/MadeInAbyss/Core/Database/DT_PBCharaInfo.DT_PBCharaInfo"),
            FString::Printf(TEXT("PBChara_%04d"), ID))
        : MIARows::Find<FMIAPictureBookInfo>(TEXT("/Game/MadeInAbyss/Core/Database/DT_PBProtistInfo.DT_PBProtistInfo"),
            FString::Printf(TEXT("PBProtist_%04d"), ID));
    return Row ? *Row : FMIAPictureBookInfo{};
}

FMIAMonsterInfomation UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(const int32 ID) {
    const auto* Row = MIARows::MIAMonsterInfomation(ID);
    return Row ? *Row : FMIAMonsterInfomation{};
}

FMIAModularCharaInfo UMIADatabaseFunctionLibrary::GetMIAModularCharaInfo(const int32 ID) {
    const auto* Row = MIARows::MIAModularCharaInfo(ID);
    return Row ? *Row : FMIAModularCharaInfo{};
}

FText UMIADatabaseFunctionLibrary::GetMIAMapName(const int32 ID, const int32 SubId) {
    const auto* Row = MIARows::MIAMapInfomation(ID, SubId);
    return Row ? Row->Name : FText::GetEmpty();
}

FMIAMapInfomation UMIADatabaseFunctionLibrary::GetMIAMapInfomation(const int32 ID, const int32 SubId) {
    const auto* Row = MIARows::MIAMapInfomation(ID, SubId);
    return Row ? *Row : FMIAMapInfomation{};
}

FText UMIADatabaseFunctionLibrary::GetMIALocationDescription(const int32 ID) {
    const auto* Row = ID ? MIARows::Find<FMIALocationDescription>(TEXT("/Game/MadeInAbyss/Core/Database/DT_LocationDescription.DT_LocationDescription"), FString::Printf(TEXT("LDesc_%04d"),ID)) : nullptr;
    return Row ? Row->Explanation : FText::GetEmpty();
}

FMIAItemInfomation UMIADatabaseFunctionLibrary::GetMIAItemInfomation(const int32 ID) {
    const auto* Row = MIARows::MIAItemInfomation(ID);
    return Row ? *Row : FMIAItemInfomation{};
}

FMIAItemBPInfo UMIADatabaseFunctionLibrary::GetMIAItemBPInfo(const int32 ID) {
    const auto* Row = MIARows::Find<FMIAItemBPInfo>(
        TEXT("/Game/MadeInAbyss/Core/Database/DT_ItemBPInfo.DT_ItemBPInfo"),
        FString::Printf(TEXT("ItemBP_%04d"), ID));
    return Row ? *Row : FMIAItemBPInfo{};
}

FMIAFishInfomation UMIADatabaseFunctionLibrary::GetMIAFishInfomation(const int32 ID) {
    const auto* Row = MIARows::MIAFishInfomation(ID);
    return Row ? *Row : FMIAFishInfomation{};
}

FMIACookingRecipeInfo UMIADatabaseFunctionLibrary::GetMIACookingRecipeInfo(const int32 ID) {
    const auto* Row = MIARows::MIACookingRecipeInfo(ID);
    return Row ? *Row : FMIACookingRecipeInfo{};
}

FText UMIADatabaseFunctionLibrary::GetMIACharacterName(const int32 ID) {
    const auto* Character = MIARows::MIACharacterInfomation(ID);
    return Character ? Character->Name : FText::GetEmpty();
}

FMIACharacterInfomation UMIADatabaseFunctionLibrary::GetMIACharacterInfomation(const int32 ID) {
    const auto* Row = MIARows::MIACharacterInfomation(ID);
    return Row ? *Row : FMIACharacterInfomation{};
}

FMIAAccessoryEffect UMIADatabaseFunctionLibrary::GetMIAAccessoryEffect(const int32 ID) {
    const auto* Row = MIARows::MIAAccessoryEffect(ID);
    return Row ? *Row : FMIAAccessoryEffect{};
}

int32 UMIADatabaseFunctionLibrary::GetMapPointDepth(const int32 CurMapID, const int32 NextMapID, const int32 NextSubID) {
    const auto* Row = MIARows::MIAMapInfomation(CurMapID, 0);
    if (Row) {
        for (int32 Entry : Row->PointDepth) {
            if (Entry / 100000 == NextMapID * 100 + NextSubID) return Entry % 100000;
        }
    }
    return 0;
}

FMIAMappingAreaInfo UMIADatabaseFunctionLibrary::GetMappingAreaInfo(const int32 ID) {
    const auto* Row = MIARows::MappingAreaInfo(ID);
    return Row ? *Row : FMIAMappingAreaInfo{};
}

void UMIADatabaseFunctionLibrary::GetMapIdListInTheFloor(TArray<int32>& MapIdList, const int32 Floor) {
    MapIdList.Reset();
    for (int32 Map = 1; Map <= 50; ++Map) {
        const auto* Row = MIARows::MIAMapInfomation(Map, 0);
        if (Row && Row->Floor == Floor) MapIdList.Add(Map);
    }
}

FMIAMapChangeCost UMIADatabaseFunctionLibrary::GetMapChangeCost(const int32 CurMapID, const int32 NextMapID, const int32 NextSubID) {
    FMIAMapChangeCost Cost;
    Cost.bIsOK = true;
    Cost.Depth = GetMapPointDepth(CurMapID, NextMapID, NextSubID);
    auto* Instance = UMIAGameInstance::GetGameInstance();
    if (!Instance) return Cost;
    const auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(Instance, 0));
    const auto* Status = Player ? Player->StatusManager : nullptr;
    if (!Status) return Cost;
    const int32 Now = Instance->PlayMapNo >= 1 && Instance->PlayMapNo <= 50 ?
        FMath::RoundToInt(GetMIAMapInfomation(Instance->PlayMapNo, 0).Depth - Player->GetActorLocation().Z * .01f) : 0;
    const int32 Start = FMath::Min(Now, Cost.Depth);
    const int32 Last = FMath::Max(Now, Cost.Depth);
    static const float RankFactor[] = {1.f,1.f,1.f,.8f,.5f,.3f};
    const int32 Rank = FMath::Clamp(static_cast<int32>(Instance->PlayerAttribute.Whistle), 0, 5);
    const float Charge = (.025f * (Last - Start) + .475f * FMath::Max(0, Last - FMath::Max(Start, 12000))) * .01f * RankFactor[Rank];
    Cost.Life = Cost.Depth < Now ? FMath::RoundToInt(Status->GetMaxLife() * Charge) : 0;
    Cost.Satiety = FMath::RoundToInt(Status->Satiety * Charge);
    Cost.bIsOK = Cost.Life < Status->Life && Cost.Satiety <= Status->Satiety;
    return Cost;
}

FMIALvParameter UMIADatabaseFunctionLibrary::GetLvParameter(const int32 Lv) {
    const auto* Row = MIARows::Find<FMIALvParameter>(TEXT("/Game/MadeInAbyss/Core/Database/DT_LvParameter.DT_LvParameter"), FString::Printf(TEXT("LvPara_%02d"), Lv));
    return Row ? *Row : FMIALvParameter();
}

EWeaponKind UMIADatabaseFunctionLibrary::GetItemWeaponKind(const int32 ID) {
    if (ID <= 0) return EWeaponKind::WK_Not;
    const UDataTable* Items = LoadObject<UDataTable>(nullptr,
        TEXT("/Game/MadeInAbyss/Core/Database/DT_ItemInfomation.DT_ItemInfomation"));
    if (!Items) return EWeaponKind::WK_Not;
    const FName Key(*FString::Printf(TEXT("Item_%04d"), ID));
    const auto* Item = Items->FindRow<FMIAItemInfomation>(Key, TEXT("Damage weapon"), false);
    if (!Item) return EWeaponKind::WK_Not;
    for (int32 Kind = 1; Kind < static_cast<int32>(EWeaponKind::WK_Num); ++Kind) {
        const auto ItemKind = static_cast<EItemKind>(static_cast<int32>(EItemKind::IK_Pickel) + Kind - 1);
        if (Item->Kind == ItemKind || Item->Kind2 == ItemKind) return static_cast<EWeaponKind>(Kind);
    }
    return EWeaponKind::WK_Not;
}

int32 UMIADatabaseFunctionLibrary::GetItemRelicExp(const int32 ID) {
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item ? Item->RelicExp : 0;
}

FMIARecoveryInfo UMIADatabaseFunctionLibrary::GetItemRecoveryInfo(const FMIAItem& Item) {
    FMIARecoveryInfo Info;
    const auto* Row = MIARows::MIAItemInfomation(Item.ID);
    if (!Row || (!MIARows::HasKind(*Row, EItemKind::IK_Cuisine) && !(Row->Property & (1 << 5)))) return Info;
    if (const auto* Recipe = MIARows::MIACookingRecipeInfo(Item.ID)) {
        Info.Life = Recipe->RecoveryLife;
        Info.Satiety = Recipe->RecoverySatiety;
        Info.Stamina = Recipe->RecoveryStamina;
        Info.Detoxification = Recipe->Detoxification;
    }
    return Info;
}

FText UMIADatabaseFunctionLibrary::GetItemName(const int32 ID) {
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item ? Item->Name : FText::GetEmpty();
}

int32 UMIADatabaseFunctionLibrary::GetItemIndex(const int32 ID) {
    const auto* Row = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Row ? Row->Index : INDEX_NONE;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetItemIdList() {
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIAItemInfomation>(TEXT("ItemInfomation"))) {
        Result.Add(Row.ID);
    }
    return Result;
}

int32 UMIADatabaseFunctionLibrary::GetItemIconId(const int32 ID) {
    if (ID == -1) return 15;
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item ? Item->IconId : 0;
}

TArray<FMIAItem> UMIADatabaseFunctionLibrary::GetInterDeviceDefeatRewardList(const int32 Num) {
    auto Pool = ReadRows<FMIAInterDeviceReward>(TEXT("InterDeviceReward"));
    TArray<FMIAItem> Result;
    int32 TotalWeight = 0;
    int32 Eligible = 0;
    for (const auto& Row : Pool) {
        TotalWeight += Row.Probability;
        if (Row.Probability > 0 && Row.DropMax > 0) ++Eligible;
    }
    if (!Eligible || TotalWeight <= 0) return Result;
    // The native roll count is capped by eligible rows, even if a row can drop many times.
    const int32 Count = FMath::Min(Num, Eligible);
    for (int32 I = 0; I < Count; ++I) {
        int32 Roll = 1 + FMath::RandHelper(TotalWeight);
        for (auto& Row : Pool) {
            if (Roll <= Row.Probability && Row.DropMax > 0) {
                Result.Add(MakeMIAItem(Row.ItemId, 1, -1));
                if (--Row.DropMax == 0) {
                    TotalWeight -= Row.Probability;
                    Row.Probability = 0;
                }
                break;
            }
            Roll -= Row.Probability;
        }
    }
    return Result;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetFishList() {
    TArray<int32> Ids;
    for (const auto& Row : ReadRows<FMIAFishInfomation>(TEXT("FishInfomation"))) Ids.Add(Row.ID);
    return Ids;
}

FMIAMapChangeCost UMIADatabaseFunctionLibrary::GetFastTravelCost(const int32 Layer) {
    static const int32 Routes[][2] = {{60,1},{9,10},{19,21},{29,30},{38,39}};
    if (Layer >= 1 && Layer <= 5) return GetMapChangeCost(Routes[Layer - 1][0], Routes[Layer - 1][1], 0);
    FMIAMapChangeCost Cost;
    Cost.bIsOK = true;
    return Cost;
}

FMIAEventMessage UMIADatabaseFunctionLibrary::GetEventMessage(const int32 ID) {
    const auto* Row = MIARows::Find<FMIAEventMessage>(TEXT("/Game/MadeInAbyss/Core/Database/DT_EventMessage.DT_EventMessage"), FString::FromInt(ID));
    return Row ? *Row : FMIAEventMessage();
}

int32 UMIADatabaseFunctionLibrary::GetEquipAccessoryMax(const EWhistleRank Whistle) {
    switch (Whistle) {
    case EWhistleRank::WR_Red: return 2;
    case EWhistleRank::WR_Blue: return 4;
    case EWhistleRank::WR_Moon: return 6;
    case EWhistleRank::WR_Black: return 8;
    case EWhistleRank::WR_White: return 12;
    default: return 0;
    }
}

float UMIADatabaseFunctionLibrary::GetEnemyBitingTime(const int32 ItemId) {
    const auto* Row = MIARows::Find<FMIAEnemyBaitInfo>(
        TEXT("/Game/MadeInAbyss/Core/Database/DT_EnemyBait.DT_EnemyBait"),
        FString::Printf(TEXT("Bait_%04d"), ItemId));
    return Row ? Row->BitingTime : -1.f;
}

float UMIADatabaseFunctionLibrary::GetDurableRate(const FMIAItem& Item) {
    const auto* Info = Item.ID ? MIARows::MIAItemInfomation(Item.ID) : nullptr;
    const int32 Maximum = Info ? MIARows::Durability(*Info) : -1;
    return Maximum > 0 ? FMath::Clamp(float(Item.Work) / Maximum, 0.f, 1.f) : 1.f;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetDisplayItemList(const ERetailersKind ShopKind, const EWhistleRank Whistle) {
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIAItemInfomation>(TEXT("ItemInfomation"))) {
        if (Row.Retailers == ShopKind && Row.ReleaseCondition != 0 && Row.ReleaseCondition <= static_cast<int32>(Whistle)) Result.Add(Row.ID);
    }
    return Result;
}

EItemKind UMIADatabaseFunctionLibrary::GetDetailIconItemKind(const int32 ID) {
    const auto* Row = MIARows::MIAItemInfomation(ID);
    if (!Row) return EItemKind::IK_Not;
    for (int32 I = 1; I < static_cast<int32>(EWeaponKind::WK_Num); ++I) {
        const auto Type = ConvertItemKindFromWeaponKind(static_cast<EWeaponKind>(I));
        if (MIARows::HasKind(*Row, Type)) return Type;
    }
    return Row->Kind;
}

TArray<FMIAItem> UMIADatabaseFunctionLibrary::GetDefeatRewardList(const int32 Floor, const int32 Num) {
    TArray<FMIAItem> Result;
    const auto Pool = GetDefeatRewardIdList(Floor);
    if (!Pool.Num()) return Result;
    for (int32 I = 0; I < Num; ++I) {
        const int32 Chosen = Pool[FMath::RandHelper(Pool.Num())];
        auto* Existing = Result.FindByPredicate([Chosen](const FMIAItem& Entry) { return Entry.ID == Chosen; });
        if (Existing) ++Existing->Num;
        else Result.Add(MakeMIAItem(Chosen, 1, -1));
    }
    return Result;
}

TArray<FMIAItem> UMIADatabaseFunctionLibrary::GetDefeatRewardItemList(const EDefeatRewardKind Kind, const int32 Floor, const int32 Num) {
    TArray<FMIAItem> Result;
    if (static_cast<uint8>(Kind) == 0 || Num <= 0) return Result;
    TArray<int32> Pool;
    for (const auto& Row : ReadRows<FMIADefeatReward>(TEXT("DefeatReward"))) {
        if (Row.Floor == (static_cast<uint8>(Kind) == 1 ? Floor : 0) && Row.ItemId > 0) Pool.Add(Row.ItemId);
    }
    for (int32 I = 0; I < Num && Pool.Num() > 0; ++I) Result.Add(MakeMIAItem(Pool[FMath::RandHelper(Pool.Num())],1,-1));
    return Result;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetDefeatRewardIdList(const int32 Floor) {
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIADefeatReward>(TEXT("DefeatReward"))) {
        if (Row.Floor == Floor) Result.Add(Row.ItemId);
    }
    return Result;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetCookingRecipetList() {
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIACookingRecipeInfo>(TEXT("CookingRecipe"))) {
        if (Row.skillId != 1000) Result.Add(Row.ID);
    }
    return Result;
}

int32 UMIADatabaseFunctionLibrary::GetCookingRecipeIndex(const int32 ID) {
    const auto* Row = ID ? MIARows::MIACookingRecipeInfo(ID) : nullptr;
    return Row ? Row->Index : INDEX_NONE;
}

int32 UMIADatabaseFunctionLibrary::GetCookingMakeSeNo(const int32 ID) {
    const auto* Recipe = ID ? MIARows::MIACookingRecipeInfo(ID) : nullptr;
    return Recipe ? Recipe->MakeSeNo : 0;
}

FText UMIADatabaseFunctionLibrary::GetConvQuestExplanation(const int32 ID) {
    return GetMIAQuestInfo(ID).Explanation;
}

TArray<int32> UMIADatabaseFunctionLibrary::GetCharacterList() {
    TArray<int32> Result;
    for (const auto& Row : ReadRows<FMIACharacterInfomation>(TEXT("CharaInfomation"))) {
        Result.Add(Row.ID);
    }
    return Result;
}

int32 UMIADatabaseFunctionLibrary::GetCharacterIndex(const int32 ID) {
    const auto* Row = ID ? MIARows::MIACharacterInfomation(ID) : nullptr;
    return Row ? Row->Index : INDEX_NONE;
}

bool UMIADatabaseFunctionLibrary::EqualEqual_MIAItem(const FMIAItem& A, const FMIAItem& B) {
    return A.ID == B.ID && A.Num == B.Num && A.Work == B.Work && A.EquipWork == B.EquipWork;
}

EItemKind UMIADatabaseFunctionLibrary::ConvertItemKindFromWeaponKind(const EWeaponKind WpKind) {
    const int32 Index = static_cast<int32>(WpKind) - static_cast<int32>(EWeaponKind::WK_Pickel);
    return Index >= 0 && Index < 7
        ? static_cast<EItemKind>(static_cast<int32>(EItemKind::IK_Pickel) + Index)
        : EItemKind::IK_Not;
}

bool UMIADatabaseFunctionLibrary::CanUseItem(const int32 ID) {
    const auto* Item = ID ? MIARows::MIAItemInfomation(ID) : nullptr;
    return Item && (Item->Property & 1) != 0;
}

bool UMIADatabaseFunctionLibrary::CanCancelQuest(const int32 ID) {
    return false;
}


