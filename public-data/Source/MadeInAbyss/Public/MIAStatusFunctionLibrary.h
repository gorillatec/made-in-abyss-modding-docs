#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "ECharaStatusKind.h"
#include "EItemKind.h"
#include "EMakingItem.h"
#include "ESkillKind.h"
#include "EStorageSite.h"
#include "EWhistleRank.h"
#include "MIACharacterAppearance.h"
#include "MIACharacterAttribute.h"
#include "MIAEquipCostume.h"
#include "MIAItemRingMenuInfo.h"
#include "MIAStatusFunctionLibrary.generated.h"

class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAStatusFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIAStatusFunctionLibrary();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void SetPlayerSkillRank(const UObject* WorldContextObject, const ESkillKind Kind, const int32 Rank, const bool bIsAbyss);
    
    UFUNCTION(BlueprintCallable)
    static void SetAppearanceValue(UPARAM(Ref) FMIACharacterAppearance& Appearance, const EMakingItem Item, const int32 Value);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static int32 PlayerHasItemNum(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool PlayerHasItemKind(const UObject* WorldContextObject, const EItemKind InKind, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool PlayerHasItem(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool PlayerDecItem(const UObject* WorldContextObject, const int32 ID, const int32 Num, const bool bIsAbyss);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static EStorageSite PlayerAddItem(const UObject* WorldContextObject, const int32 ID, const int32 Num, const bool bIsAbyss);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool NotEqual_EquipCostume(const FMIAEquipCostume& A, const FMIAEquipCostume& B);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool NotEqual_CharacterAppearance(const FMIACharacterAppearance& A, const FMIACharacterAppearance& B);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static FMIAItemRingMenuInfo GetRingMenuInfo(const UObject* WorldContextObject, const bool bAbyss);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static float GetPlayerStatusValue(const UObject* WorldContextObject, const ECharaStatusKind Kind, const bool BMax, const bool bAbyss);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void GetPlayerStatusInfo(const UObject* WorldContextObject, const ECharaStatusKind Kind, const bool bAbyss, float& Value, float& Max, float& Rate);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static int32 GetPlayerSkillRank(const UObject* WorldContextObject, const ESkillKind Kind, const bool bIsAbyss);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void GetPlayerParamaterInfo(const UObject* WorldContextObject, const bool bAbyss, int32& Atk, int32& AtkCorr, int32& Def, int32& DefCorr);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void GetPlayerExplorerInfo(const UObject* WorldContextObject, const bool bAbyss, EWhistleRank& Whistle, int32& Lv, int32& Exp, int32& NeedExp);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetMaximumMoney();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetMaximumLevel();
    
    UFUNCTION(BlueprintCallable)
    static int32 GetFuncOffBit(const TArray<int32> HelpIds, const int32 LimitBit);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FMIAEquipCostume GetEquipCostumeFromAttribute(const FMIACharacterAttribute InAttribute);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetAppearanceValue(const EMakingItem Item, const FMIACharacterAppearance& Appearance);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetAppearanceEyeId2Cursor(const int32 Index);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetAppearanceEyeCursor2Id(const int32 Value);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool ExpandPlayerHasItemKind(const UObject* WorldContextObject, const EItemKind InKind, const int32 InWork, const bool bIsAbyss, const bool bCheckItembox, const bool bCheckImportant);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool EqualEqual_EquipCostume(const FMIAEquipCostume& A, const FMIAEquipCostume& B);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool EqualEqual_CharacterAppearance(const FMIACharacterAppearance& A, const FMIACharacterAppearance& B);
    
    UFUNCTION(BlueprintCallable)
    static void ConvMakingItemInfo(const EMakingItem Item, const int32 Cursor, EMakingItem& Kind, int32& Index);
    
    UFUNCTION(BlueprintCallable)
    static float ConvDisplayValueOfGauge(const float Value);
    
    UFUNCTION(BlueprintCallable)
    static float CalcHealthRate(const float Health, const float MaxHealth);
    
    UFUNCTION(BlueprintCallable)
    static void CalcExplorerLv(const int32 OrgLv, const int32 OrgExp, const int32 AddExp, int32& ResultLv, int32& ResultExp);
    
    UFUNCTION(BlueprintCallable)
    static void AdjustmentName(const FString& inString, bool& bCanSet, FString& OutString);
    
};

