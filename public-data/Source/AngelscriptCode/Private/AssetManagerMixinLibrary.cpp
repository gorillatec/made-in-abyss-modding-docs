#include "AssetManagerMixinLibrary.h"

UAssetManagerMixinLibrary::UAssetManagerMixinLibrary() {
}

void UAssetManagerMixinLibrary::GetPrimaryAssetTypeInfoList(UAssetManager* AssetManager, TArray<FPrimaryAssetTypeInfo>& AssetTypeInfoList) {
}

bool UAssetManagerMixinLibrary::GetPrimaryAssetTypeInfo(UAssetManager* AssetManager, FPrimaryAssetType PrimaryAssetType, FPrimaryAssetTypeInfo& AssetTypeInfo) {
    return false;
}

UObject* UAssetManagerMixinLibrary::GetPrimaryAssetObject(UAssetManager* AssetManager, const FPrimaryAssetId& PrimaryAssetId) {
    return NULL;
}

bool UAssetManagerMixinLibrary::GetPrimaryAssetIdList(UAssetManager* AssetManager, FPrimaryAssetType PrimaryAssetType, TArray<FPrimaryAssetId>& PrimaryAssetIdList) {
    return false;
}

FPrimaryAssetId UAssetManagerMixinLibrary::GetPrimaryAssetIdForObject(UAssetManager* AssetManager, UObject* Object) {
    return FPrimaryAssetId{};
}

bool UAssetManagerMixinLibrary::GetPrimaryAssetDataList(UAssetManager* AssetManager, FPrimaryAssetType PrimaryAssetType, TArray<FAssetData>& AssetDataList) {
    return false;
}

bool UAssetManagerMixinLibrary::GetPrimaryAssetData(UAssetManager* AssetManager, FPrimaryAssetId& PrimaryAssetId, FAssetData& AssetData) {
    return false;
}


