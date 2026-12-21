#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_ClimbWall_Dyno.h"
#include "MIAGA_Player_ClimbWall_SuperDyno.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ClimbWall_SuperDyno : public UMIAGA_Player_ClimbWall_Dyno {
    GENERATED_BODY()
public:
    UMIAGA_Player_ClimbWall_SuperDyno();

private:
    UFUNCTION(BlueprintCallable)
    void OnTickSuperDyno(float deltaTime);
    
};

