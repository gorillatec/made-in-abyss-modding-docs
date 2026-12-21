#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_KillZ.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_KillZ : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UMIAGA_Player_KillZ();

private:
    UFUNCTION(BlueprintCallable)
    void OnExpiredWaitTime();
    
};

