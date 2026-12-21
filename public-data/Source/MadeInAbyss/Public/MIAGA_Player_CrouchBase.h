#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_CrouchBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_CrouchBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool CanStandUp;
    
    UMIAGA_Player_CrouchBase();

    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_CrouchToIdle();
    
};

