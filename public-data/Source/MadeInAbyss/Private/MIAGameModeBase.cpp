#include "MIAGameModeBase.h"
#include "MIAGimmickManagerComponent.h"
#include "MIASignificanceManagerComponent.h"
#include "MIAWeatherManagerComponent.h"
#include "MIACharacterBase.h"
#include "MIAAISupporterBase.h"
#include "Kismet/GameplayStatics.h"
#include "GameFramework/PlayerStart.h"
#include "MIAActionVoiceComponent.h"
#include "MIAVoiceStackInfo.h"
#include "Engine/World.h"
#include "TimerManager.h"

AMIAGameModeBase::AMIAGameModeBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->SignificanceManager = CreateDefaultSubobject<UMIASignificanceManagerComponent>(TEXT("SignificanceManager"));
    this->GimmickManager = CreateDefaultSubobject<UMIAGimmickManagerComponent>(TEXT("GimmickManager"));
    this->WeatherManager = CreateDefaultSubobject<UMIAWeatherManagerComponent>(TEXT("WeatherManager"));
    this->Party.AddDefaulted(5);
    this->BattleCalcSettings = NULL;
}

void AMIAGameModeBase::StopPartyVoice() {
    for (auto* Entry : Party) {
        if (!IsValid(Entry) || !Entry->ActionVoiceComponent) continue;
        auto* Voice = Entry->ActionVoiceComponent;
        if (auto* World = GetWorld()) {
            for (auto& Request : Voice->VoiceStack) World->GetTimerManager().ClearTimer(Request.PreviewTimer);
        }
        Voice->VoiceStack.Empty();
        Voice->StopVoice();
    }
}

void AMIAGameModeBase::PlayReactionVoice(const ESupporterVoiceKind Kind, const float Delay) {
    float Offset = 0.f;
    for (int32 Slot = 1; Slot < Party.Num(); ++Slot) {
        auto* Supporter = Cast<AMIAAISupporterBase>(Party[Slot]);
        if (!IsValid(Supporter)) continue;
        auto* Voice = Supporter->ActionVoiceComponent;
        if (!Voice) continue;
        uint8 Link = 0;
        const uint8 Number = static_cast<uint8>(Voice->GetSupportVoice(Kind, Link));
        if (!Number) continue;
        const float Wait = Delay + Offset;
        if (Wait == 0.f) {
            Voice->PlayVoice(Number, 2);
        } else {
            auto* World = GetWorld();
            if (World) {
                for (auto& Old : Voice->VoiceStack) World->GetTimerManager().ClearTimer(Old.PreviewTimer);
            }
            Voice->VoiceStack.Empty();
            auto& Request = Voice->VoiceStack.AddDefaulted_GetRef();
            Request.Delay = Wait;
            Request.VoiceNo = Number;
            Request.Priority = 2;
            Request.LinkVoiceNo = Link;
            if (World) {
                const TWeakObjectPtr<UMIAActionVoiceComponent> Pending(Voice);
                FTimerDelegate Callback;
                Callback.BindLambda([Pending]() {
                    auto* Component = Pending.Get();
                    if (!Component || Component->VoiceStack.Num() == 0) return;
                    const auto Entry = Component->VoiceStack[0];
                    Component->VoiceStack.Empty();
                    Component->PlayVoice(Entry.VoiceNo, Entry.Priority);
                });
                World->GetTimerManager().SetTimer(Request.PreviewTimer, Callback, FMath::Max(Wait, KINDA_SMALL_NUMBER), false);
            }
        }
        Offset += 0.5f;
    }
}

int32 AMIAGameModeBase::GetUnconditionalParty(TArray<AMIACharacterBase*>& Actors) const {
    Actors.Empty();
    for (auto* Entry : Party) {
        if (IsValid(Entry)) Actors.Add(Entry);
    }
    return Actors.Num();
}

AMIACharacterBase* AMIAGameModeBase::GetPartyMember(int32 CharaID) const {
    for (auto* Member : Party) {
        if (!IsValid(Member)) continue;
        auto* Supporter = Cast<AMIAAISupporterBase>(Member);
        if (Supporter && Supporter->CharaID == CharaID) return Supporter;
    }
    return nullptr;
}

int32 AMIAGameModeBase::GetParty(bool bPlayerOnly, TArray<AMIACharacterBase*>& Actors) const {
    Actors.Empty();
    for (AMIACharacterBase* Member : Party) {
        if (IsValid(Member) && !Member->GetIsDead()) {
            Actors.Add(Member);
        }
        if (bPlayerOnly) break;
    }
    return Actors.Num();
}

AActor* AMIAGameModeBase::GetDefaultPlayerStart(AActor* StartActor) {
    if (IsValid(StartActor)) return StartActor;
    return UGameplayStatics::GetActorOfClass(this, APlayerStart::StaticClass());
}

void AMIAGameModeBase::DeletePartyFromID(int32 ID) {
    for (auto* Entry : Party) {
        auto* Supporter = Cast<AMIAAISupporterBase>(Entry);
        if (Supporter && Supporter->SupporterID == ID) {
            Supporter->Destroy();
            break;
        }
    }
}

void AMIAGameModeBase::AddParty(int32 Index, AMIACharacterBase* Actor) {
    if (Index < 0 || Index >= 256) return;
    if (!Party.IsValidIndex(Index)) Party.SetNumZeroed(Index + 1);
    Party[Index] = Actor;
    if (Cast<AMIAAISupporterBase>(Actor)) OnAddPartyDelegate.Broadcast(Actor);
}


