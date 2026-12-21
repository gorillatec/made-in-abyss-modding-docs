#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Vector is supplied by CoreMinimal.h
#include "MIATargetMarkerInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIATargetMarkerInterface : public UInterface {
    GENERATED_BODY()
};

class IMIATargetMarkerInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetScale(float Scale);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetOutRangeMarkerAlpha(float Alpha);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetLocation3D(FVector Loc);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetInRangeMarkerAlpha(float Alpha);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OutRangeMarkerOut();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OutRangeMarkerIn();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void InRangeMarkerOut();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void InRangeMarkerIn();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void EndProcess();
    
};

