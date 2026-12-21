#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "MIAEventTravelActor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAEventTravelActor : public AActor {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 NextMapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 NextMapPoint;
    
public:
    AMIAEventTravelActor(const FObjectInitializer& ObjectInitializer);

};

