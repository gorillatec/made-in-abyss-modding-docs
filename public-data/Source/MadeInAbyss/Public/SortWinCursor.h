#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "EItemSortKind.h"
#include "EItemSortOrder.h"
#include "ESortWinCategory.h"
#include "SortWinCursor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API USortWinCursor : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<EItemSortKind> SortKindList;
    
    USortWinCursor();

    UFUNCTION(BlueprintCallable)
    bool UpCsr(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool RightCsr(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool LeftCsr(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    void Initialize(const TArray<uint8>& InRefineBits, const EItemSortKind InSortKind, const EItemSortOrder InSortOrder, const bool bInIsSelect, const bool bInShopBuy);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetSortKindListIndex(const EItemSortKind InSortKind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TArray<EItemSortKind> GetSortKindList();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EItemSortKind GetFocusSortKind() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetFocusRefineKind() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetFocus(ESortWinCategory& OutCate, int32& OutIndex);
    
    UFUNCTION(BlueprintCallable)
    bool DownCsr(const bool IsLoop);

private:
    int32 Selection[3] = {};
    int32 Category = 0;
    bool bSkipRefine = false;
    bool MoveHorizontal(int32 Step, bool bLoop);
    bool MoveVertical(int32 Step, bool bLoop);
};

