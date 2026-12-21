#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "MIALaserAndMirrorState.generated.h"

USTRUCT(BlueprintType)
struct FMIALaserAndMirrorState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector Location;
    
    MADEINABYSS_API FMIALaserAndMirrorState();
};

