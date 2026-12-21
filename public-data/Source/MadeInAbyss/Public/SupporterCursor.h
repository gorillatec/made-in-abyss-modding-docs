#pragma once
#include "CoreMinimal.h"
#include "BoxCursor.h"
#include "SupporterCursor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API USupporterCursor : public UBoxCursor {
    GENERATED_BODY()
public:
private:
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint32> Flags;
    
public:
    USupporterCursor();

    UFUNCTION(BlueprintCallable)
    void SetFlag(const int32 Index, const bool bOnOff);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsSelect(const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPageMax() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetNowPage() const;

public:
    void InitializePages(int32 PageCount, int32 CurrentPage) {
        Pages = FMath::Max(PageCount, 0);
        Current = FMath::Clamp(CurrentPage, 0, FMath::Max(0, Pages - 1));
        Flags.SetNumZeroed((GetListSize() + 31) / 32);
    }

private:
    int32 Current = 0;
    int32 Pages = 0;
};

