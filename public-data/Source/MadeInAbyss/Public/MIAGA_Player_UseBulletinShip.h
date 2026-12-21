#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_UseItemBase.h"
#include "MIAGA_Player_UseBulletinShip.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_UseBulletinShip : public UMIAGA_Player_UseItemBase {
    GENERATED_BODY()
public:
    UMIAGA_Player_UseBulletinShip();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnUsed();
    
};

