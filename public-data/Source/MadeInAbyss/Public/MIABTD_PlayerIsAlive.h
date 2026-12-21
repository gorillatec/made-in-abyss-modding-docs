#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTDecorator.h"
#include "MIABTD_PlayerIsAlive.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTD_PlayerIsAlive : public UBTDecorator {
    GENERATED_BODY()
public:
    UMIABTD_PlayerIsAlive();

};

