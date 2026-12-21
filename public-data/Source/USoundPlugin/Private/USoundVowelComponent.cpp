#include "USoundVowelComponent.h"

UUSoundVowelComponent::UUSoundVowelComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->VowelAudioComponent = NULL;
    this->EnableVowelMorph = false;
    this->FaceMesh = NULL;
    this->UseUSoundVoice = false;
    this->VowelSoundWaveName = TEXT("/Game/MadeInAbyss/USoundData/Voice/%s/%06d.%06d");
    this->UsePosition = true;
    this->UISound = false;
    this->MorphNameA = TEXT("Mouth_A");
    this->MorphNameI = TEXT("Mouth_I");
    this->MorphNameU = TEXT("Mouth_U");
    this->MorphNameE = TEXT("Mouth_E");
    this->MorphNameO = TEXT("Mouth_O");
    this->OneTargetOnly = false;
    this->MorphOpenSpeed = 0.20f;
    this->MorphCloseSpeed = 0.20f;
    this->MorphOpenWait = 2.00f;
    this->MorphNormalize = true;
}

bool UUSoundVowelComponent::StopVowel(bool stop_morph) {
    return false;
}

void UUSoundVowelComponent::SetVowelMorph(int32 vowel) {
}

void UUSoundVowelComponent::SetLanuageMode(int32 lang_mode) {
}

void UUSoundVowelComponent::SetLanguageModeOffset(int32 lang_mode, int32 Offset) {
}

void UUSoundVowelComponent::SetLanguageModeLangDir(int32 lang_mode, const FString& lang_dir) {
}

void UUSoundVowelComponent::SetEnableVowelMorph(bool enable_flg) {
}

bool UUSoundVowelComponent::PlayVowel(int32 Index, bool voice_flg, float Volume, int32 vowel_handle) {
    return false;
}

bool UUSoundVowelComponent::IsPlay() const {
    return false;
}

int32 UUSoundVowelComponent::GetVowelPlayerType() const {
    return 0;
}

int32 UUSoundVowelComponent::GetVowelHandle() const {
    return 0;
}

int32 UUSoundVowelComponent::GetVowel() const {
    return 0;
}

int32 UUSoundVowelComponent::GetLanuageMode() {
    return 0;
}

FString UUSoundVowelComponent::GetLanguageModeLangDir(int32 lang_mode) {
    return TEXT("");
}

void UUSoundVowelComponent::FeedbackVolumeByWorld(UWorld* World) {
}

void UUSoundVowelComponent::FeedbackVolumeByActor(AActor* Actor) {
}

void UUSoundVowelComponent::FeedbackVolume() {
}


