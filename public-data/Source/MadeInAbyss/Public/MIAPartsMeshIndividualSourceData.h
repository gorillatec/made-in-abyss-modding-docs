#pragma once
#include "CoreMinimal.h"
#include "MIAPartsMeshIndividualSourceData.generated.h"

class USkeletalMesh;

USTRUCT(BlueprintType)
struct FMIAPartsMeshIndividualSourceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSoftObjectPtr<USkeletalMesh> Mesh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 ConditionBits;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 GenderBits;
    
    MADEINABYSS_API FMIAPartsMeshIndividualSourceData();
};

