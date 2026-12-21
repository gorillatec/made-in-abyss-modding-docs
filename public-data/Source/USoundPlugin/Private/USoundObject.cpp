#include "USoundObject.h"

UUSoundObject::UUSoundObject() {
}

void UUSoundObject::StopVowel(int32 vowel_handle) {
}

void UUSoundObject::StopVoice(int32 voice_handle) {
}

void UUSoundObject::StopSe(int32 se_handle, int32 Fade) {
}

void UUSoundObject::StopMusic(int32 msuic_handle, int32 Fade) {
}

void UUSoundObject::StopAll() {
}

bool UUSoundObject::StartPlayVowel(int32 vowel_handle) {
    return false;
}

bool UUSoundObject::StartPlayVoice(int32 voice_handle) {
    return false;
}

void UUSoundObject::SetVoiceVolume(int32 voice_handle, float Volume, int32 Fade) {
}

void UUSoundObject::SetVoicePos3D(int32 voice_handle, const FVector& pos) {
}

void UUSoundObject::SetVoicePitch(int32 voice_handle, float Pitch) {
}

void UUSoundObject::SetVoicePan(int32 voice_handle, float Pan) {
}

void UUSoundObject::SetVoiceBaseVolume(float Volume) {
}

void UUSoundObject::SetUseVowel(bool flg) {
}

void UUSoundObject::SetTotalVolume(float total_volume) {
}

void UUSoundObject::SetSeVolume(int32 se_handle, float Volume, int32 Fade) {
}

void UUSoundObject::SetSePos3D(int32 se_handle, const FVector& pos) {
}

void UUSoundObject::SetSePitch(int32 se_handle, float Pitch) {
}

void UUSoundObject::SetSePan(int32 se_handle, float Pan) {
}

void UUSoundObject::SetSeBaseVolume(float Volume) {
}

void UUSoundObject::SetMusicVolume(int32 music_handle, float Volume, int32 Fade) {
}

void UUSoundObject::SetMusicPos3D(int32 music_handle, const FVector& pos) {
}

void UUSoundObject::SetMusicPitch(int32 music_handle, float Pitch) {
}

void UUSoundObject::SetMusicPan(int32 music_handle, float Pan) {
}

void UUSoundObject::SetMusicBaseVolume(float Volume) {
}

void UUSoundObject::RestartOutput(int32 pause_flg, bool stop_pause_sound) {
}


int32 UUSoundObject::PlayVowel(int32 vowel_index) {
    return 0;
}

int32 UUSoundObject::PlayVoice(int32 Index) {
    return 0;
}

int32 UUSoundObject::PlaySe(int32 se_id, int32 se_index, float Volume, int32 pri, int32 Fade) {
    return 0;
}

int32 UUSoundObject::PlayMusic(int32 Index, float Volume, int32 Fade) {
    return 0;
}

bool UUSoundObject::PlayAudioComponentWaveByName(UObject* Outter, UAudioComponent* AudioComponent, USoundCue* SoundCueBase, const FString& SoundWaveNameBase, int32 Index, float Volume) {
    return false;
}

void UUSoundObject::PauseOutput(int32 pause_flg) {
}

bool UUSoundObject::LoadSeBank(int32 se_id) {
    return false;
}

bool UUSoundObject::IsPlaySeBank(int32 se_id) {
    return false;
}

bool UUSoundObject::IsPlaySe(int32 se_handle) {
    return false;
}

bool UUSoundObject::IsLoadedSeBank(int32 se_id) {
    return false;
}

int32 UUSoundObject::GetVowelVowel(int32 vowel_handle, bool open_only) {
    return 0;
}

bool UUSoundObject::GetVowelInfo(int32 vowel_handle, FUSoundInfo& Info) {
    return false;
}

int32 UUSoundObject::GetVoiceVowel(int32 voice_handle, bool open_only) {
    return 0;
}

float UUSoundObject::GetVoiceVolume(int32 voice_handle) {
    return 0.0f;
}

bool UUSoundObject::GetVoicePos3D(int32 voice_handle, FVector& pos) {
    return false;
}

float UUSoundObject::GetVoicePitch(int32 voice_handle) {
    return 0.0f;
}

float UUSoundObject::GetVoicePan(int32 voice_handle) {
    return 0.0f;
}

bool UUSoundObject::GetVoiceInfo(int32 voice_handle, FUSoundInfo& Info) {
    return false;
}

float UUSoundObject::GetVoiceBaseVolume() {
    return 0.0f;
}

float UUSoundObject::GetTotalVolume() {
    return 0.0f;
}

float UUSoundObject::GetSeVolume(int32 se_handle) {
    return 0.0f;
}

bool UUSoundObject::GetSePos3D(int32 se_handle, FVector& pos) {
    return false;
}

float UUSoundObject::GetSePitch(int32 se_handle) {
    return 0.0f;
}

float UUSoundObject::GetSePan(int32 se_handle) {
    return 0.0f;
}

bool UUSoundObject::GetSeInfo(int32 se_handle, FUSoundInfo& Info) {
    return false;
}

float UUSoundObject::GetSeBaseVolume() {
    return 0.0f;
}

int32 UUSoundObject::GetPlayVowelList(TArray<FUSoundInfo>& infolist) {
    return 0;
}

int32 UUSoundObject::GetPlayVoiceList(TArray<FUSoundInfo>& infolist) {
    return 0;
}

int32 UUSoundObject::GetPlaySeList(TArray<FUSoundInfo>& infolist) {
    return 0;
}

int32 UUSoundObject::GetPlayMusicList(TArray<FUSoundInfo>& infolist) {
    return 0;
}

float UUSoundObject::GetMusicVolume(int32 music_handle) {
    return 0.0f;
}

bool UUSoundObject::GetMusicPos3D(int32 music_handle, FVector& pos) {
    return false;
}

float UUSoundObject::GetMusicPitch(int32 music_handle) {
    return 0.0f;
}

float UUSoundObject::GetMusicPan(int32 music_handle) {
    return 0.0f;
}

bool UUSoundObject::GetMusicInfo(int32 music_handle, FUSoundInfo& Info) {
    return false;
}

float UUSoundObject::GetMusicBaseVolume() {
    return 0.0f;
}

int32 UUSoundObject::GetLoadedSeBankNum() {
    return 0;
}

int32 UUSoundObject::GetLoadedSeBankList(TArray<int32>& sebank_list) {
    return 0;
}

bool UUSoundObject::FreeSeBank(int32 se_id) {
    return false;
}

bool UUSoundObject::CheckVowelPlay(int32 vowel_handle) {
    return false;
}

bool UUSoundObject::CheckVowelEmpty(int32 vowel_handle) {
    return false;
}

bool UUSoundObject::CheckVoicePlay(int32 voice_handle) {
    return false;
}

bool UUSoundObject::CheckVoiceEmpty(int32 voice_handle) {
    return false;
}

bool UUSoundObject::CheckResumeVowel(int32 vowel_handle) {
    return false;
}

bool UUSoundObject::CheckResumeVoice(int32 voice_handle) {
    return false;
}

bool UUSoundObject::CheckMusicPlay(int32 music_handle) {
    return false;
}

bool UUSoundObject::CanPlayVowel(int32 vowel_index) {
    return false;
}


