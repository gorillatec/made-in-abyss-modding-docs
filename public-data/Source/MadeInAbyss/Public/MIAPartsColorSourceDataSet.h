#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAPartsColorSourceData.h"
#include "MIAPartsColorSourceDataSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPartsColorSourceDataSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsColorSourceData> EyeDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsColorSourceData> MaleFaceDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsColorSourceData> FemaleFaceDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsColorSourceData> MaleSkinDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsColorSourceData> FemaleSkinDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsColorSourceData> HairDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsColorSourceData> InnerDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsColorSourceData> MaleEarDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsColorSourceData> FemaleEarDatas;
    
    UMIAPartsColorSourceDataSet();

    UFUNCTION(BlueprintCallable)
    void FillDefaultColor();
    
};

