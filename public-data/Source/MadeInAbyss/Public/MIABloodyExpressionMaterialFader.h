#pragma once
#include "CoreMinimal.h"
#include "MIABloodyExpressionMaterialFader.generated.h"

class UMaterialInstanceDynamic;

USTRUCT(BlueprintType)
struct FMIABloodyExpressionMaterialFader {
    GENERATED_BODY()
public:
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TWeakObjectPtr<UMaterialInstanceDynamic>> Materials;
    
    MADEINABYSS_API FMIABloodyExpressionMaterialFader();
};

