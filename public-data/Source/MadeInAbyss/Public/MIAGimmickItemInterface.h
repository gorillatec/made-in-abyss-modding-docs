#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAGimmickItemInterface.generated.h"

class AActor;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAGimmickItemInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAGimmickItemInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetItemIdAndMesh(int32 ItemId, AActor* containingMeshActor);
    
};

