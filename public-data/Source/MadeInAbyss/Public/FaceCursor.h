#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "FaceCursor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UFaceCursor : public UObject {
    GENERATED_BODY()
public:
    UFaceCursor();

    UFUNCTION(BlueprintCallable)
    bool PrevCsr(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextCsr(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    void Initialize(const int32 ListSize, const int32 PageSize, const int32 ListIndex);
    
    UFUNCTION(BlueprintCallable)
    TArray<int32> GetShowList(const int32 Margin);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPageSize() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPagePosition() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPageIndex() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetListSize() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetListIndex() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FString Conv_FaceCursorToString() const;

private:
    int32 ItemCount = 0;
    int32 WindowSize = 1;
    int32 Selected = 0;
    int32 FirstVisible = 0;
    int32 RelativeIndex = 0;
    void Normalize(int32 Direction);
};

