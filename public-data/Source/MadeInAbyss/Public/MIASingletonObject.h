#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "MIADebugFlag.h"
#include "MIASingletonObject.generated.h"

class AActor;
class AMIAAngelScriptLevel;
class AMIAGameoverLevelCommon;
class AMIAGameoverLevelUnique;
class UAudioComponent;
class UMIASingletonObject;
class USoundCue;

// Allow the editor to show the explicit world input used by the cooked sound-mix calls.
UCLASS(Blueprintable, meta=(ShowWorldContextPin))
class MADEINABYSS_API UMIASingletonObject : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* SystemSoundAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* ActionSoundAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* FootstepSoundAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* AdvSoundAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAAngelScriptLevel* AngelScriptLevel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAGameoverLevelCommon* GameoverLevelCommon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAGameoverLevelUnique* GameoverLevelUnique;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSoundfxMuted;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIADebugFlag DebugFlag;
    
    UMIASingletonObject();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetVoiceVolume(const float Volume);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetSeVolume(const float Volume);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetMasterVolume(const float Volume);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetEnvSeVolume(const float Volume);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetEnvMuteVolume(const float Volume);
    
    UFUNCTION(BlueprintCallable)
    UAudioComponent* PlaySystemSe(int32 ID);
    
    UFUNCTION(BlueprintCallable)
    UAudioComponent* PlayEnemySe(const AActor* Actor, USoundCue* SoundCue, int32 Kind, int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void PlayCharacterFootStep(const AActor* Actor, bool bIsLeft, bool bIsCrouching, const int32 InSurface);
    
    UFUNCTION(BlueprintCallable)
    UAudioComponent* PlayAdvSe(const int32 ID, const float Volume);
    
    UFUNCTION(BlueprintCallable)
    UAudioComponent* PlayActionSe(const AActor* Actor, int32 Kind, int32 ID, int32 WeaponType);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UMIASingletonObject* GetInstance();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FString GetGameBuildDate();
    
    UFUNCTION(BlueprintCallable)
    void DeathEvent(bool bBeforeAnim);

public:
    void SetDeathContext(uint8 Kind, int32 SourceId) { LastDeathKind = Kind; LastDeathId = SourceId; }

private:
    uint8 LastDeathKind = 0;
    int32 LastDeathId = 0;
};

