#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAPlayerRopeInfo.h"
#include "MIAPlayerRopeInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPlayerRopeInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerRopeInfo Info;
    
    UMIAPlayerRopeInfoSet();

};

