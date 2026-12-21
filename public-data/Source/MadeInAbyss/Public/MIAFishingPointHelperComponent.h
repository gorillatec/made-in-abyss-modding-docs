#pragma once
#include "CoreMinimal.h"
#include "MIAGimmickHelperComponent.h"
#include "MIAFishingPointHelperComponent.generated.h"

class AActor;
class UPrimitiveComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAFishingPointHelperComponent : public UMIAGimmickHelperComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText HelpText_Fishing;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bChangedHoldingItem;
    
    UMIAFishingPointHelperComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    bool CheckEnteredCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp);
    
};

