#pragma once
#include "CoreMinimal.h"
#include "MIAAppleTreeState.generated.h"

USTRUCT(BlueprintType)
struct FMIAAppleTreeState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    MADEINABYSS_API FMIAAppleTreeState();

public:
    TArray<bool> AppleExists;
};

