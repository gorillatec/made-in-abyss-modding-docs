#pragma once
#include "CoreMinimal.h"
// Vector2D is supplied by CoreMinimal.h
#include "Kismet/BlueprintFunctionLibrary.h"
#include "EItemDetailCategory.h"
#include "EItemKind.h"
#include "EItemRefineKind.h"
#include "EItemSortKind.h"
#include "EItemSortOrder.h"
#include "EMenuItemTabKind.h"
#include "ESelectItemKind.h"
#include "ESkillKind.h"
#include "ESkillSubCategory.h"
#include "EStorageSite.h"
#include "EWhistleRank.h"
#include "MIABacklog.h"
#include "MIAEvacuateItemList.h"
#include "MIAItem.h"
#include "MIAItemRingMenuInfo.h"
#include "MIAMenuItemInfo.h"
#include "MIASyntheticInfo.h"
#include "MIAMenuFunctionLibrary.generated.h"

class AActor;
class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAMenuFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIAMenuFunctionLibrary();

    UFUNCTION(BlueprintCallable)
    static void ItemRingListShowControl(const int32 ItemId, const FMIAItemRingMenuInfo& MenuInfo, bool& bIsList, EItemKind& itemKind, TArray<FMIAItem>& ListItems);
    
    UFUNCTION(BlueprintCallable)
    static void InitSynthesizeInfo(UPARAM(Ref) FMIASyntheticInfo& Info);
    
    UFUNCTION(BlueprintCallable)
    static void InitEvacuateInfo(UPARAM(Ref) FMIAEvacuateItemList& Info);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static EMenuItemTabKind GetTabKindFromStorageSite(const EStorageSite Site);
    
    UFUNCTION(BlueprintCallable)
    static void GetSupporterParameter(const int32 ID, const AActor* Actor, float& MaxHealth, float& Health, float& Rate, int32& Offensive, int32& AddOffensive, int32& Defensive, int32& AddDefensive);
    
    UFUNCTION(BlueprintCallable)
    static void GetSupporterInfomation(const int32 ID, const AActor* Actor, FText& Name, int32& CharaID, EWhistleRank& Whistle, int32& skillId, int32& Level, int32& Exp, int32& NextExp);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static EStorageSite GetStorageSiteFromTabKind(const EMenuItemTabKind Kind);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetSkillIconId(const ESkillSubCategory SubCate);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static float GetRingMenuMouseDeadZone();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetRefineKindNum();
    
    UFUNCTION(BlueprintCallable)
    static TArray<EItemRefineKind> GetRefineKindList(const TArray<uint8>& Bits);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FText> GetProtistHabitatText(const TArray<int32>& Habitat, const int32 ShowNum, const int32 LineMax);
    
    UFUNCTION(BlueprintCallable)
    static FMIABacklog GetLogMessage(const int32 ID, const int32 Work);
    
    UFUNCTION(BlueprintCallable)
    static EItemDetailCategory GetItemDetailCategory(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetCustomInfoFromSelect(const ESelectItemKind Kind, const int32 Index, EItemRefineKind& RefKind, EItemSortKind& SortKind, EItemSortOrder& Order);
    
    UFUNCTION(BlueprintCallable)
    static float GetCompareParam(const int32 OrgId, const int32 TrgId);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static ESkillKind ConvSkillKindFromCharacteristicIconId(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FMIAItem ConvertMoveItem(const FMIAMenuItemInfo& MenuItem, const int32 Num);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FMIAItem Conv_MIAItemToMIAMenuItemInfo(const FMIAMenuItemInfo& MenuItem);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool CanClearQuest(const UObject* WorldContextObject, const int32 ID, const bool bAbyss);
    
    UFUNCTION(BlueprintCallable)
    static int32 CalcRingFocusIndexForMouse(const float Deg, const TArray<float>& Angles);
    
    UFUNCTION(BlueprintCallable)
    static int32 CalcRingFocusIndex(const float Deg, const TArray<float>& Angles);
    
    UFUNCTION(BlueprintCallable)
    static FVector2D CalcMouseAmount(const FVector2D Amount);
    
    UFUNCTION(BlueprintCallable)
    static FText AppendTexts(const TArray<FText>& InTexts, const int32 ShowMax);
    
};

