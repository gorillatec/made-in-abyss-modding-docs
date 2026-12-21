#pragma once
#include "CoreMinimal.h"
#include "Engine/TriggerBox.h"
#include "MIAWallTerritory.generated.h"

class AActor;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAWallTerritory : public ATriggerBox {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsPlayerInside;
    
public:
    AMIAWallTerritory(const FObjectInitializer& ObjectInitializer);

private:
    UFUNCTION(BlueprintCallable)
    void OnActorOverlapEnd(AActor* OverlappedActor, AActor* OtherActor);
    
    UFUNCTION(BlueprintCallable)
    void OnActorOverlapBegin(AActor* OverlappedActor, AActor* OtherActor);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsPlayerInside() const;
    
};

