#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItemWithAsyncLoadBase.h"
#include "MIARangedAttackInterface.h"
#include "Templates/SubclassOf.h"
#include "MIAHoldingItem_RangedWeaponBase.generated.h"

class AMIAProjectileBase;
class UMIACharacterStatus;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_RangedWeaponBase : public AMIAHoldingItemWithAsyncLoadBase, public IMIARangedAttackInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MaxRange;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Crosshair_MinSpreadDegree;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Crosshair_MaxSpreadDegree;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, TSubclassOf<AMIAProjectileBase>> BulletClasses;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIACharacterStatus* RefCharaStatus;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LoadedBulletNum;
    
public:
    AMIAHoldingItem_RangedWeaponBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintPure)
    TSubclassOf<AMIAProjectileBase> GetBulletClass(int32 BulletID) const;
    

    // Fix for true pure virtual functions not being implemented
};

