#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIADataAssetInterface.h"
#include "MIASeekerMeleeAttackInfo.h"
#include "MIASeekerMeleeAttackInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerMeleeAttackInfoSet : public UDataAsset, public IMIADataAssetInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FirstChargeTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ForwardChargeLimitHeight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASeekerMeleeAttackInfo> Infos;
    
    UMIASeekerMeleeAttackInfoSet();

    UFUNCTION(BlueprintCallable)
    void ExecImport();
    

    // Fix for true pure virtual functions not being implemented
};

