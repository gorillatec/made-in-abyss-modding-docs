#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItem_RangedWeaponBase.h"
#include "MIAHoldingItem_HandgunBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_HandgunBase : public AMIAHoldingItem_RangedWeaponBase {
    GENERATED_BODY()
public:
    AMIAHoldingItem_HandgunBase(const FObjectInitializer& ObjectInitializer);

};

