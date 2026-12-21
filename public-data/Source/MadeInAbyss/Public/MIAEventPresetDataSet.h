#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAPresetCameraStruct.h"
#include "Templates/SubclassOf.h"
#include "MIAEventPresetDataSet.generated.h"

class ACameraActor;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAEventPresetDataSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPresetCameraStruct> PresetCamera;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TSubclassOf<ACameraActor>> CinemaCamera;
    
    UMIAEventPresetDataSet();

};

