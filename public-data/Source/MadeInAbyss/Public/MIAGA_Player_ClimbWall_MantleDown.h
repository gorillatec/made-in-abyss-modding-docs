#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_ClimbWall_Mantle.h"
#include "MIAGA_Player_ClimbWall_MantleDown.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ClimbWall_MantleDown : public UMIAGA_Player_ClimbWall_Mantle {
    GENERATED_BODY()
public:
    UMIAGA_Player_ClimbWall_MantleDown();

    UFUNCTION(BlueprintCallable)
    void OnMoveToFinished();
    
    UFUNCTION(BlueprintCallable)
    void OnMoveToFailed();
    
    UFUNCTION(BlueprintCallable)
    void OnMontageFinished();
    
    UFUNCTION(BlueprintCallable)
    void OnMontageFailed();

private:
    bool bMoveFailed = false;
};

