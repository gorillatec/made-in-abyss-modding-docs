#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_InteractingGimmick.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_InteractingGimmick : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UMIAGA_Player_InteractingGimmick();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
};

