#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_RopeClimbActionBase.h"
#include "MIAGA_Player_RopeClimb_StartTop.generated.h"

class AMIAGimmickBase;
class UArrowComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_RopeClimb_StartTop : public UMIAGA_Player_RopeClimbActionBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAGimmickBase* RefHookedGimmick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UArrowComponent* RefHookPointArrow;
    
    UMIAGA_Player_RopeClimb_StartTop();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
};

