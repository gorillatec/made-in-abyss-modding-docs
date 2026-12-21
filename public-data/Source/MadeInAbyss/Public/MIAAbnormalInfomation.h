#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAAbnormalSetting.h"
#include "MIAAbnormalInfomation.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAAbnormalInfomation : public UDataAsset {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAAbnormalSetting> Settings;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAAbnormalSetting> EnemySettings;
    
public:
    UMIAAbnormalInfomation();

    UFUNCTION(BlueprintCallable)
    void Import();

public:
    const FMIAAbnormalSetting* GetSetting(int32 Index, bool bEnemy) const {
        const auto& Table = bEnemy ? EnemySettings : Settings;
        return Table.IsValidIndex(Index) ? &Table[Index] : nullptr;
    }
};

