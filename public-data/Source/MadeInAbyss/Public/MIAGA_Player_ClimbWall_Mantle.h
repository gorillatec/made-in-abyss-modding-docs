#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_ClimbWall_Mantle.generated.h"

class UMIAClimbWallComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ClimbWall_Mantle : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAClimbWallComponent* RefClimbWallComponent;
    
    UMIAGA_Player_ClimbWall_Mantle();

    UFUNCTION(BlueprintCallable)
    void RestoreBehavior(bool bOnlyRestoreWeather);
    
    UFUNCTION(BlueprintCallable)
    void InitBehavior();
    
};

