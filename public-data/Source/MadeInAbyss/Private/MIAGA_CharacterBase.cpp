#include "MIAGA_CharacterBase.h"

UMIAGA_CharacterBase::UMIAGA_CharacterBase() {
    this->RefCharacter = NULL;
    this->bDisableFootIK = true;
}

void UMIAGA_CharacterBase::StartSpecificationMovementMode(TEnumAsByte<EMovementMode> Mode, EMIACustomMovementMode customMode, bool bCheatFlying) {
}

void UMIAGA_CharacterBase::GetArrowLocationAndRotation(const UArrowComponent* ArrowComp, FVector& OutLocation, FRotator& OutRotation) const {
}

void UMIAGA_CharacterBase::EndSpecificationMovementMode(TEnumAsByte<EMovementMode> forceMode) {
}






