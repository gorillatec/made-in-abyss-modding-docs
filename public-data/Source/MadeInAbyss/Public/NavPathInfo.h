#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "NavPathInfo.generated.h"

USTRUCT(BlueprintType)
struct FNavPathInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FVector> PathPoints;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<float> PathLengths;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FVector> PathVectors;
    
    MADEINABYSS_API FNavPathInfo();
};

