#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_RopeClimbBase.h"
#include "MIAGA_Player_RegRopeBase.generated.h"

class AMIAAISupporterBase;
class UBlendSpace1D;
class UMIARegRopeHelperComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_RegRopeBase : public UMIAGA_Player_RopeClimbBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpace1D* IdleMoveBS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MoveSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MaxRegArmLength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float StartDistanceTop;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float StartDistanceBottom;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EndDistanceTop;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EndDistanceBottom;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIAAISupporterBase* RefReg;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UMIARegRopeHelperComponent* RefRegRopeHelper;
    
public:
    UMIAGA_Player_RegRopeBase();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnStopped();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnMoved();
    
};

