#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIACompositeSettingInfoSet.generated.h"

class UMIAPlayerAbyssCursingMontageInfoSet;
class UMIAPlayerCliffStaggerBackInfoSet;
class UMIAPlayerClimbInfoSet;
class UMIAPlayerDetrimentalEffectInfoSet;
class UMIAPlayerMiscMontageInfoSet;
class UMIAPlayerRopeInfoSet;
class UMIAPlayerStumbleInfoSet;
class UMIASeekerComboInfoSet;
class UMIASeekerDamageReactInfoSet;
class UMIASeekerDyingAndDeathInfoSet;
class UMIASeekerEvadeInfoSet;
class UMIASeekerJumpInfoSet;
class UMIASeekerLayeredBlendInfoSet;
class UMIASeekerLockOnInfoSet;
class UMIASeekerMeleeAttackInfoSet;
class UMIASeekerMeleeAttackMontageInfoSet;
class UMIASeekerMiddleWaistInfoSet;
class UMIASeekerRangedAttackInfoSet;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIACompositeSettingInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerMeleeAttackInfoSet* MeleeAttackInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerMeleeAttackMontageInfoSet* MeleeAttackMontageInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerRangedAttackInfoSet* RangedAttackInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerComboInfoSet* ComboInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerDamageReactInfoSet* DamageReactInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerDyingAndDeathInfoSet* DyingAndDeathInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerEvadeInfoSet* EvadeInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerLayeredBlendInfoSet* LayeredBlendInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerJumpInfoSet* JumpInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerLockOnInfoSet* LockOnInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASeekerMiddleWaistInfoSet* MiddleWaistInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerClimbInfoSet* ClimbInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerRopeInfoSet* RopeInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerCliffStaggerBackInfoSet* CliffStaggerBackInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerStumbleInfoSet* StumbleInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerAbyssCursingMontageInfoSet* AbyssCursingMontageInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerMiscMontageInfoSet* MiscMontageInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPlayerDetrimentalEffectInfoSet* DetrimentalEffectInfoSet;
    
    UMIACompositeSettingInfoSet();

};

