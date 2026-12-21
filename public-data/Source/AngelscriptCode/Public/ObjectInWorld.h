#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "ObjectInWorld.generated.h"

class UWorld;

UCLASS(Blueprintable)
class ANGELSCRIPTCODE_API UObjectInWorld : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UWorld* World;
    
    UObjectInWorld();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    void SetWorldContext(UObject* WorldContext);
    
    UFUNCTION(BlueprintCallable)
    void SetWorld(UWorld* InWorld);
    
    UFUNCTION(BlueprintCallable)
    void DestroyObject();
    
};

