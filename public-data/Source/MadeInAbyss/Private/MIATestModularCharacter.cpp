#include "MIATestModularCharacter.h"
#include "MIAModularCharacterComponent.h"

AMIATestModularCharacter::AMIATestModularCharacter(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->ModCharaComponent = CreateDefaultSubobject<UMIAModularCharacterComponent>(TEXT("ModularCharacterComponent"));
}


