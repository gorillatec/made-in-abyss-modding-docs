#pragma once
#include "CoreMinimal.h"
#include "Engine/EngineTypes.h"
#include "MIAHoldingItem_SmokeCandleTorchBase.h"
#include "Templates/SubclassOf.h"
#include "MIAHoldingItem_SmokeCandleBase.generated.h"

class AActor;
class UPrimitiveComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_SmokeCandleBase : public AMIAHoldingItem_SmokeCandleTorchBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AActor> GimmickClass;
    
    AMIAHoldingItem_SmokeCandleBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void OnEndOverlap(UPrimitiveComponent* OverlappedComp, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex);
    
    UFUNCTION(BlueprintCallable)
    void OnBeginOverlap(UPrimitiveComponent* OverlappedComp, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
    
};

