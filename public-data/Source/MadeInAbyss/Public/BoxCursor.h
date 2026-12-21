#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "BoxCursor.generated.h"

class UListCursor;

UCLASS(Blueprintable)
class MADEINABYSS_API UBoxCursor : public UObject {
    GENERATED_BODY()
public:
    UBoxCursor();

    UFUNCTION(BlueprintCallable)
    bool SetListIndex(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    bool Select(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    bool PrevPage(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool PrevLine(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool PrevCsr(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextPage(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextLine(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextCsr(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    void Initialize(const int32 ListSize, const int32 LineSize, const int32 PageSize, const int32 ListIndex);
    
    UFUNCTION(BlueprintCallable)
    bool GetScrollBarListCursor(UListCursor* Object);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPageSize() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPagePosition() const;
    
    UFUNCTION(BlueprintCallable)
    TArray<int32> GetPageListIndices();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPageLinePosition() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPageIndex() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetListSize() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetListIndex() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetLineSize() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetLinePosition() const;
    
    UFUNCTION(BlueprintCallable)
    bool DecCsr(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FString Conv_BoxCursorToString() const;
    
    UFUNCTION(BlueprintCallable)
    void ChangeListSize(const int32 InListSize);
    
    UFUNCTION(BlueprintCallable)
    bool AddCsr(const bool IsLoop);

private:
    int32 ItemCount = 0;
    int32 WindowSize = 1;
    int32 Selected = 0;
    int32 FirstVisible = 0;
    int32 RelativeIndex = 0;
    void Normalize();

private:
    int32 Columns = 1;
    int32 RowCount = 0;
};

