#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_ClimbBase.generated.h"

class UMIAClimbWallComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ClimbBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAClimbWallComponent* RefClimbWallComponent;
    
    UMIAGA_Player_ClimbBase();

protected:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnExpiredWaitTime();
    
public:
    UFUNCTION(BlueprintCallable)
    void ClimbMoveStart();
    
    UFUNCTION(BlueprintCallable)
    void ChangeMoveMotion();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_StartMoveTo();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_StartInterpTo();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnClimbSlipping_Start();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnClimbSlipping_End();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnClimbMoveStarted();
    
};

