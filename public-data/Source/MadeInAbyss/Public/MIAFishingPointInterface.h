#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Vector is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "MIAFishingPointInterface.generated.h"

class AMIAFishSpawn;
class UAnimSequence;
class UMIAFishingPointHelperComponent;
class UMIAWidgetComponent;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAFishingPointInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAFishingPointInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void StartFishOnGround();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ShowFishingHelp(bool bShow);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnStateStart(const FGameplayTag& Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnStateEnd(const FGameplayTag& Tag, bool bInterrupted);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void InitFishOnGround(UAnimSequence* anim, int32 FishID);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    AMIAFishSpawn* GetFishSpawner() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIAFishingPointHelperComponent* GetFishingPointHelperComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIAWidgetComponent* GetFishingHelpOK() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FVector GetFilletPointLocation() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FVector GetDodgeDirection() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FVector GetCastLocation() const;
    
};

