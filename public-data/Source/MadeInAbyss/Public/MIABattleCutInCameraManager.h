#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "MIABattleCutInCameraManager.generated.h"

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIABattleCutInCameraManager : public UActorComponent {
    GENERATED_BODY()
public:
    UMIABattleCutInCameraManager(const FObjectInitializer& ObjectInitializer);

};

