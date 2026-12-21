#pragma once
#include "CoreMinimal.h"
#include "EMIAClimbCollisionType.h"
#include "MIAClimbCollisionData.generated.h"

class AActor;
class UPrimitiveComponent;

USTRUCT(BlueprintType)
struct FMIAClimbCollisionData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* CollisionActor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UPrimitiveComponent* CollisionComp;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAClimbCollisionType Type;
    
    MADEINABYSS_API FMIAClimbCollisionData();
};

