#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIASeekerClimbAnimRate.h"
#include "MIASeekerMovementParamJump.h"
#include "MIASeekerMovementParamSkilledSpeed.h"
#include "MIASeekerMovementParamSpeed.h"
#include "MIASeekerMovementParamSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerMovementParamSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerMovementParamSpeed MovementSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerMovementParamSkilledSpeed ParamDash;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerMovementParamSkilledSpeed ParamMiddleWaist;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerMovementParamSkilledSpeed ParamGunAim;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerMovementParamSkilledSpeed ParamBowAim;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerMovementParamSkilledSpeed ParamBowAimOffset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerClimbAnimRate ClimbWall_AnimRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerClimbAnimRate Rope_AnimRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HalfHeight_MiddleWaist;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HalfHeight_Crouch;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASeekerMovementParamJump ParamJump;
    
    UMIASeekerMovementParamSet();

};

