#pragma once
#include "CoreMinimal.h"
#include "MIAGimmickHelperComponent.h"
#include "MIAHakenHelperComponent.generated.h"

class AActor;
class UPrimitiveComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAHakenHelperComponent : public UMIAGimmickHelperComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText HelpText_HakenSet;
    
    UMIAHakenHelperComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    bool CheckEnteredFoundation(AActor* OtherActor, UPrimitiveComponent* OtherComp);
    
};

