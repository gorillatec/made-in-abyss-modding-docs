#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "EGender.h"
#include "EMIAPartsMeshType.h"
#include "MIAPartsMaterial.h"
#include "MIAPartsMesh.h"
#include "MIAPartsMeshManager.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPartsMeshManager : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAPartsMeshType PartsType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PartsId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EGender PartsGender;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMesh> PartsMeshes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterial> PartsMaterials;
    
    UMIAPartsMeshManager();

};

