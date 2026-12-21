#pragma once
#include "CoreMinimal.h"
#include "MIAPartsMeshIndividualSourceData.h"
#include "MIAPartsMeshSourceData.generated.h"

USTRUCT(BlueprintType)
struct FMIAPartsMeshSourceData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMeshIndividualSourceData> Meshes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName SocketName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName CharacterName;
    
    MADEINABYSS_API FMIAPartsMeshSourceData();
};

