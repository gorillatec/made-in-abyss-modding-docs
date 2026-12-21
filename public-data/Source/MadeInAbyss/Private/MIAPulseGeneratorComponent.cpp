#include "MIAPulseGeneratorComponent.h"

UMIAPulseGeneratorComponent::UMIAPulseGeneratorComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
}

float UMIAPulseGeneratorComponent::GetMixAmplitude(const int32 Index1, const int32 Index2) {
    return GetAmplitude(Index1) + GetAmplitude(Index2);
}

float UMIAPulseGeneratorComponent::GetAmplitude(const int32 Index) {
    return Generators.IsValidIndex(Index) ? Generators[Index].Amplitude : 0.f;
}


