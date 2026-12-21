#pragma once
#include "CoreMinimal.h"
#include "MIASeekerBase.h"
#include "MIASupporterBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIASupporterBase : public AMIASeekerBase {
    GENERATED_BODY()
public:
    AMIASupporterBase(const FObjectInitializer& ObjectInitializer);

};

