#pragma once
#include "CoreMinimal.h"
#include "AssetData.h"
#include "UObject/Object.h"
#include "UObject/PrimaryAssetId.h"
#include "UObject/NoExportTypes.h"
#include "Engine/AssetManagerTypes.h"
#include "AssetManagerMixinLibrary.generated.h"

class UAssetManager;

UCLASS(Blueprintable, MinimalAPI)
class UAssetManagerMixinLibrary : public UObject {
    GENERATED_BODY()
public:
    UAssetManagerMixinLibrary();

    UFUNCTION()
    static void GetPrimaryAssetTypeInfoList(UAssetManager* AssetManager, TArray<FPrimaryAssetTypeInfo>& AssetTypeInfoList);
    
    UFUNCTION()
    static bool GetPrimaryAssetTypeInfo(UAssetManager* AssetManager, FPrimaryAssetType PrimaryAssetType, FPrimaryAssetTypeInfo& AssetTypeInfo);
    
    UFUNCTION(BlueprintCallable)
    static UObject* GetPrimaryAssetObject(UAssetManager* AssetManager, const FPrimaryAssetId& PrimaryAssetId);
    
    UFUNCTION(BlueprintCallable)
    static bool GetPrimaryAssetIdList(UAssetManager* AssetManager, FPrimaryAssetType PrimaryAssetType, TArray<FPrimaryAssetId>& PrimaryAssetIdList);
    
    UFUNCTION(BlueprintCallable)
    static FPrimaryAssetId GetPrimaryAssetIdForObject(UAssetManager* AssetManager, UObject* Object);
    
    UFUNCTION(BlueprintCallable)
    static bool GetPrimaryAssetDataList(UAssetManager* AssetManager, FPrimaryAssetType PrimaryAssetType, TArray<FAssetData>& AssetDataList);
    
    UFUNCTION(BlueprintCallable)
    static bool GetPrimaryAssetData(UAssetManager* AssetManager, FPrimaryAssetId& PrimaryAssetId, FAssetData& AssetData);
    
};

