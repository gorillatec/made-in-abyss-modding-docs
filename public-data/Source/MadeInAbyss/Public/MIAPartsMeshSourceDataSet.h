#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAPartsMeshSourceData.h"
#include "MIAPartsMeshSourceDataSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPartsMeshSourceDataSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> BodyDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> FaceDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> HairDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> HatDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> TopsDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> BottomsDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> GloveDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> BootsDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> BackpackDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> WhistleDatas;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, FMIAPartsMeshSourceData> MiscDatas;
    
    UMIAPartsMeshSourceDataSet();

    UFUNCTION(BlueprintCallable)
    void AutoGenerate_NamedCharacter();
    
    UFUNCTION(BlueprintCallable)
    void AutoGenerate_GenericCharacter();
    
};

