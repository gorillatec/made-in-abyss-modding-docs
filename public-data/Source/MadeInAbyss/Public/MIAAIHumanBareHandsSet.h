#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAAIHumanDamageMontages.h"
#include "MIAAIHumanBareHandsSet.generated.h"

class UAnimMontage;
class UBlendSpaceBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAAIHumanBareHandsSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpaceBase* IdleWalkRun;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* EvadeMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAAIHumanDamageMontages DamageMontages;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* FallMontages;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* LandMontages;
    
    UMIAAIHumanBareHandsSet();

};

