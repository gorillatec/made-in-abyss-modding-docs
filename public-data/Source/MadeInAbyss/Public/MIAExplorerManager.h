#pragma once
#include "CoreMinimal.h"
#include "MIAExplorerManager.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAExplorerManager {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Level;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Experiences;
    
    FMIAExplorerManager();
};

