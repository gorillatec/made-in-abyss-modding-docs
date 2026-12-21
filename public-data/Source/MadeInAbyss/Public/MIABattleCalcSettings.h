#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIACriticalHitRatioParameter.h"
#include "MIAEnemyRankModification.h"
#include "MIABattleCalcSettings.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABattleCalcSettings : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 EnemyBindModification;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 EnemyInattentionModification;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAEnemyRankModification EnemyRankModification;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable1;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable2;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable3;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable4;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIACriticalHitRatioParameter> CriticalHitRatioTable5;
    
    UMIABattleCalcSettings();

};

