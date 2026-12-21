#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "Templates/SubclassOf.h"
#include "MIAGA_Player_AbyssCursing_LostBalance.generated.h"

class UCameraShake;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_AbyssCursing_LostBalance : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TSubclassOf<UCameraShake>> CameraShakes;
    
    UMIAGA_Player_AbyssCursing_LostBalance();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
};

