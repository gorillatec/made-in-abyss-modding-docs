#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTDecorator.h"
#include "GameplayTagContainer.h"
#include "MIABTD_RemoveGameplayTag.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTD_RemoveGameplayTag : public UBTDecorator {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer GameplayTags;
    
public:
    UMIABTD_RemoveGameplayTag();

};

