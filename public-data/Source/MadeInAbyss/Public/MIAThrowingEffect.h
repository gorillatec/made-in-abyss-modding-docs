#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIAThrowingEffect.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAThrowingEffect : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Stage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Time;
    
    FMIAThrowingEffect();
};

