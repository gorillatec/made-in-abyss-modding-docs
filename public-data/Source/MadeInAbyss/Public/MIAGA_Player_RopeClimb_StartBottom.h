#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_RopeClimbActionBase.h"
#include "MIAGA_Player_RopeClimb_StartBottom.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_RopeClimb_StartBottom : public UMIAGA_Player_RopeClimbActionBase {
    GENERATED_BODY()
public:
    UMIAGA_Player_RopeClimb_StartBottom();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
};

