#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "FootIKPlacement.generated.h"

USTRUCT(BlueprintType)
struct FFootIKPlacement {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EffectorPos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector JointLoc;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator Rotation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName SocketName;
    
    MADEINABYSS_API FFootIKPlacement();
};

