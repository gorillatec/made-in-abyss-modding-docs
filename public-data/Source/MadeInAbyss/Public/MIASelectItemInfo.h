#pragma once
#include "CoreMinimal.h"
#include "ESelectItemKind.h"
#include "MIAItem.h"
#include "MIASelectItemInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASelectItemInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ESelectItemKind Kind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAItem Item;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Work;
    
    FMIASelectItemInfo();
};

