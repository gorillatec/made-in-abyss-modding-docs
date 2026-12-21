#pragma once
#include "CoreMinimal.h"
#include "EMIASeekerPartsMeshType.h"
#include "MIASeekerPartsMeshHolder.generated.h"

class USkeletalMeshComponent;

USTRUCT(BlueprintType)
struct FMIASeekerPartsMeshHolder {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* MeshComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIASeekerPartsMeshType Type;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ConditionBits;
    
    MADEINABYSS_API FMIASeekerPartsMeshHolder();
};

