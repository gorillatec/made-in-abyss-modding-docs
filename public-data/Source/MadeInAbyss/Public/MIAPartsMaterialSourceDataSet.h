#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAPartsMaterialSourceData.h"
#include "MIAPartsMaterialSourceDataSet.generated.h"

class UMIAPartsColorSourceDataSet;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPartsMaterialSourceDataSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterialSourceData> EyeDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterialSourceData> MaleFaceDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterialSourceData> FemaleFaceDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterialSourceData> MaleSkinDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterialSourceData> FemaleSkinDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterialSourceData> MaleSkinForRoomwearDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterialSourceData> FemaleSkinForRoomwearDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterialSourceData> HairDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPartsMaterialSourceData> InnerDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsColorSourceDataSet* PartsColorDataSet;
    
    UMIAPartsMaterialSourceDataSet();

    UFUNCTION(BlueprintCallable)
    void AutoGenerate_GenericCharacter();
    
};

