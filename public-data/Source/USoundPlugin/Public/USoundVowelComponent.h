#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "USoundVowelComponent.generated.h"

class AActor;
class UAudioComponent;
class USkeletalMeshComponent;
class USoundCue;
class UWorld;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class USOUNDPLUGIN_API UUSoundVowelComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UAudioComponent* VowelAudioComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool EnableVowelMorph;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* FaceMesh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName SocketName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool UseUSoundVoice;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString VowelSoundWaveName;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* VowelSoundCueBase;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* VowelSoundCueBase_NoPos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool UsePosition;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool UISound;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName MorphNameA;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName MorphNameI;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName MorphNameU;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName MorphNameE;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName MorphNameO;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool OneTargetOnly;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MorphOpenSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MorphCloseSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MorphOpenWait;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool MorphNormalize;
    
    UUSoundVowelComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    bool StopVowel(bool stop_morph);
    
    UFUNCTION(BlueprintCallable)
    void SetVowelMorph(int32 vowel);
    
    UFUNCTION(BlueprintCallable)
    static void SetLanuageMode(int32 lang_mode);
    
    UFUNCTION(BlueprintCallable)
    static void SetLanguageModeOffset(int32 lang_mode, int32 Offset);
    
    UFUNCTION(BlueprintCallable)
    static void SetLanguageModeLangDir(int32 lang_mode, const FString& lang_dir);
    
    UFUNCTION(BlueprintCallable)
    void SetEnableVowelMorph(bool enable_flg);
    
    UFUNCTION(BlueprintCallable)
    bool PlayVowel(int32 Index, bool voice_flg, float Volume, int32 vowel_handle);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsPlay() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetVowelPlayerType() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetVowelHandle() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetVowel() const;
    
    UFUNCTION(BlueprintCallable)
    static int32 GetLanuageMode();
    
    UFUNCTION(BlueprintCallable)
    static FString GetLanguageModeLangDir(int32 lang_mode);
    
    UFUNCTION(BlueprintCallable)
    static void FeedbackVolumeByWorld(UWorld* World);
    
    UFUNCTION(BlueprintCallable)
    static void FeedbackVolumeByActor(AActor* Actor);
    
    UFUNCTION(BlueprintCallable)
    void FeedbackVolume();
    
};

