#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "GameplayTagContainer.h"
#include "EMIAKaginematsuArrowType.h"
#include "MIAKaginematsuInterface.generated.h"

class UArrowComponent;
class UMIACableComponent;
class UStaticMesh;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAKaginematsuInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAKaginematsuInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ShowDummyRope(bool bNewSetup);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnStateStart(const FGameplayTag& Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnStateEnd(const FGameplayTag& Tag, bool bInterrupted);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnHakenSet(UStaticMesh* Mesh);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsHakenSet() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void HideDummyRope(bool bHookRope);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetRopeLength();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIACableComponent* GetRope();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UArrowComponent* GetArrow(EMIAKaginematsuArrowType Type);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void Cleanup();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool CanBottomApproach() const;
    
};

