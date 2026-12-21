#include "MIAExecAbilityArgument.h"

FMIAExecAbilityArgument::FMIAExecAbilityArgument() {
    this->Vector = FVector::ZeroVector;
    this->Rotation = FRotator::ZeroRotator;
    this->Location = FVector::ZeroVector;
    this->Integer0 = 0;
    this->Integer1 = 0;
    this->Instigator = NULL;
    this->Target = NULL;
    this->OptionalObject = NULL;
}

