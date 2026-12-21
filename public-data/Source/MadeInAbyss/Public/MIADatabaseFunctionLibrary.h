#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "EAccEffectKind.h"
#include "EDefeatRewardKind.h"
#include "EItemKind.h"
#include "EPBCategory.h"
#include "ERetailersKind.h"
#include "ESyntheticCategory.h"
#include "EWeaponKind.h"
#include "EWhistleRank.h"
#include "IconMessageInfomation.h"
#include "MIAAccessoryEffect.h"
#include "MIACharacterInfomation.h"
#include "MIACookingRecipeInfo.h"
#include "MIAEventMessage.h"
#include "MIAFishInfomation.h"
#include "MIAItem.h"
#include "MIAItemBPInfo.h"
#include "MIAItemInfomation.h"
#include "MIALvParameter.h"
#include "MIAMapChangeCost.h"
#include "MIAMapInfomation.h"
#include "MIAMappingAreaInfo.h"
#include "MIAModularCharaInfo.h"
#include "MIAMonsterInfomation.h"
#include "MIAPictureBookInfo.h"
#include "MIAQuestInfo.h"
#include "MIARecoveryInfo.h"
#include "MIASkillInfomation.h"
#include "MIASupporterInfo.h"
#include "MIASupporterVoiceTable.h"
#include "MIASyntheticItemInfo.h"
#include "MIAThrowingEffect.h"
#include "MIATutorialInfo.h"
#include "Engine/DataTable.h"
#include "MIADatabaseFunctionLibrary.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIADatabaseFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIADatabaseFunctionLibrary();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool NotEqual_MIAItem(const FMIAItem& A, const FMIAItem& B);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FMIAItem MakeMIAItem(const int32 ID, const int32 Num, const int32 Work);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsWeaponSlot(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsTutorialGid(const int32 Gid);
    
    UFUNCTION(BlueprintCallable)
    static int32 IsSynthesizeItem(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsShowWeight(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsShowGetRareEffect(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsShowBulletMark(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsShopDisplayWhistle(const ERetailersKind Retailers, const EWhistleRank Whistle);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsSettingItem(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsRelicItem(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsPictureBookProtist(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsItemThrownAway(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsItemShowNumber(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static bool IsInSubpack(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static bool IsImportantItem(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsExplorationUnionWhistle(const EWhistleRank Whistle);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsExistCostumeData(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsDurableValue(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsCuisineItem(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsAcceEffectMultiply(const EAccEffectKind Effect);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FIconMessageInfomation> InterpretIconMessage(const FString& Message);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static float GetWeaponOffensive(const int32 ID, const int32 BulletID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetWeaponGideButtonIds(const int32 ID, const bool bAttention);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetTutorialListOfFlagNo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetTutorialList();
    
    UFUNCTION(BlueprintCallable)
    static FMIATutorialInfo GetTutorialInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetTradePrice(const int32 ID, const bool bSell);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetSyntheticIdListByCategory(const ESyntheticCategory Category);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetSyntheticIdList();
    
    UFUNCTION(BlueprintCallable)
    static int32 GetSynthesizeItemIndex(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static void GetSupporterVoiceTable(FMIASupporterVoiceTable& VoiceTable, const int32 CharaID);
    
    UFUNCTION(BlueprintCallable)
    static FText GetSupporterName(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIALvParameter GetSupporterLvParameter(const int32 ID, const int32 Level);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetSkillIdList();
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetSameMonsterList(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetSameFishList(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetRelicIdList();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetRelicGradeIconId(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetQuestList();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FText GetProtistName(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetPictureBookList(const EPBCategory Category);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetPictureBookItemList(const bool bRelic);
    
    UFUNCTION(BlueprintCallable)
    static int32 GetNextLvNeedExp(const int32 Lv);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FText GetMonsterName(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetMonsterList();
    
    UFUNCTION(BlueprintCallable)
    static FMIAThrowingEffect GetMIAThrowingEffect(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIASyntheticItemInfo GetMIASyntheticItemInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIASupporterInfo GetMIASupporterInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIASkillInfomation GetMIASkillInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIAQuestInfo GetMIAQuestInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIAPictureBookInfo GetMIAPictureBookInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIAMonsterInfomation GetMIAMonsterInfomation(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIAModularCharaInfo GetMIAModularCharaInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FText GetMIAMapName(const int32 ID, const int32 SubId);
    
    UFUNCTION(BlueprintCallable)
    static FMIAMapInfomation GetMIAMapInfomation(const int32 ID, const int32 SubId);
    
    UFUNCTION(BlueprintCallable)
    static FText GetMIALocationDescription(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIAItemInfomation GetMIAItemInfomation(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIAItemBPInfo GetMIAItemBPInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIAFishInfomation GetMIAFishInfomation(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIACookingRecipeInfo GetMIACookingRecipeInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FText GetMIACharacterName(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIACharacterInfomation GetMIACharacterInfomation(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIAAccessoryEffect GetMIAAccessoryEffect(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetMapPointDepth(const int32 CurMapID, const int32 NextMapID, const int32 NextSubID);
    
    UFUNCTION(BlueprintCallable)
    static FMIAMappingAreaInfo GetMappingAreaInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetMapIdListInTheFloor(TArray<int32>& MapIdList, const int32 Floor);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FMIAMapChangeCost GetMapChangeCost(const int32 CurMapID, const int32 NextMapID, const int32 NextSubID);
    
    UFUNCTION(BlueprintCallable)
    static FMIALvParameter GetLvParameter(const int32 Lv);
    
    UFUNCTION(BlueprintCallable)
    static EWeaponKind GetItemWeaponKind(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetItemRelicExp(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FMIARecoveryInfo GetItemRecoveryInfo(const FMIAItem& Item);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FText GetItemName(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetItemIndex(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetItemIdList();
    
    UFUNCTION(BlueprintCallable)
    static int32 GetItemIconId(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FMIAItem> GetInterDeviceDefeatRewardList(const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetFishList();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FMIAMapChangeCost GetFastTravelCost(const int32 Layer);
    
    UFUNCTION(BlueprintCallable)
    static FMIAEventMessage GetEventMessage(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetEquipAccessoryMax(const EWhistleRank Whistle);
    
    UFUNCTION(BlueprintCallable)
    static float GetEnemyBitingTime(const int32 ItemId);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static float GetDurableRate(const FMIAItem& Item);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetDisplayItemList(const ERetailersKind ShopKind, const EWhistleRank Whistle);
    
    UFUNCTION(BlueprintCallable)
    static EItemKind GetDetailIconItemKind(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FMIAItem> GetDefeatRewardList(const int32 Floor, const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FMIAItem> GetDefeatRewardItemList(const EDefeatRewardKind Kind, const int32 Floor, const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetDefeatRewardIdList(const int32 Floor);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetCookingRecipetList();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetCookingRecipeIndex(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetCookingMakeSeNo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FText GetConvQuestExplanation(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TArray<int32> GetCharacterList();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetCharacterIndex(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool EqualEqual_MIAItem(const FMIAItem& A, const FMIAItem& B);
    
    UFUNCTION(BlueprintCallable)
    static EItemKind ConvertItemKindFromWeaponKind(const EWeaponKind WpKind);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool CanUseItem(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool CanCancelQuest(const int32 ID);

public:
    // Matching row structures are validated before interpreting cooked table data.
    template<class T>
    static TArray<T> ReadRows(const TCHAR* ShortName) {
        TArray<T> Result;
        if (!IsInGameThread()) return Result;
        const FString Path = FString::Printf(TEXT("/Game/MadeInAbyss/Core/Database/DT_%s.DT_%s"), ShortName, ShortName);
        auto* Table = LoadObject<UDataTable>(nullptr, *Path, nullptr, LOAD_NoWarn);
        if (!Table || Table->GetRowStruct() != T::StaticStruct()) return Result;
        Result.Reserve(Table->GetRowMap().Num());
        for (const auto& Entry : Table->GetRowMap()) {
            if (Entry.Value) Result.Add(*reinterpret_cast<const T*>(Entry.Value));
        }
        return Result;
    }
};

