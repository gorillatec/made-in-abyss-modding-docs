#include "ModularCharaSettingFunctionLibrary.h"

UModularCharaSettingFunctionLibrary::UModularCharaSettingFunctionLibrary() {
}

FString UModularCharaSettingFunctionLibrary::GetOptionPartsArrayString(const TArray<int32>& Parts) {
    return TEXT("");
}

FString UModularCharaSettingFunctionLibrary::GetEquipCostumeStructString(const FMIAEquipCostume Costume) {
    return TEXT("");
}

FString UModularCharaSettingFunctionLibrary::GetAppearanceStructString(const FMIACharacterAppearance Appearance) {
    return TEXT("");
}

bool UModularCharaSettingFunctionLibrary::ExportCSVFromLines(const TArray<FString>& CSVLines, const FString& Filename) {
    return false;
}


