#pragma once
#include "CoreMinimal.h"
#include "MIAGimmickHelperComponent.h"
#include "MIAMapChangeCost.h"
#include "MIAChangeMapHelperComponent.generated.h"

class AActor;
class UPrimitiveComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAChangeMapHelperComponent : public UMIAGimmickHelperComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText HelpText_NextMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText HelpText_MoveInMap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 GotoMapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 GoToMapPoint;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseMapName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 NextMapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 NextMapPoint;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsDecided;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsTravel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAMapChangeCost MapChangeCost;
    
    UMIAChangeMapHelperComponent(const FObjectInitializer& ObjectInitializer);

protected:
    UFUNCTION(BlueprintCallable)
    void MoveDecided();
    
    UFUNCTION(BlueprintCallable)
    bool CheckEnteredCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp);

private:
    virtual void RecheckGimmickSlot(uint8 Slot, AActor* ActorForCheck, UPrimitiveComponent* ComponentForCheck) override {
        if (Slot == 0) CheckEnteredCollision(ActorForCheck, ComponentForCheck);
    }
};

