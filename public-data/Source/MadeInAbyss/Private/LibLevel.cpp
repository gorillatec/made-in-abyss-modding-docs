#include "LibLevel.h"
#include "MIASingletonObject.h"
#include "MIAAngelScriptLevel.h"
#include "Engine/LevelStreaming.h"
#include "Kismet/GameplayStatics.h"
#include "Engine/World.h"
#include "Engine/Engine.h"
#include "GameFramework/WorldSettings.h"
#include "GameFramework/PlayerController.h"

ULibLevel::ULibLevel() {
}

void ULibLevel::SetSubLevelVisible(const UObject* WorldContext, const FName LevelName, const bool bVisible) {
    if (auto* Streaming = UGameplayStatics::GetStreamingLevel(WorldContext, LevelName)) Streaming->SetShouldBeVisible(bVisible);
}

void ULibLevel::LevelInitialize(const UObject* WorldContext) {
    UWorld* World = GEngine ? GEngine->GetWorldFromContextObject(WorldContext, EGetWorldErrorMode::ReturnNull) : nullptr;
    if (!World) return;
    if (auto* Settings = World->GetWorldSettings(false, true)) Settings->KillZ = -5000000.f;
    auto* Controller = World->GetFirstPlayerController();
    if (IsValid(Controller)) {
        Controller->SetInputMode(FInputModeGameOnly());
        Controller->bShowMouseCursor = false;
    }
}

int32 ULibLevel::GetMapIdByName(const UObject* WorldContext) {
    UWorld* World = GEngine ? GEngine->GetWorldFromContextObject(WorldContext, EGetWorldErrorMode::ReturnNull) : nullptr;
    if (!World) return INDEX_NONE;
    const FString Name = World->GetMapName();
    const int32 Prefix = Name.Find(TEXT("Map"), ESearchCase::IgnoreCase);
    return Prefix == INDEX_NONE ? INDEX_NONE : FCString::Atoi(*Name.Mid(Prefix + 3, 2));
}

FName ULibLevel::GetLevelNmae(const int32 MapNo) {
    FString Path(TEXT("/Game/MadeInAbyss/Maps"));
    if (MapNo == 0) Path += TEXT("/Title/Title");
    else if (MapNo == 60) Path += TEXT("/Orth/Orth");
    else Path += FString::Printf(TEXT("/%02d/Map%02d"), MapNo, MapNo);
    return FName(*Path);
}

void ULibLevel::GetAngelScriptLevel(EMIAErrorCodeEnum& OutPin, AMIAAngelScriptLevel*& Level) {
    const auto* Singleton = UMIASingletonObject::GetInstance();
    Level = Singleton ? Singleton->AngelScriptLevel : nullptr;
    OutPin = Level ? EMIAErrorCodeEnum::Succsess : EMIAErrorCodeEnum::Failed;
}


