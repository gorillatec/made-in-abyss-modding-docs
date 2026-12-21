#include "LibLoadingScreen.h"
#include "Engine/Engine.h"
#include "Engine/World.h"
#include "Engine/GameInstance.h"
#include "TimerManager.h"
#include "LoadScreenWidget.h"
#include "UObject/UnrealType.h"

namespace MIAPreviewLoading {
TWeakObjectPtr<ULoadScreenWidget> Active;
FTimerHandle AutoStop;
}
ULibLoadingScreen::ULibLoadingScreen() {
}

void ULibLoadingScreen::StopLoadingScreen() {
    auto* Widget = MIAPreviewLoading::Active.Get();
    MIAPreviewLoading::Active.Reset();
    if (!Widget) return;
    if (auto* World = Widget->GetWorld()) World->GetTimerManager().ClearTimer(MIAPreviewLoading::AutoStop);
    Widget->EndLoadScreen();
}

void ULibLoadingScreen::PlayLoadingScreen(const bool bPlayUntilStopped, const float PlayTime) {
    if (!GEngine || IsRunningCommandlet()) return;
    for (const auto& Context : GEngine->GetWorldContexts()) {
        auto* World = Context.World();
        if (!World || !World->IsGameWorld()) continue;
        auto* Game = World->GetGameInstance();
        if (!Game) continue;
        const auto* Field = FindFProperty<FObjectPropertyBase>(Game->GetClass(), TEXT("LoadWidgetObject"));
        auto* Widget = Field ? Cast<ULoadScreenWidget>(Field->GetObjectPropertyValue_InContainer(Game)) : nullptr;
        if (!Widget) continue;
        StopLoadingScreen();
        MIAPreviewLoading::Active = Widget;
        Widget->StartLoadScreen();
        if (!bPlayUntilStopped) {
            auto Finish = FTimerDelegate::CreateStatic(&ULibLoadingScreen::StopLoadingScreen);
            if (PlayTime > 0.f) World->GetTimerManager().SetTimer(MIAPreviewLoading::AutoStop, Finish, PlayTime, false);
            else MIAPreviewLoading::AutoStop = World->GetTimerManager().SetTimerForNextTick(Finish);
        }
        return;
    }
}


