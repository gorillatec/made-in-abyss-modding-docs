#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "MIASplineImporterComponent.generated.h"

class USplineComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIASplineImporterComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UMIASplineImporterComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void BuildSpline(USplineComponent* targetSpline, bool bLeaning);
    
};

