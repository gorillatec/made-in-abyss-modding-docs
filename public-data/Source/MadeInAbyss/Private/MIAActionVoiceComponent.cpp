#include "MIAActionVoiceComponent.h"
#include "Sound/SoundCue.h"
#include "Components/AudioComponent.h"
#include "Kismet/GameplayStatics.h"
#include "MIAGameInstance.h"
#include "MIAAISupporterBase.h"
#include "MIACharacterBase.h"
#include "MIAPlayerBase.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIASingletonObject.h"
#include "MIAAngelScriptLevel.h"

UMIAActionVoiceComponent::UMIAActionVoiceComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->VoiceBank = 0;
    this->VoiceSoundAsset = NULL;
}

void UMIAActionVoiceComponent::StopVoice() {
    if (Playing.IsValid()) Playing->Stop();
    Playing.Reset();
    CurrentPriority = 0;
}

UAudioComponent* UMIAActionVoiceComponent::PlayVoice2D(const uint8 VoiceNo) {
    if (!VoiceSoundAsset || bSuppressVoicePlayback || !GetWorld()) return nullptr;
    auto* Audio = UGameplayStatics::SpawnSound2D(GetWorld(), VoiceSoundAsset);
    if (Audio) {
        Audio->SetIntParameter(TEXT("High"), VoiceNo / 10);
        Audio->SetIntParameter(TEXT("Low"), VoiceNo % 10);
        Playing = Audio;
        LastVoiceNumber = VoiceNo;
        CurrentPriority = 0;
    }
    return Audio;
}

UAudioComponent* UMIAActionVoiceComponent::PlayVoice(const uint8 VoiceNo, const uint8 Priority) {
    if (!VoiceSoundAsset || !GetOwner() || GetOwner()->IsHidden()) return nullptr;
    if (Playing.IsValid() && Playing->IsPlaying() && CurrentPriority > Priority) return nullptr;
    StopVoice();
    auto* Audio = UGameplayStatics::SpawnSoundAttached(VoiceSoundAsset, GetOwner()->GetRootComponent());
    if (Audio) {
        Audio->SetIntParameter(TEXT("High"), VoiceNo / 10);
        Audio->SetIntParameter(TEXT("Low"), VoiceNo % 10);
        Playing = Audio;
        CurrentPriority = Priority;
    }
    return Audio;
}

void UMIAActionVoiceComponent::PlayLotVoice(ESupporterVoiceKind Kind) {
    const auto* Choices = VoiceChoices.Find(Kind);
    if (Choices && Choices->Num()) PlayVoice((*Choices)[FMath::RandHelper(Choices->Num())], 0);
}

void UMIAActionVoiceComponent::Load() {
    const auto* Instance = UMIAGameInstance::GetGameInstance();
    const TCHAR* Lang = Instance && Instance->Option.VoiceLanguage ? TEXT("ja") : TEXT("en");
    const FString Path = FString::Printf(TEXT("/Game/MadeInAbyss/Sounds/CueVoice/%s/A_Voice%04d_Cue.A_Voice%04d_Cue"), Lang, VoiceBank, VoiceBank);
    VoiceSoundAsset = LoadObject<USoundCue>(nullptr, *Path, nullptr, LOAD_NoWarn);
}

int32 UMIAActionVoiceComponent::GetSupportVoice(ESupporterVoiceKind Kind, uint8& LinkVoiceNo) {
    LinkVoiceNo = 0;
    if (!VoiceSoundAsset) return 0;
    auto* Player = GetWorld() ? Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(this, 0)) : nullptr;
    if (Player && !Player->GetIsDead() && Kind != ESupporterVoiceKind::CurseRes &&
        Player->HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.AbyssCursing"), false))) return 0;
    auto* Speaker = Cast<AMIACharacterBase>(GetOwner());
    if (!Speaker || (Speaker->GetIsDead() && Kind != ESupporterVoiceKind::Dead)) return 0;
    const auto* Singleton = UMIASingletonObject::GetInstance();
    if (Singleton && Singleton->AngelScriptLevel && Singleton->AngelScriptLevel->bIsPlayEvent) return 0;

    if (!SupporterVoiceTable.LotTable.Num()) {
        if (auto* Supporter = Cast<AMIAAISupporterBase>(Speaker)) {
            UMIADatabaseFunctionLibrary::GetSupporterVoiceTable(SupporterVoiceTable, Supporter->CharaID);
        }
    }
    const int32 Slot = static_cast<int32>(Kind);
    if (!SupporterVoiceTable.LotTable.IsValidIndex(Slot)) {
        const auto* Options = VoiceChoices.Find(Kind);
        return Options && Options->Num() ? (*Options)[FMath::RandHelper(Options->Num())] : 0;
    }
    const auto& Rows = SupporterVoiceTable.LotTable[Slot].VoiceInfo;
    const auto Eligible = [this, &Rows](const FMIASupporterVoiceInfo& Row) {
        if (Rows.Num() > 1 && !Row.bIsRepeat && LastVoiceNumber == Row.VoiceNo) return false;
        return Row.bManyTimes || !UsedSupportVoiceNumbers.Contains(Row.VoiceNo);
    };
    int32 Weight = 0;
    if (Rows.Num() > 1) {
        for (const auto& Row : Rows) if (Eligible(Row)) Weight += Row.Rate;
    }
    int32 Pick = Weight > 0 ? FMath::RandHelper(Weight) + 1 : 1;
    for (const auto& Row : Rows) {
        if (!Eligible(Row)) continue;
        if (Rows.Num() > 1 && (Pick -= Row.Rate) > 0) continue;
        if (!Row.bManyTimes) UsedSupportVoiceNumbers.Add(Row.VoiceNo);
        LinkVoiceNo = Row.LinkVoiceNo;
        return Row.VoiceNo;
    }
    return 0;
}


