#include "USoundTestActor.h"

AUSoundTestActor::AUSoundTestActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->MusicId = 1;
    this->VoiceId = 50;
    this->SeBank = 0;
    this->SeId = 1;
    this->VowelId = 1;
    this->SoundCueId = 0;
    this->MusicSoundWaveName = TEXT("/Game/MadeInAbyss/USoundData/Music/bgm%03d.bgm%03d");
    this->VowelSoundWaveName = TEXT("/Game/MadeInAbyss/USoundData/Voice/ev%05d.ev%05d");
    this->FaceActor = NULL;
}

void AUSoundTestActor::StopVowel() {
}

void AUSoundTestActor::StopVoice() {
}

void AUSoundTestActor::StopUSound() {
}

void AUSoundTestActor::StopSe() {
}

void AUSoundTestActor::StopMusicSoundCue() {
}

void AUSoundTestActor::StopMusic() {
}

void AUSoundTestActor::PrevVowelID() {
}

void AUSoundTestActor::PrevVoiceID() {
}

void AUSoundTestActor::PrevSeID() {
}

void AUSoundTestActor::PrevMusicID() {
}

void AUSoundTestActor::PlayVowel() {
}

void AUSoundTestActor::PlayVoice() {
}

void AUSoundTestActor::PlayUSound() {
}

void AUSoundTestActor::PlaySe() {
}

void AUSoundTestActor::PlayMusicSoundCue() {
}

void AUSoundTestActor::PlayMusic() {
}

void AUSoundTestActor::NextVowelID() {
}

void AUSoundTestActor::NextVoiceID() {
}

void AUSoundTestActor::NextSeID() {
}

void AUSoundTestActor::NextMusicID() {
}

void AUSoundTestActor::MenuUp() {
}

void AUSoundTestActor::MenuRight() {
}

void AUSoundTestActor::MenuOn() {
}

void AUSoundTestActor::MenuOk() {
}

void AUSoundTestActor::MenuLeft() {
}

void AUSoundTestActor::MenuDown() {
}

void AUSoundTestActor::MenuCancel() {
}


