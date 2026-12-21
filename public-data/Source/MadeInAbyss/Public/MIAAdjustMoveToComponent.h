#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "MIAAdjustMoveToComponent.generated.h"

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAAdjustMoveToComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UMIAAdjustMoveToComponent(const FObjectInitializer& ObjectInitializer);

};

