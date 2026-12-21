#pragma once
#include "CoreMinimal.h"
#include "ListCursor.h"
#include "MenuCursor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMenuCursor : public UListCursor {
    GENERATED_BODY()
public:
    UMenuCursor();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsSelect(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable)
    void InitMenuCursor(const int32 InListSize, const int32 InPageSize, const int32 InSelectBit, const int32 InListIndex);

private:
    int32 SelectionMask = 0;
    int32 FirstSelectable = INDEX_NONE;
    int32 LastSelectable = INDEX_NONE;
};

