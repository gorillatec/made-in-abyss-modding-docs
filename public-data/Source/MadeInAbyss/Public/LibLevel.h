#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "EMIAErrorCodeEnum.h"
#include "LibLevel.generated.h"

class AMIAAngelScriptLevel;
class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API ULibLevel : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    ULibLevel();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void SetSubLevelVisible(const UObject* WorldContext, const FName LevelName, const bool bVisible);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void LevelInitialize(const UObject* WorldContext);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static int32 GetMapIdByName(const UObject* WorldContext);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FName GetLevelNmae(const int32 MapNo);
    
    UFUNCTION(BlueprintCallable)
    static void GetAngelScriptLevel(EMIAErrorCodeEnum& OutPin, AMIAAngelScriptLevel*& Level);
    
};

