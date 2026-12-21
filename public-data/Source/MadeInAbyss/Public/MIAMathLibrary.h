#pragma once
#include "CoreMinimal.h"
// Vector2D is supplied by CoreMinimal.h
#include "Kismet/BlueprintFunctionLibrary.h"
#include "GeomResult.h"
#include "MIAMathLibrary.generated.h"

class UCapsuleComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAMathLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIAMathLibrary();

    UFUNCTION(BlueprintCallable)
    static bool IntersectCircleCircle(const FVector2D& p0, float r0, const FVector2D& p1, float r1, FVector2D& out0, FVector2D& out1);
    
    UFUNCTION(BlueprintCallable)
    static bool IntersectCapsuleCapsule(UCapsuleComponent* capsule0, UCapsuleComponent* capsule1, FGeomResult& outResult);
    
};

