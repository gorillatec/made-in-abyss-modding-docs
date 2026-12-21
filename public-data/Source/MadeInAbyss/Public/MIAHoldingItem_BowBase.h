#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_BowInterface.h"
#include "MIAHoldingItem_RangedWeaponBase.h"
#include "MIAHoldingItem_BowBase.generated.h"

class UAnimMontage;
class UStaticMesh;
class UStaticMeshComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_BowBase : public AMIAHoldingItem_RangedWeaponBase, public IMIAHoldingItem_BowInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* IdleToAimMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* ShotMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* AimIdleMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* AimOffsetShotMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, UStaticMesh*> FitArrowMeshes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UStaticMeshComponent* FitArrowComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UStaticMeshComponent* HandAttachedArrowComponent;
    
    AMIAHoldingItem_BowBase(const FObjectInitializer& ObjectInitializer);

private:
    UFUNCTION(BlueprintCallable)
    void OnClosedRingMenu();
    
public:
    UFUNCTION(BlueprintCallable)
    void CreateFitArrow(int32 ArrowItemId);
    

    // Fix for true pure virtual functions not being implemented
};

