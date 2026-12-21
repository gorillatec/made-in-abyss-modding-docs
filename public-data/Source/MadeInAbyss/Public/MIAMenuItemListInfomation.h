#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "ECostumePart.h"
#include "EItemEquipKind.h"
#include "EItemListMenuSubProcess.h"
#include "EItemRefineKind.h"
#include "EItemSortKind.h"
#include "EItemSortOrder.h"
#include "EMenuItemTabKind.h"
#include "ESelectItemKind.h"
#include "EShopActionKind.h"
#include "EShopKind.h"
#include "ESyntheticCategory.h"
#include "MIAEquipCostume.h"
#include "MIAItem.h"
#include "MIAListItem.h"
#include "MIAMenuItemInfo.h"
#include "MIAMenuItemTabInfo.h"
#include "MIASelectItemInfo.h"
#include "MIASyntheticInfo.h"
#include "SimpleTabInfo.h"
#include "MIACharacterAttribute.h"
#include "MIABagBase.h"
#include "MIAMenuItemListInfomation.generated.h"

class UMIACharacterStatus;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAMenuItemListInfomation : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<UMIACharacterStatus> Status;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<UObject> Rucksack;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsAbys;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCtlBox;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSafeHouse;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 WorkValue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> RefineBits;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EItemRefineKind RefineKind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EItemSortKind SortKind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EItemSortOrder SortOrder;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EItemRefineKind SubRefine;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<ESyntheticCategory> SyntheticCategories;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> ItemDisplayFlags;
    
public:
    UMIAMenuItemListInfomation();

    UFUNCTION(BlueprintCallable)
    bool UpdateSettingItem(const EMenuItemTabKind Kind, const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void UpdateCursor(UPARAM(Ref) FMIAMenuItemTabInfo& Tab, const FMIAMenuItemInfo& WorkItem);
    
    UFUNCTION(BlueprintCallable)
    bool UpdateCarrySlot(const int32 Slot, const int32 OldSlot);
    
    UFUNCTION(BlueprintCallable)
    void ThrowAwayCarryItem(const int32 Index, const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    void SynthesizeItem(const FMIASyntheticInfo& Info, const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    void SetWorkValue(const int32 Value);
    
    UFUNCTION(BlueprintCallable)
    bool SetRelicExp(const int32 Exp);
    
    UFUNCTION(BlueprintCallable)
    bool SellItem(const EMenuItemTabKind eKind, const int32 Index, const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    void ResetWorkValue();
    
    UFUNCTION(BlueprintCallable)
    void RemoveCarryItem(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    void RemoveAccessory(const ECostumePart Part, const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    void ReflectOrthParamater();
    
    UFUNCTION(BlueprintCallable)
    void NewSynthesizeCategoryOff(const ESyntheticCategory Category);
    
    UFUNCTION(BlueprintCallable)
    void MoveCarryItem(const int32 Index, const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    FMIASyntheticInfo MakeSyntheticInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsThrowAwayItem(const FMIAMenuItemInfo& Item) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRemoveAccessory(const ECostumePart Part, const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReadyToEquip() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewSynthesizeItem(const ESyntheticCategory Category, const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewedSyntheticCategory(const ESyntheticCategory Category) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewedSyntheticAll() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewDisplay(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsMoveItem(const EMenuItemTabKind From, const EMenuItemTabKind Destination, const FMIAMenuItemInfo& Item) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsItemEquipCostume(const EMenuItemTabKind Kind, const int32 Index, const ECostumePart Part) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsItemEquipCarry(const EMenuItemTabKind Kind, const int32 Index, const int32 Slot) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsItemEquipAccessory(const EMenuItemTabKind Kind, const int32 Index, const ECostumePart Part, const int32 AcceIdx) const;
    
    UFUNCTION(BlueprintCallable)
    bool IsEquipItem(const FMIASelectItemInfo& SelInfo, const EMenuItemTabKind Kind, const FMIAMenuItemInfo& Item);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsCarryThrowAway(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsCarryRemove(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable)
    void InitNewDisplay(const EShopKind eKind);
    
    UFUNCTION(BlueprintCallable)
    void InitMoveVolume(const EMenuItemTabKind Kind);
    
    UFUNCTION(BlueprintCallable)
    void Initialize(UMIACharacterStatus* InStatus, UObject* InBackPack, const bool bInIsAbys, const bool bInCtlBox, const bool bInCallTent, const bool bInSafeHouse);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetWeight(const EMenuItemTabKind Kind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetTradeItemMax(const EShopActionKind InAct, const FMIAListItem& ListItem, const int32 Storage) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetTotalNum(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetThrowAwayNumMax(const FMIAItem& Item) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAItem GetTargetItem(const ESelectItemKind Kind, const int32 Index, const int32 SlotIdx) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetSyntheticError(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetSyntheticCategoryIndex(const ESyntheticCategory InCategory) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ESyntheticCategory GetSyntheticCategory(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetSynthesizeItemMax(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSynthesizeBackpackWeight(const FMIASyntheticInfo& Info, const int32 Num) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetStorageNum(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAEquipCostume GetOriginEquipCostume() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMoveVolume(const EMenuItemTabKind Kind, const EItemListMenuSubProcess Process, const int32 ID, const int32 Num, const int32 Work) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetMoveItemMax(const EMenuItemTabKind Kind, const FMIAItem& Item) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAItem GetMIAItem(const EMenuItemTabKind Kind, const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetMaxCapacity(const EMenuItemTabKind eKind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetLimitWeight(const EMenuItemTabKind Kind) const;
    
    UFUNCTION(BlueprintCallable)
    TArray<FMIAMenuItemInfo> GetItems(const EMenuItemTabKind Kind, const TArray<uint8>& NewRefineBits, const bool bExcludeEquip);
    
    UFUNCTION(BlueprintCallable)
    void GetItemListMenuInfo(const EMenuItemTabKind Kind, const int32 Index, TArray<EItemListMenuSubProcess>& Processes, int32& SelectBit);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EItemEquipKind GetItemEquipKind(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAMenuItemInfo GetItem(const EMenuItemTabKind Kind, const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetEquipItemId(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAItem GetEquipItem(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable)
    void GetEquipDetail(const FMIAMenuItemInfo& InItem, EItemEquipKind& EquipKind, int32& Index);
    
    UFUNCTION(BlueprintCallable)
    void GetEquipCostumeInfo(const ECostumePart Part, int32& ItemId, TArray<int32>& AccId);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetEquipCostumeId(const ECostumePart Part) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAEquipCostume GetEquipCostume() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    ECostumePart GetCostumePartFromId(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetChangeCostumeSelectBit() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCarryThrowAwayMax(const int32 ItemId) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCarryMoveMax(const int32 ItemId) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCapacity(const EMenuItemTabKind eKind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TArray<int32> GetAccessorySlot(const ECostumePart Part) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetAccessoryId(const ECostumePart Part, const int32 Index) const;
    
    UFUNCTION(BlueprintCallable)
    bool ForcedAddItem(const EMenuItemTabKind Kind, const FMIAItem& InItem);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TArray<EMenuItemTabKind> ExtractMenuTabKinds(const TArray<FMIAMenuItemTabInfo>& Tabs) const;
    
    UFUNCTION(BlueprintCallable)
    void EquipItem(const FMIASelectItemInfo& SelInfo, const EMenuItemTabKind Kind, const int32 Index, const int32 Num, int32& OldSlot, bool& bDelResize);
    
    UFUNCTION(BlueprintCallable)
    bool DeleteItem(const EMenuItemTabKind Kind, const int32 Index, const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    TArray<FSimpleTabInfo> CreateSyntheticTabInfo(UObject* Owner, const int32 InPageSize);
    
    UFUNCTION(BlueprintCallable)
    TArray<FMIAMenuItemTabInfo> CreateShopTabInfo(UObject* Owner, const TArray<uint8>& InRefBits, const int32 InLineSize, const int32 InPageSize, const int32 InKind);
    
    UFUNCTION(BlueprintCallable)
    TArray<FMIAMenuItemTabInfo> CreateMenuTabInfos(UObject* Owner, const TArray<uint8>& InRefBits, const int32 InLineSize, const int32 InPageSize, const bool bIsSelect, const ESelectItemKind InSelKind);
    
    UFUNCTION(BlueprintCallable)
    int32 CheckItemEquipError(const EMenuItemTabKind Kind, const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    void ChangeTabInfo(UPARAM(Ref) FMIAMenuItemTabInfo& Tab, const TArray<uint8>& NewRefineBits, const bool IsResize);
    
    UFUNCTION(BlueprintCallable)
    bool CanTradeItem(const EShopActionKind InAct, const FMIAMenuItemInfo& Item, const int32 Storage);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanSynthesizeMenuItem(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanSynthesizeItem(const ESyntheticCategory Category, const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 CanSelectCarryItems(const EMenuItemTabKind Kind, const int32 Index) const;
    
    UFUNCTION(BlueprintCallable)
    void BuyItem(const int32 ID, const int32 Num, const int32 Storage);
    
    UFUNCTION(BlueprintCallable)
    void AllDeleteItem(const EMenuItemTabKind Kind);
    
    UFUNCTION(BlueprintCallable)
    bool AddMIAItem(const EMenuItemTabKind Kind, const FMIAItem& InItem);
    
    UFUNCTION(BlueprintCallable)
    bool AddItem(const EMenuItemTabKind Kind, const int32 ID, const int32 Num, const int32 Value);

private:
    const FMIACharacterAttribute* GetMenuAttribute() const;

private:
    FMIABagBase* BagFor(EMenuItemTabKind Kind) const;
    FMIACharacterAttribute* EditableAttribute() const;
    TArray<int32> ShopIds;
    float InitialVolume = 0.f;

public:
    // Storage limits can be supplied by the editor's inventory fixture.
    int32 BoxSlotLimit = 0;
    float BaseWeightLimit = 0.f;

private:
    void RefreshMenuWeight() const;
    int32 CountBoxSpace(int32 Id, int32 Requested) const;
    bool AddMenuStacks(FMIABagBase& Bag, const FMIAItem& Incoming, bool bMakeNew);
};

