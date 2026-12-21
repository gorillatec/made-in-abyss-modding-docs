#pragma once
#include "CoreMinimal.h"
#include "EMapScreenZoom.h"
#include "MIAMapScreenState.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAMapScreenState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMapScreenZoom WholeZoom;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMapScreenZoom DetailZoom;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<bool> DetailIconFlags;
    
    FMIAMapScreenState();
};

