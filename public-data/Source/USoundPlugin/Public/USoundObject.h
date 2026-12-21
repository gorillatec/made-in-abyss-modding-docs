#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
// Vector is supplied by CoreMinimal.h
#include "USoundInfo.h"
#include "USoundObject.generated.h"

class UAudioComponent;
class USoundCue;

UCLASS(Blueprintable)
class USOUNDPLUGIN_API UUSoundObject : public UObject {
    GENERATED_BODY()
public:
    UUSoundObject();

    UFUNCTION(BlueprintCallable)
    static void StopVowel(int32 vowel_handle);
    
    UFUNCTION(BlueprintCallable)
    static void StopVoice(int32 voice_handle);
    
    UFUNCTION(BlueprintCallable)
    static void StopSe(int32 se_handle, int32 Fade);
    
    UFUNCTION(BlueprintCallable)
    static void StopMusic(int32 msuic_handle, int32 Fade);
    
    UFUNCTION(BlueprintCallable)
    static void StopAll();
    
    UFUNCTION(BlueprintCallable)
    static bool StartPlayVowel(int32 vowel_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool StartPlayVoice(int32 voice_handle);
    
    UFUNCTION(BlueprintCallable)
    static void SetVoiceVolume(int32 voice_handle, float Volume, int32 Fade);
    
    UFUNCTION(BlueprintCallable)
    static void SetVoicePos3D(int32 voice_handle, const FVector& pos);
    
    UFUNCTION(BlueprintCallable)
    static void SetVoicePitch(int32 voice_handle, float Pitch);
    
    UFUNCTION(BlueprintCallable)
    static void SetVoicePan(int32 voice_handle, float Pan);
    
    UFUNCTION(BlueprintCallable)
    static void SetVoiceBaseVolume(float Volume);
    
    UFUNCTION(BlueprintCallable)
    static void SetUseVowel(bool flg);
    
    UFUNCTION(BlueprintCallable)
    static void SetTotalVolume(float total_volume);
    
    UFUNCTION(BlueprintCallable)
    static void SetSeVolume(int32 se_handle, float Volume, int32 Fade);
    
    UFUNCTION(BlueprintCallable)
    static void SetSePos3D(int32 se_handle, const FVector& pos);
    
    UFUNCTION(BlueprintCallable)
    static void SetSePitch(int32 se_handle, float Pitch);
    
    UFUNCTION(BlueprintCallable)
    static void SetSePan(int32 se_handle, float Pan);
    
    UFUNCTION(BlueprintCallable)
    static void SetSeBaseVolume(float Volume);
    
    UFUNCTION(BlueprintCallable)
    static void SetMusicVolume(int32 music_handle, float Volume, int32 Fade);
    
    UFUNCTION(BlueprintCallable)
    static void SetMusicPos3D(int32 music_handle, const FVector& pos);
    
    UFUNCTION(BlueprintCallable)
    static void SetMusicPitch(int32 music_handle, float Pitch);
    
    UFUNCTION(BlueprintCallable)
    static void SetMusicPan(int32 music_handle, float Pan);
    
    UFUNCTION(BlueprintCallable)
    static void SetMusicBaseVolume(float Volume);
    
    UFUNCTION(BlueprintCallable)
    static void RestartOutput(int32 pause_flg, bool stop_pause_sound);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ReceiveTick(float DeltaSeconds);
    
    UFUNCTION(BlueprintCallable)
    static int32 PlayVowel(int32 vowel_index);
    
    UFUNCTION(BlueprintCallable)
    static int32 PlayVoice(int32 Index);
    
    UFUNCTION(BlueprintCallable)
    static int32 PlaySe(int32 se_id, int32 se_index, float Volume, int32 pri, int32 Fade);
    
    UFUNCTION(BlueprintCallable)
    static int32 PlayMusic(int32 Index, float Volume, int32 Fade);
    
    UFUNCTION(BlueprintCallable)
    static bool PlayAudioComponentWaveByName(UObject* Outter, UAudioComponent* AudioComponent, USoundCue* SoundCueBase, const FString& SoundWaveNameBase, int32 Index, float Volume);
    
    UFUNCTION(BlueprintCallable)
    static void PauseOutput(int32 pause_flg);
    
    UFUNCTION(BlueprintCallable)
    static bool LoadSeBank(int32 se_id);
    
    UFUNCTION(BlueprintCallable)
    static bool IsPlaySeBank(int32 se_id);
    
    UFUNCTION(BlueprintCallable)
    static bool IsPlaySe(int32 se_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool IsLoadedSeBank(int32 se_id);
    
    UFUNCTION(BlueprintCallable)
    static int32 GetVowelVowel(int32 vowel_handle, bool open_only);
    
    UFUNCTION(BlueprintCallable)
    static bool GetVowelInfo(int32 vowel_handle, UPARAM(Ref) FUSoundInfo& Info);
    
    UFUNCTION(BlueprintCallable)
    static int32 GetVoiceVowel(int32 voice_handle, bool open_only);
    
    UFUNCTION(BlueprintCallable)
    static float GetVoiceVolume(int32 voice_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool GetVoicePos3D(int32 voice_handle, UPARAM(Ref) FVector& pos);
    
    UFUNCTION(BlueprintCallable)
    static float GetVoicePitch(int32 voice_handle);
    
    UFUNCTION(BlueprintCallable)
    static float GetVoicePan(int32 voice_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool GetVoiceInfo(int32 voice_handle, UPARAM(Ref) FUSoundInfo& Info);
    
    UFUNCTION(BlueprintCallable)
    static float GetVoiceBaseVolume();
    
    UFUNCTION(BlueprintCallable)
    static float GetTotalVolume();
    
    UFUNCTION(BlueprintCallable)
    static float GetSeVolume(int32 se_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool GetSePos3D(int32 se_handle, UPARAM(Ref) FVector& pos);
    
    UFUNCTION(BlueprintCallable)
    static float GetSePitch(int32 se_handle);
    
    UFUNCTION(BlueprintCallable)
    static float GetSePan(int32 se_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool GetSeInfo(int32 se_handle, UPARAM(Ref) FUSoundInfo& Info);
    
    UFUNCTION(BlueprintCallable)
    static float GetSeBaseVolume();
    
    UFUNCTION(BlueprintCallable)
    static int32 GetPlayVowelList(UPARAM(Ref) TArray<FUSoundInfo>& infolist);
    
    UFUNCTION(BlueprintCallable)
    static int32 GetPlayVoiceList(UPARAM(Ref) TArray<FUSoundInfo>& infolist);
    
    UFUNCTION(BlueprintCallable)
    static int32 GetPlaySeList(UPARAM(Ref) TArray<FUSoundInfo>& infolist);
    
    UFUNCTION(BlueprintCallable)
    static int32 GetPlayMusicList(UPARAM(Ref) TArray<FUSoundInfo>& infolist);
    
    UFUNCTION(BlueprintCallable)
    static float GetMusicVolume(int32 music_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool GetMusicPos3D(int32 music_handle, UPARAM(Ref) FVector& pos);
    
    UFUNCTION(BlueprintCallable)
    static float GetMusicPitch(int32 music_handle);
    
    UFUNCTION(BlueprintCallable)
    static float GetMusicPan(int32 music_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool GetMusicInfo(int32 music_handle, UPARAM(Ref) FUSoundInfo& Info);
    
    UFUNCTION(BlueprintCallable)
    static float GetMusicBaseVolume();
    
    UFUNCTION(BlueprintCallable)
    static int32 GetLoadedSeBankNum();
    
    UFUNCTION(BlueprintCallable)
    static int32 GetLoadedSeBankList(UPARAM(Ref) TArray<int32>& sebank_list);
    
    UFUNCTION(BlueprintCallable)
    static bool FreeSeBank(int32 se_id);
    
    UFUNCTION(BlueprintCallable)
    static bool CheckVowelPlay(int32 vowel_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool CheckVowelEmpty(int32 vowel_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool CheckVoicePlay(int32 voice_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool CheckVoiceEmpty(int32 voice_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool CheckResumeVowel(int32 vowel_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool CheckResumeVoice(int32 voice_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool CheckMusicPlay(int32 music_handle);
    
    UFUNCTION(BlueprintCallable)
    static bool CanPlayVowel(int32 vowel_index);
    
};

