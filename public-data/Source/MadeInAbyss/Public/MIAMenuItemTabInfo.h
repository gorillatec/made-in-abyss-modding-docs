#pragma once
#include "CoreMinimal.h"
#include "EMenuItemTabKind.h"
#include "MIAMenuItemInfo.h"
#include "MIAMenuItemTabInfo.generated.h"

class UBoxCursor;

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAMenuItemTabInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMenuItemTabKind Kind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SubKind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBoxCursor* Curosor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMenuItemInfo> Items;
    
    FMIAMenuItemTabInfo();
};

