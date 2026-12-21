#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "MIASmokeCandleTorchSEActor.generated.h"

class UAudioComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIASmokeCandleTorchSEActor : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UAudioComponent* RefAudioComp;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PlaySEId;
    
    AMIASmokeCandleTorchSEActor(const FObjectInitializer& ObjectInitializer);

};

