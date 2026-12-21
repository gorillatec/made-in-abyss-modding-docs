#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_GrenadeWeaponBase.h"
#include "MIAHoldingItem_AppleBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_AppleBase : public AMIAHoldingItem_GrenadeWeaponBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FName> BoneNames;
    
    AMIAHoldingItem_AppleBase(const FObjectInitializer& ObjectInitializer);

};

