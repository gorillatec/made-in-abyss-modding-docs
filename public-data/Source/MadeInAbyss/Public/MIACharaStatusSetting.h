#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GaugeChangeInfo.h"
#include "MIAMotionSubtraction.h"
#include "MIARisingLoadSetting.h"
#include "RecoveryStaminaInfo.h"
#include "RucksackWeightExpInfo.h"
#include "MIACharaStatusSetting.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIACharaStatusSetting : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<float> RucksackWeights;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FRucksackWeightExpInfo> RucksackWeightExpInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<float> SignOfRemainingRates;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SignOfMarginRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<float> RedWhistleTimes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<float> BlueWhistleTimes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<float> MoonWhistleTimes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<float> BlackWhistleTimes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<float> WhiteWhistleTimes;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FGaugeChangeInfo> SatietyAttackInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SatietyFatigueThreshold;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIARisingLoadSetting> RisingLoadSettings;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMotionSubtraction> SatietySubtractions;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FRecoveryStaminaInfo> RecoveryStaminaInfos;
    
public:
    UMIACharaStatusSetting();

    UFUNCTION(BlueprintCallable)
    void SettingDump();
    
    UFUNCTION(BlueprintCallable)
    void Import();

private:
    friend class UMIACharacterStatus;
};

