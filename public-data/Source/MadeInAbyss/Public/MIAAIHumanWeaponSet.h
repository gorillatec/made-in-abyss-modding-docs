#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAAIHumanDamageMontages.h"
#include "MIAAIHumanShootingMotions.h"
#include "MIAAIHumanWeaponSet.generated.h"

class UAnimMontage;
class UBlendSpaceBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAAIHumanWeaponSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpaceBase* EquipedIdleWalkRun;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpaceBase* AimedIdleWalkRun;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UAnimMontage*> EvadeMontages;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAAIHumanDamageMontages DamageMontages;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAAIHumanShootingMotions ShootingMotions;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* FallMontages;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* LandMontages;
    
    UMIAAIHumanWeaponSet();

};

