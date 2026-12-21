#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIARegRopeSet.generated.h"

class UBlendSpace1D;
class UMaterialInterface;
class USkeletalMesh;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIARegRopeSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpace1D* IdleMoveBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USkeletalMesh* ArmMesh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMaterialInterface* WireMaterial;
    
    UMIARegRopeSet();

};

