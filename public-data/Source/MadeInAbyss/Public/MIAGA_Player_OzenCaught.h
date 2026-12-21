#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_OzenCaught.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_OzenCaught : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UMIAGA_Player_OzenCaught();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
};

