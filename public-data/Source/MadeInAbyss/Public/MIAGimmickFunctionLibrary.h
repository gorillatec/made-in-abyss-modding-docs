#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Kismet/BlueprintFunctionLibrary.h"
#include "MIAGimmickFunctionLibrary.generated.h"

class AMIAGimmickBase;
class UObject;
class UPrimitiveComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGimmickFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIAGimmickFunctionLibrary();

    UFUNCTION(BlueprintCallable)
    static void SetGimmickLockRotation(UPrimitiveComponent* Component, bool bX, bool bY, bool bZ);
    
    UFUNCTION(BlueprintCallable)
    static void SetGimmickLockPosition(UPrimitiveComponent* Component, bool bX, bool bY, bool bZ);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static FVector GetNorthVector(const UObject* WorldContextObject, FVector TargetLocation, FVector DefaultNorthVector);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void GetGimmicksToMark(const UObject* WorldContextObject, TArray<AMIAGimmickBase*>& Gimmicks);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void GetGimmicksForHeightMap(const UObject* WorldContextObject, TArray<AMIAGimmickBase*>& Gimmicks);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void GetGimmicksForDetailMap(const UObject* WorldContextObject, TArray<AMIAGimmickBase*>& Gimmicks);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void AddGimmick(const UObject* WorldContextObject, AMIAGimmickBase* Gimmick, bool bImmediate);
    
};

