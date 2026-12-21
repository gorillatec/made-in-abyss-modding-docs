#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "ObjectTickable.generated.h"

class UWorld;

UCLASS(Blueprintable)
class ANGELSCRIPTCODE_API UObjectTickable : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UWorld* World;
    
    UObjectTickable();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    void SetWorldContext(UObject* WorldContext);
    
    UFUNCTION(BlueprintCallable)
    void SetWorld(UWorld* InWorld);
    
    UFUNCTION(BlueprintCallable)
    void DestroyObject();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_Tick(float deltaTime);
    
};

