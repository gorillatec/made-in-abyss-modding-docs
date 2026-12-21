#pragma once
#include "CoreMinimal.h"
#include "MIASecretDoorRockState.generated.h"

USTRUCT(BlueprintType)
struct FMIASecretDoorRockState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PickelCount;
    
    MADEINABYSS_API FMIASecretDoorRockState();
};

