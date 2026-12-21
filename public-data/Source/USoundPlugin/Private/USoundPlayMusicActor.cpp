#include "USoundPlayMusicActor.h"

AUSoundPlayMusicActor::AUSoundPlayMusicActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->MusicId = 1;
    this->Volume = 1.00f;
    this->Pitch = 1.00f;
    this->Pan = 0.00f;
}

void AUSoundPlayMusicActor::StopMusic() {
}

void AUSoundPlayMusicActor::SetMusicVol() {
}

void AUSoundPlayMusicActor::SetMusicPitch() {
}

void AUSoundPlayMusicActor::SetMusicPan() {
}

void AUSoundPlayMusicActor::ResetMusicVol() {
}

void AUSoundPlayMusicActor::ResetMusicPitch() {
}

void AUSoundPlayMusicActor::ResetMusicPan() {
}

void AUSoundPlayMusicActor::PlayMusic(int32 Index) {
}


