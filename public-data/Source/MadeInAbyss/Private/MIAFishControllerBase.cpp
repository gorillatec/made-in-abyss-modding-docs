#include "MIAFishControllerBase.h"
#include "BehaviorTree/BehaviorTreeComponent.h"
#include "BehaviorTree/BlackboardComponent.h"

AMIAFishControllerBase::AMIAFishControllerBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->BlackboardComponent = CreateDefaultSubobject<UBlackboardComponent>(TEXT("BlackboardComponent"));
    this->BehaviorTreeComponent = CreateDefaultSubobject<UBehaviorTreeComponent>(TEXT("BehaviorComponent"));
    this->OwnerPawn = NULL;
}


