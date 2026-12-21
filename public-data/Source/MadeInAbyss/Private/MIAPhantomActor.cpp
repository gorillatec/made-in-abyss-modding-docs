#include "MIAPhantomActor.h"
#include "MIAFacialManagerComponent.h"
#include "MIAModularCharacterComponent.h"
#include "UCelCharaComponent.h"

AMIAPhantomActor::AMIAPhantomActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->UCelCharaComponent = CreateDefaultSubobject<UUCelCharaComponent>(TEXT("UCelCharaComponent"));
    this->ModularCharacterComponent = CreateDefaultSubobject<UMIAModularCharacterComponent>(TEXT("ModularCharacterComponent"));
    this->FacialManagerComponent = CreateDefaultSubobject<UMIAFacialManagerComponent>(TEXT("FacialManagerComponent"));
}


