#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "USoundTestActor.generated.h"

class USoundCue;

UCLASS(Blueprintable)
class USOUNDPLUGIN_API AUSoundTestActor : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MusicId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 VoiceId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SeBank;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SeId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 VowelId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SoundCueId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString MusicSoundWaveName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString VowelSoundWaveName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* MusicSoundCueBase;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* VowelSoundCueBase;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* FaceActor;
    
    AUSoundTestActor(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StopVowel();
    
    UFUNCTION(BlueprintCallable)
    void StopVoice();
    
    UFUNCTION(BlueprintCallable)
    void StopUSound();
    
    UFUNCTION(BlueprintCallable)
    void StopSe();
    
    UFUNCTION(BlueprintCallable)
    void StopMusicSoundCue();
    
    UFUNCTION(BlueprintCallable)
    void StopMusic();
    
    UFUNCTION(BlueprintCallable)
    void PrevVowelID();
    
    UFUNCTION(BlueprintCallable)
    void PrevVoiceID();
    
    UFUNCTION(BlueprintCallable)
    void PrevSeID();
    
    UFUNCTION(BlueprintCallable)
    void PrevMusicID();
    
    UFUNCTION(BlueprintCallable)
    void PlayVowel();
    
    UFUNCTION(BlueprintCallable)
    void PlayVoice();
    
    UFUNCTION(BlueprintCallable)
    void PlayUSound();
    
    UFUNCTION(BlueprintCallable)
    void PlaySe();
    
    UFUNCTION(BlueprintCallable)
    void PlayMusicSoundCue();
    
    UFUNCTION(BlueprintCallable)
    void PlayMusic();
    
    UFUNCTION(BlueprintCallable)
    void NextVowelID();
    
    UFUNCTION(BlueprintCallable)
    void NextVoiceID();
    
    UFUNCTION(BlueprintCallable)
    void NextSeID();
    
    UFUNCTION(BlueprintCallable)
    void NextMusicID();
    
    UFUNCTION(BlueprintCallable)
    void MenuUp();
    
    UFUNCTION(BlueprintCallable)
    void MenuRight();
    
    UFUNCTION(BlueprintCallable)
    void MenuOn();
    
    UFUNCTION(BlueprintCallable)
    void MenuOk();
    
    UFUNCTION(BlueprintCallable)
    void MenuLeft();
    
    UFUNCTION(BlueprintCallable)
    void MenuDown();
    
    UFUNCTION(BlueprintCallable)
    void MenuCancel();
    
};

