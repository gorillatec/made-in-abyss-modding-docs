#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "MIAPictureBookTabInfo.h"
#include "MIAPictureBookControl.generated.h"

class UListCursor;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPictureBookControl : public UObject {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPictureBookTabInfo> TabInfos;
    
public:
    UMIAPictureBookControl();

    UFUNCTION(BlueprintCallable)
    void ReleasedNewCategoryOff(const uint8 InCategory);
    
    UFUNCTION(BlueprintCallable)
    bool PrevTab(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool PrevOpenItem(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextTab(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextOpenItem(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedNewListItem(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedListItem(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedList(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedCategoryItem(const uint8 Category, const int32 Index) const;
    
    UFUNCTION(BlueprintCallable)
    void Initialize(UObject* Owner, const int32 InTabIndex, const int32 InPageSize);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetTabIndex() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetShowHabitatFloor() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetShowHabitat() const;
    
    UFUNCTION(BlueprintCallable)
    TArray<int32> GetProtistHabitatFloor(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    TArray<int32> GetProtistHabitat(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    FText GetProtistFeaturesText(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPageIndex() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetListItemId(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetListIndex() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UListCursor* GetListCursor() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FText GetItemName(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable)
    FText GetCharaFeaturesText(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCategoryItemId(const uint8 Category, const int32 Index) const;

private:
    int32 ActiveTab = 0;
    bool StepOpen(int32 Delta, bool Looping);
    FText Features(int32 Id, bool bChara) const;
};

