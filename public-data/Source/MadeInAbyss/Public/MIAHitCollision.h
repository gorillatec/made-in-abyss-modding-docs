#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "EMIAAttackCollisionGroup.h"
#include "MIAHitCollision.generated.h"

class UPrimitiveComponent;

USTRUCT(BlueprintType)
struct FMIAHitCollision {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UPrimitiveComponent* Collision;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAAttackCollisionGroup Group;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector PrevLocation;
    
    MADEINABYSS_API FMIAHitCollision();
};

