#pragma once
#include "CoreMinimal.h"
#include "Engine/TargetPoint.h"
#include "MIATargetPoint.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIATargetPoint : public ATargetPoint {
    GENERATED_BODY()
public:
    AMIATargetPoint(const FObjectInitializer& ObjectInitializer);

};

