#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/Decorators/BTDecorator_CheckGameplayTagsOnActor.h"
#include "BTD_MiaCheckGameplayTagsOnActor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UBTD_MiaCheckGameplayTagsOnActor : public UBTDecorator_CheckGameplayTagsOnActor {
    GENERATED_BODY()
public:
    UBTD_MiaCheckGameplayTagsOnActor();

};

