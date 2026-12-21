#include "MIAAngelScriptLevel.h"
#include "Kismet/GameplayStatics.h"
#include "MIAPlayerBase.h"
#include "Engine/LevelStreaming.h"
#include "Engine/DirectionalLight.h"
#include "Components/LightComponent.h"
#include "MIAGameInstance.h"
#include "USoundObject.h"
#include "Hash/CityHash.h"
#include "Engine/LatentActionManager.h"
#include "GameplayTagContainer.h"

AMIAAngelScriptLevel::AMIAAngelScriptLevel(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bIsPlayEvent = false;
    this->bStopRandomSpawn = false;
    this->bCanSaved = false;
    this->bNotSaveInEvent = false;
    this->bNotFastTravel = false;
    this->bUseReturnPoint = false;
    this->CurseVolume = 1.00f;
}

void AMIAAngelScriptLevel::UnsetReturnPoint(const AActor* Point) {
    ReturnPointList.Remove(const_cast<AActor*>(Point));
    SelectReturnPoint();
}

void AMIAAngelScriptLevel::UnloadSubLevel(FName LevelName) {
    const int32* Key = SubLevelMap.Find(LevelName);
    if (!Key) return;
    if (GetWorld()) {
        FLatentActionInfo Action;
        Action.UUID = *Key;
        UGameplayStatics::UnloadStreamLevel(this, LevelName, Action, false);
    }
    SubLevelMap.Remove(LevelName);
}



void AMIAAngelScriptLevel::SetReturnPoint(const AActor* Point, const bool bInCanSaved, const int32 Priority) {
    if (!Point) return;
    auto& Info = ReturnPointList.FindOrAdd(const_cast<AActor*>(Point));
    Info.Priority = Priority;
    Info.bCanSave = bInCanSaved;
    SelectReturnPoint();
}


void AMIAAngelScriptLevel::SetCurseVolume(const float Volume) {
    CurseVolume = Volume;
    const auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game || Game->PlayBgmHandle == INDEX_NONE) return;
    const float TargetVolume = Volume * Game->PlayBgmVolume;
    if (UUSoundObject::GetMusicVolume(Game->PlayBgmHandle) != TargetVolume) {
        UUSoundObject::SetMusicVolume(Game->PlayBgmHandle, TargetVolume, 0);
    }
}





void AMIAAngelScriptLevel::LoadSubLevelCompleted() {
    --PendingSubLevels;
}


bool AMIAAngelScriptLevel::IsSubLevelLoaded() {
    return PendingSubLevels == 0;
}





FLinearColor AMIAAngelScriptLevel::GetLightColor() {
    auto* LightActor = Cast<ADirectionalLight>(UGameplayStatics::GetActorOfClass(this, ADirectionalLight::StaticClass()));
    auto* Light = LightActor ? LightActor->GetLightComponent() : nullptr;
    if (!Light) return FLinearColor::White;
    auto Color = Light->GetLightColor() * Light->Intensity;
    Color.A = 1.f;
    return Color;
}










bool AMIAAngelScriptLevel::CanUseBulletinShip() {
    const auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(this, 0));
    if (!Player || bIsPlayEvent || !bCanSaved || bNotSaveInEvent) return false;
    return !Player->HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Flag.IsInSafeHouse"), false))
        && !Player->HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.AbyssCursing"), false));
}

bool AMIAAngelScriptLevel::CanFastTravel() {
    auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this,0));
    return Player && !Player->ASIsBusy(true, false) && !bNotSaveInEvent && !bNotFastTravel;
}

void AMIAAngelScriptLevel::AsyncLoadSubLevel(FName LevelName) {
    if (SubLevelMap.Contains(LevelName) || !GetWorld()) return;
    const FString NameString = LevelName.ToString();
    const FTCHARToUTF8 Encoded(*NameString);
    const int32 Key = static_cast<int32>(CityHash32(Encoded.Get(), Encoded.Length()));
    SubLevelMap.Add(LevelName, Key);
    ++PendingSubLevels;
    FLatentActionInfo Action;
    Action.CallbackTarget = this;
    Action.ExecutionFunction = TEXT("LoadSubLevelCompleted");
    Action.UUID = Key;
    Action.Linkage = 0;
    UGameplayStatics::LoadStreamLevel(this, LevelName, true, false, Action);
}

void AMIAAngelScriptLevel::ASRemoteEvent(const FName EventName) {
    RemoteEvent(EventName);
}

void AMIAAngelScriptLevel::SelectReturnPoint() {
    int32 Top = MIN_int32;
    ActiveReturnPoint.Reset();
    bCanSaved = false;
    for (const auto& Pair : ReturnPointList) {
        if (!IsValid(Pair.Key) || Pair.Value.Priority < Top) continue;
        ActiveReturnPoint = Pair.Key;
        bCanSaved = Pair.Value.bCanSave;
        Top = Pair.Value.Priority;
    }
    bUseReturnPoint = ActiveReturnPoint.IsValid();
}
