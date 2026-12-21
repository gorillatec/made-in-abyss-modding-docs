#pragma once
#include "CoreMinimal.h"
// LinearColor is supplied by CoreMinimal.h
#include "PhysicalMaterials/PhysicalMaterial.h"
#include "UCelPhysicalMaterial.generated.h"

UCLASS(Blueprintable, CollapseCategories)
class MADEINABYSS_API UUCelPhysicalMaterial : public UPhysicalMaterial {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    FLinearColor ShadowColor;
    
    UUCelPhysicalMaterial();

};

