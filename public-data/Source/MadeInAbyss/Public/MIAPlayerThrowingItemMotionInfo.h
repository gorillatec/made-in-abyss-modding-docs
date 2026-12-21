#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "MIAPlayerThrowingItemMotionInfo.generated.h"

class UAnimMontage;

USTRUCT(BlueprintType)
struct FMIAPlayerThrowingItemMotionInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* NormalMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* ShotMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector NormalLaunchLocation;
    
    MADEINABYSS_API FMIAPlayerThrowingItemMotionInfo();
};

