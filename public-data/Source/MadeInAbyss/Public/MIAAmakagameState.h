#pragma once
#include "CoreMinimal.h"
#include "MIAAmakagameState.generated.h"

USTRUCT(BlueprintType)
struct FMIAAmakagameState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bDefeated;
    
    MADEINABYSS_API FMIAAmakagameState();
};

