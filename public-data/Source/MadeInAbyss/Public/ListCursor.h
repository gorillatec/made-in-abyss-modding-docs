#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "ListCursor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UListCursor : public UObject {
    GENERATED_BODY()
public:
    UListCursor();

    UFUNCTION(BlueprintCallable)
    bool SetPagePosition(const int32 Position);
    
    UFUNCTION(BlueprintCallable)
    bool SetListIndex(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    bool Select(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    bool PrevPagePosition(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool PrevPage(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool PrevCsr(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextPagePosition(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextPage(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextCsr(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    void Initialize(const int32 ListSize, const int32 PageSize, const int32 ListIndex);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPageSize() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPagePosition() const;
    
    UFUNCTION(BlueprintCallable)
    TArray<int32> GetPageListIndicesWithMargin(const int32 Margin);
    
    UFUNCTION(BlueprintCallable)
    TArray<int32> GetPageListIndicesWithBackMargin(const int32 Margin);
    
    UFUNCTION(BlueprintCallable)
    TArray<int32> GetPageListIndices();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPageIndex() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetListSize() const;
    
    UFUNCTION(BlueprintCallable)
    TArray<int32> GetListIndices();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetListIndex() const;
    
    UFUNCTION(BlueprintCallable)
    int32 GetIndexOfIndicesWithMargin(const int32 Index, const int32 Margin);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FString Conv_ListCursorToString() const;
    
    UFUNCTION(BlueprintCallable)
    void ChangeListSize(const int32 InListSize);
    
    UFUNCTION(BlueprintCallable)
    bool AddCsr(const int32 Value, const bool IsLoop);

private:
    int32 ItemCount = 0;
    int32 WindowSize = 1;
    int32 Selected = 0;
    int32 FirstVisible = 0;
    int32 RelativeIndex = 0;
    void Normalize();

private:
    friend class UBoxCursor;
};

