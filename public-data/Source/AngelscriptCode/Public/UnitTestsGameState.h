#pragma once
#include "CoreMinimal.h"
#include "GameFramework/GameState.h"
#include "UnitTestsGameState.generated.h"

UCLASS(Blueprintable)
class AUnitTestsGameState : public AGameState {
    GENERATED_BODY()
public:
    AUnitTestsGameState(const FObjectInitializer& ObjectInitializer);

};

