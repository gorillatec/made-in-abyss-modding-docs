#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_ClimbBase.h"
#include "MIAHoldingItemInfo.h"
#include "MIAGA_Player_ClimbWall.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ClimbWall : public UMIAGA_Player_ClimbBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FallDamageCorrectNorm;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FallDamageCorrectExponent;
    
    UMIAGA_Player_ClimbWall();

    UFUNCTION(BlueprintCallable)
    void OnStartMantleUp();
    
    UFUNCTION(BlueprintCallable)
    void OnStartMantleDown();
    
    UFUNCTION(BlueprintCallable)
    void OnSlipped();
    
    UFUNCTION(BlueprintCallable)
    void OnReachedBottom(int32 floorType);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnMoveToFinished();
    
    UFUNCTION(BlueprintCallable)
    void OnMoveToAlmostArrived();
    
public:
    UFUNCTION(BlueprintCallable)
    void OnLeftBottom();
    
    UFUNCTION(BlueprintCallable)
    void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo);
    
};

