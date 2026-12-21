#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "EAccEffectKind.h"
#include "MIAAccessoryEffect.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAAccessoryEffect : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EAccEffectKind Effect;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Value;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EAccEffectKind Effect2;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Value2;
    
    FMIAAccessoryEffect();
};

