#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "MIACharacterAppearance.h"
#include "MIAEquipCostume.h"
#include "ModularCharaSettingFunctionLibrary.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UModularCharaSettingFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UModularCharaSettingFunctionLibrary();

    UFUNCTION(BlueprintCallable)
    static FString GetOptionPartsArrayString(const TArray<int32>& Parts);
    
    UFUNCTION(BlueprintCallable)
    static FString GetEquipCostumeStructString(const FMIAEquipCostume Costume);
    
    UFUNCTION(BlueprintCallable)
    static FString GetAppearanceStructString(const FMIACharacterAppearance Appearance);
    
    UFUNCTION(BlueprintCallable)
    static bool ExportCSVFromLines(const TArray<FString>& CSVLines, const FString& Filename);
    
};

