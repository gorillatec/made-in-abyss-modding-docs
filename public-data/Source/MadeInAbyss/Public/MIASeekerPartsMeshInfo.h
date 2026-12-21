#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerPartsMeshType.h"
#include "MIASeekerPartsMeshInfo.generated.h"

class USkeletalMesh;

USTRUCT(BlueprintType)
struct FMIASeekerPartsMeshInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USkeletalMesh* Mesh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIASeekerPartsMeshType Type;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ConditionBits;
    
    MADEINABYSS_API FMIASeekerPartsMeshInfo();
};

