#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Transform is supplied by CoreMinimal.h
#include "Templates/SubclassOf.h"
#include "MIARangedAttackInterface.generated.h"

class AActor;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIARangedAttackInterface : public UInterface {
    GENERATED_BODY()
};

class IMIARangedAttackInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnFire(TSubclassOf<AActor> LaunchActorClass, const FTransform& Transform);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsOverrideGetLaunchLocation() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FTransform GetLaunchLocation(FName LaunchSocketName);
    
};

