#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIASeekerPartsMeshInfo.h"
#include "MIASeekerPartsMeshInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerPartsMeshInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASeekerPartsMeshInfo> Infos;
    
    UMIASeekerPartsMeshInfoSet();

};

