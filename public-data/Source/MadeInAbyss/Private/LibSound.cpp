#include "LibSound.h"
#include "Kismet/GameplayStatics.h"
#include "MIAGameInstance.h"
#include "MIASingletonObject.h"
#include "MIAGameModeBase.h"
#include "USoundObject.h"
#include "MIAActionVoiceComponent.h"
#include "GameFramework/Character.h"
#include "Components/AudioComponent.h"

ULibSound::ULibSound() {
}

void ULibSound::StopBgm(const float FadeSpeed, const int32 Handle) {
    if (auto* Instance = UMIAGameInstance::GetGameInstance()) {
        Instance->PlayBgmNo = -1;
        Instance->PlayBgmVolume = 1.f;
        Instance->PlayBgmHandle = -1;
    }
    UUSoundObject::StopMusic(Handle, FMath::TruncToInt(FadeSpeed * 60.f));
}

void ULibSound::StopActionVoice(const UObject* WorldContext) {
    auto* Actor = UGameplayStatics::GetPlayerCharacter(WorldContext, 0);
    auto* Voice = Actor ? Actor->FindComponentByClass<UMIAActionVoiceComponent>() : nullptr;
    if (Voice) Voice->StopVoice();
}

UAudioComponent* ULibSound::PlaySystemSe(ESystemSeKind Kind) {
    auto* Singleton = UMIASingletonObject::GetInstance();
    return Singleton ? Singleton->PlaySystemSe(static_cast<int32>(Kind)) : nullptr;
}

void ULibSound::PlayReactionVoice(const UObject* WorldContext, const ESupporterVoiceKind Kind, const float Delay) {
    if (auto* GameMode = Cast<AMIAGameModeBase>(UGameplayStatics::GetGameMode(WorldContext))) {
        GameMode->PlayReactionVoice(Kind, Delay);
    }
}

int32 ULibSound::PlayBgm(const int32 BgmNo, const float Volume, const float FadeSpeed) {
    auto* Instance = UMIAGameInstance::GetGameInstance();
    if (!Instance) return INDEX_NONE;
    if (Instance->PlayBgmHandle != INDEX_NONE && Instance->PlayBgmNo == BgmNo) {
        if (Instance->PlayBgmVolume != Volume) {
            UUSoundObject::SetMusicVolume(Instance->PlayBgmHandle, Volume, 0);
            Instance->PlayBgmVolume = Volume;
        }
        return Instance->PlayBgmHandle;
    }
    if (Instance->PlayBgmHandle != INDEX_NONE) StopBgm(0.5f, INDEX_NONE);
    Instance->PlayBgmNo = BgmNo;
    Instance->PlayBgmVolume = Volume;
    Instance->PlayBgmHandle = UUSoundObject::PlayMusic(BgmNo, Volume, FMath::TruncToInt(FadeSpeed * 60.f));
    return Instance->PlayBgmHandle;
}

UAudioComponent* ULibSound::PlayActionVoice(const UObject* WorldContext, const int32 VoiceNo) {
    auto* Actor = UGameplayStatics::GetPlayerCharacter(WorldContext, 0);
    auto* Voice = Actor ? Actor->FindComponentByClass<UMIAActionVoiceComponent>() : nullptr;
    return Voice ? Voice->PlayVoice(static_cast<uint8>(VoiceNo), 0) : nullptr;
}

void ULibSound::PlayActionSe(AActor* Actor, EActionSeKind Kind, int32 WeaponType) {
    if (auto* Singleton = UMIASingletonObject::GetInstance()) {
        Singleton->PlayActionSe(Actor, static_cast<int32>(Kind), WeaponType, 0);
    }
}


