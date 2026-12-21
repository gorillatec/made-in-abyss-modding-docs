#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "Engine/EngineTypes.h"
#include "Abilities/GameplayAbilityTypes.h"
#include "MIATargetType.generated.h"

class AActor;
class AMIACharacterBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIATargetType : public UObject {
    GENERATED_BODY()
public:
    UMIATargetType();

    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GetTargets(AMIACharacterBase* TargetingCharacter, AActor* TargetingActor, FGameplayEventData EventData, TArray<FHitResult>& OutHitResults, TArray<AActor*>& OutActors) const;
    
};

