#include "MIAGameInstance.h"
#include "Engine/Engine.h"
#include "Engine/GameViewportClient.h"
#include "MIAFlagManagerSubsystem.h"
#include "MIAAngelScriptLevel.h"
#include "MIASingletonObject.h"
#include "Kismet/GameplayStatics.h"
#include "MIASaveGame.h"
#include "MIASystemSaveGame.h"
#include "MIAPlayerBase.h"
#include "MIAPlayerController.h"
#include "MIACharacterStatus.h"
#include "MIABackPackComponent.h"
#include "LibFade.h"
#include "MIADatabaseFunctionLibrary.h"
#include "Engine/World.h"
#include "MIAQuestInfo.h"
#include "MIAOrderQuestInfo.h"
#include "MIAEventMessage.h"
#include "MIAItemInfomation.h"
#include "MIAMappingFunctionLibrary.h"
#include "MIAEventMarkingPointInfo.h"
#include "MIASetupItemManager.h"
#include "MIASpawnManager.h"
#include "Blueprint/UserWidget.h"
#include "Kismet/KismetSystemLibrary.h"
#include "MIAHoldingItemManagerComponent.h"
#include "MIAHoldingItemInterface.h"
#include "MIAHoldingItemBase.h"

namespace MIAPreview {
FString Slot(int32 Number, bool Hello) {
    // Reserve a separate editor namespace to keep all retail profiles untouched.
    return FString::Printf(TEXT("MadeInAbyss_SDK_Preview_%s_Slot%02d"), Hello ? TEXT("Hello") : TEXT("Deep"), Number);
}
const FString System(TEXT("MadeInAbyss_SDK_Preview_System"));
}

UMIAGameInstance::UMIAGameInstance() {
    this->ShippingCountry = TEXT("I18N");
    this->bIsSysLoad = false;
    this->bIsSaveData = false;
    this->PlayBgmNo = -1;
    this->PlayBgmVolume = 1.00f;
    this->PlayBgmHandle = -1;
    this->TitleIndex = -1;
    this->Money = 3000;
    this->bIsHelloMode = false;
    this->bRegMode = false;
    this->bForceExplorerCloth = false;
    this->HiredSupporter.AddDefaulted(4);
    this->PlayTime = 20.10f;
    this->PlayCount = 1;
    this->EventProgress = 0;
    this->bClearedHello = false;
    this->bReleasedDeep = true;
    this->EnemyLotteryList.AddDefaulted(50);
    this->MenuIndex = 1;
    this->PlayEventNo = 0;
    this->PlayMapNo = 1;
    this->PrevMapNo = 0;
    this->PrevMapPoint = 0;
    this->EventFlags.AddDefaulted(256);
    this->EventValues.AddDefaulted(80);
    this->LoadWidget = NULL;
    this->LoadWidgetObject = NULL;
    this->AutoSaveWidget = NULL;
    this->AutoSaveWidgetObject = NULL;
    this->bAbyssTimeTick = false;
    this->WeatherState = NULL;
    this->bEventWeatherEnabled = false;
    this->EventWeatherVolumeIndex = -1;
    this->bResetWeather = false;
    this->bPauseWeather = false;
    this->GimmickState = NULL;
    this->SpawnManager = NULL;
    this->PhantomManager = NULL;
    this->SetupItemManager = NULL;
    this->SystemSaveGame = NULL;
    this->CurrentSaveGame = NULL;
    this->DeleteSaveGame = NULL;
    this->MergedTutorialFlags.AddDefaulted(8);
    this->bSaveLoadCompleted = false;
    this->RetireSaveGame = NULL;
    this->LSD_PlayVoiceID = 0;
}


void UMIAGameInstance::UpdateQuestMark() {
    OnQuestMarksUpdated.Broadcast();
}

void UMIAGameInstance::ShowAutoSaveIcon(const bool bFlag) {
    if (!AutoSaveWidgetObject) return;
    if (!bAutoSaveIconAttached && GetWorld() && GetWorld()->GetGameViewport()) {
        GetWorld()->GetGameViewport()->AddViewportWidgetContent(AutoSaveWidgetObject->TakeWidget(), 101);
        bAutoSaveIconAttached = true;
    }
    AutoSaveWidgetObject->SetVisibility(bFlag ? ESlateVisibility::SelfHitTestInvisible : ESlateVisibility::Collapsed);
}

void UMIAGameInstance::SetTutorialFlag(const int32 ID) {
    const auto Row = UMIADatabaseFunctionLibrary::GetTutorialInfo(ID);
    const int32 Bit = Row.FlagNo;
    if (!Row.ID || Bit < 0 || Bit > 65535) return;
    if (!MergedTutorialFlags.IsValidIndex(Bit/8)) MergedTutorialFlags.SetNumZeroed(Bit/8 + 1);
    MergedTutorialFlags[Bit/8] |= 1 << (Bit & 7);
}

int32 UMIAGameInstance::SetSupporter(const int32 SupporterID) {
    const int32 Slot = HiredSupporter.IndexOfByKey(0);
    if (Slot != INDEX_NONE) HiredSupporter[Slot] = SupporterID;
    return Slot;
}

void UMIAGameInstance::SetSpecificIndexSupporter(const int32 Index, const int32 SupporterID) {
    if (HiredSupporter.IsValidIndex(Index)) HiredSupporter[Index] = SupporterID;
}

void UMIAGameInstance::SetQuestSurveyCountup() {
    for (auto& Entry : QuestManager.OrderQuests) {
        const auto Quest = UMIADatabaseFunctionLibrary::GetMIAQuestInfo(Entry.ID);
        if (Quest.Category != EQuestCategory::QC_Survey || (Quest.MapNo > 0 && Quest.MapNo != PlayMapNo)) continue;
        if (!Entry.Works.Num()) Entry.Works.Add(0);
        Entry.Works[0] = FMath::Min(Quest.SurveyCount, Entry.Works[0]+1);
        Entry.bAchieve = Entry.Works[0] >= Quest.SurveyCount;
    }
    UpdateQuestMark();
}

void UMIAGameInstance::SetQuestSubjugation(const int32 EnemyId, const EWeaponKind WeaponKind) {
    for (auto& Entry : QuestManager.OrderQuests) {
        const auto Quest = UMIADatabaseFunctionLibrary::GetMIAQuestInfo(Entry.ID);
        if (!Quest.TargetEnemies.Num() || Entry.bAchieve) continue;
        const int32 Filter = int32(Quest.Category) - int32(EQuestCategory::QC_SubjugationPickel);
        static const int32 Weapons[] = {1, 6, 3, 2};
        if (Filter >= 0 && Filter < 4 && int32(WeaponKind) != Weapons[Filter]) continue;
        Entry.Works.SetNumZeroed(Quest.TargetEnemies.Num());
        bool Done = true;
        for (int32 I = 0; I < Quest.TargetEnemies.Num(); ++I) {
            const auto& Target = Quest.TargetEnemies[I];
            if (Target.ID == EnemyId && Entry.Works[I] < Target.Num) ++Entry.Works[I];
            Done &= Entry.Works[I] >= Target.Num;
        }
        Entry.bAchieve = Done;
    }
    UpdateQuestMark();
}

bool UMIAGameInstance::SetOrderQuestWork(const int32 ID, const int32 Index, const int32 Value) {
    for (auto& Q : QuestManager.OrderQuests) if (Q.ID == ID && Q.Works.IsValidIndex(Index)) { Q.Works[Index] = Value; return true; }
    return false;
}

bool UMIAGameInstance::SetOrderQuestAchieve(const int32 ID, const bool bFlag) {
    for (auto& Q : QuestManager.OrderQuests) if (Q.ID == ID) { Q.bAchieve = bFlag; return true; }
    return false;
}


void UMIAGameInstance::SetMapInfo(const int32 InPlayNo, const int32 InPrevNo, const int32 InPrevPoint) {
    PlayMapNo = InPlayNo;
    PrevMapNo = InPrevNo;
    PrevMapPoint = InPrevPoint;
}

void UMIAGameInstance::SetFastTravelParam(const float InLife, const float InMaxLife, const float InDecLife, const float InSatiety, const float InDecSatiety) {
    TravelLife = InLife;
    TravelMaxLife = InMaxLife;
    TravelLifeCost = InDecLife;
    TravelSatiety = InSatiety;
    TravelSatietyCost = InDecSatiety;
}

void UMIAGameInstance::SetEventValue(const int32 FlagNo, const int32 Value) {
    if (EventValues.IsValidIndex(FlagNo)) EventValues[FlagNo] = Value;
}

void UMIAGameInstance::SetAbyssTime(const int32 Hour, const int32 Minute) {
    // One in-game hour is 300 seconds.
    const float NewTime = FMath::Clamp(Hour, 0, 23) * 300.f + FMath::Clamp(Minute, 0, 59) * 5.000000476837158f;
    AbyssTimeDelta += NewTime - AbyssTime;
    AbyssTime = NewTime;
}

void UMIAGameInstance::SaveSystemData() {
    SystemSaveGame = NewObject<UMIASystemSaveGame>(this);
    SystemSaveGame->Option = Option;
    SystemSaveGame->InputMapping = InputMapping;
    SystemSaveGame->MergedTutorialFlags = MergedTutorialFlags;
    SystemSaveGame->bClearedHello = bClearedHello;
    SystemSaveGame->bReleasedDeep = bReleasedDeep;
    const bool Ok = UGameplayStatics::SaveGameToSlot(SystemSaveGame, MIAPreview::System, 0);
    OnSystemSaveCompleted.Broadcast(Ok);
}

void UMIAGameInstance::SaveGame(const int32 SlotNo, const bool bIsHello) {
    bSaveLoadCompleted = false;
    bool Ok = false;
    if (SlotNo >= 0 && SlotNo < 8) {
        MakeSaveData(PlayMapNo > 0 && PlayMapNo <= 50);
        CurrentSaveGame->SaveHeader.SlotNo = uint8(SlotNo);
        CurrentSaveGame->SaveHeader.bIsHelloMode = bIsHello;
        Ok = UGameplayStatics::SaveGameToSlot(CurrentSaveGame, MIAPreview::Slot(SlotNo,bIsHello), 0);
        if (Ok) bIsSaveData = true;
    }
    bSaveLoadCompleted = true;
    OnSaveCompleted.Broadcast(Ok);
}

void UMIAGameInstance::ReturnSysMenuOrth_Implementation() {
    if (RetireSaveGame) {
        RestorePreviewData(RetireSaveGame);
        RetireSaveGame = nullptr;
    }
}

bool UMIAGameInstance::RemoveSupporter(const int32 Index) {
    if (!HiredSupporter.IsValidIndex(Index) || HiredSupporter[Index] <= 0) return false;
    HiredSupporter[Index] = 0;
    return true;
}

void UMIAGameInstance::RemoveEventMarkingPoint(const int32 EventId, const int32 SubIndex) {
    UMIAMappingFunctionLibrary::RemoveEventMarkingPoint(EventId, SubIndex);
    OnRemoveEventMarkingPoint(EventId, SubIndex);
}

void UMIAGameInstance::RemoveAllEventMarkingPoint() {
    if (auto* Flags = GetFlagManager()) {
        const auto Before = Flags->EventMarkingInfos;
        for (const auto& Entry : Before) OnRemoveEventMarkingPoint(Entry.EventId, Entry.SubIndex);
        Flags->EventMarkingInfos.Empty();
    }
}


bool UMIAGameInstance::PlayTutorial(int32 tutorialId, bool bUseQueue) {
    if (IsTutorialViewed(tutorialId) || !UMIADatabaseFunctionLibrary::GetTutorialInfo(tutorialId).ID) return false;
    if (bUseQueue) TutorialQueueForPlayback.AddUnique(tutorialId);
    else {
        TutorialQueueForPlayback.Remove(tutorialId);
        TutorialQueueForPlayback.Insert(tutorialId,0);
    }
    SetTutorialFlag(tutorialId);
    return true;
}

bool UMIAGameInstance::OrbitingTakeOver_Implementation(const bool bTakeOver) {
    return false;
}



void UMIAGameInstance::MakeSaveData(const bool LevelSave) {
    CurrentSaveGame = NewObject<UMIASaveGame>(this);
    CurrentSaveGame->SavedDataVersion = 1;
    CurrentSaveGame->bLevelSnapshot = LevelSave;
    if (GetWorld()) {
        if (auto* Local = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(this, 0))) {
            if (const auto* Stats = Local->StatusManager) {
                CurrentSaveGame->PreviewPlayerAttribute = Stats->Attribute;
                CurrentSaveGame->PreviewLife = Stats->Life;
                CurrentSaveGame->PreviewSatiety = Stats->Satiety;
                CurrentSaveGame->PreviewStamina = Stats->Stamina;
                CurrentSaveGame->PreviewLoadGauge = Stats->RisingLoadGauge;
                CurrentSaveGame->PreviewLoadTimer = Stats->RisingLoadReleaseTimer;
            }
            if (Local->BackpackComponent) CurrentSaveGame->PreviewPlayerPack = Local->BackpackComponent->BackPack;
        }
    }
    if (!LevelSave && SpawnManager) CurrentSaveGame->PreviewMapStayTime = SpawnManager->MapStayTime;
    auto& Header = CurrentSaveGame->SaveHeader;
    Header.State = 1;
    Header.DateTime = FDateTime::Now();
    Header.bIsHelloMode = bIsHelloMode;
    Header.PlayerLevel = uint8(PlayerAttribute.ExplorerManager.Level);
    Header.PlayerWhistle = uint8(PlayerAttribute.Whistle);
    Header.PlayerName = PlayerAttribute.Name;
    Header.PlayLocation = uint8(PlayMapNo);
    Header.EventNo = PlayEventNo;
    Header.PlayTime = PlayTime;
    Header.PlayCount = uint8(PlayCount);
    Header.EventProgress = uint8(EventProgress);
    Header.TutorialFlags = MergedTutorialFlags;
    Header.LocationText = UMIADatabaseFunctionLibrary::GetMIAMapName(PlayMapNo, 0);
    Header.DateTimeString = Header.DateTime.ToString();
    Header.PlayTimeString = FTimespan::FromSeconds(PlayTime).ToString();
    CurrentSaveGame->PlayerAttribute = PlayerAttribute;
    CurrentSaveGame->BackPackContents = BackPackContents;
    CurrentSaveGame->Money = Money;
    CurrentSaveGame->Itembox = Itembox;
    CurrentSaveGame->ImportantBag = ImportantBag;
    CurrentSaveGame->HiredSupporter = HiredSupporter;
    CurrentSaveGame->PlayCount = PlayCount;
    CurrentSaveGame->EventProgress = EventProgress;
    CurrentSaveGame->QuestManager = QuestManager;
    CurrentSaveGame->EnemyLotteryList = EnemyLotteryList;
    CurrentSaveGame->PlayEventNo = PlayEventNo;
    CurrentSaveGame->PlayMapNo = PlayMapNo;
    CurrentSaveGame->PrevMapNo = PrevMapNo;
    CurrentSaveGame->PrevMapPoint = PrevMapPoint;
    CurrentSaveGame->EventFlags = EventFlags;
    CurrentSaveGame->EventValues = EventValues;
    CurrentSaveGame->BackLogs = BackLogs;
    if (LevelSave && GetWorld()) {
        if (auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this, 0))) {
            if (Player->StatusManager) CurrentSaveGame->PlayerAttribute = Player->StatusManager->Attribute;
            if (Player->BackpackComponent) CurrentSaveGame->BackPackContents = Player->BackpackComponent->BackPack;
        }
    }
}

TArray<FMIALog> UMIAGameInstance::MakeBackLogList() const {
    auto Logs = BackLogs;
    Logs.Append(TempBackLogs);
    return Logs;
}

void UMIAGameInstance::LoadSystemData() {
    bIsSysLoad = false;
    if (UGameplayStatics::DoesSaveGameExist(MIAPreview::System,0)) {
        SystemSaveGame = Cast<UMIASystemSaveGame>(UGameplayStatics::LoadGameFromSlot(MIAPreview::System,0));
        if (SystemSaveGame) {
            Option = SystemSaveGame->Option;
            InputMapping = SystemSaveGame->InputMapping;
            MergedTutorialFlags = SystemSaveGame->MergedTutorialFlags;
            bClearedHello = SystemSaveGame->bClearedHello;
            bReleasedDeep = SystemSaveGame->bReleasedDeep;
            bIsSysLoad = true;
        }
    }
    OnSystemLoadCompleted.Broadcast(bIsSysLoad);
}

void UMIAGameInstance::LoadGame(const int32 SlotNo, const bool bIsHello) {
    bSaveLoadCompleted = false;
    const auto Name = MIAPreview::Slot(SlotNo,bIsHello);
    auto* Data = SlotNo >= 0 && SlotNo < 8 && UGameplayStatics::DoesSaveGameExist(Name,0)
        ? Cast<UMIASaveGame>(UGameplayStatics::LoadGameFromSlot(Name,0)) : nullptr;
    if (Data) RestorePreviewData(Data);
    bSaveLoadCompleted = true;
    OnLoadCompleted.Broadcast(Data != nullptr);
}

void UMIAGameInstance::ListupSaveData() {
    SlotInfos.Reset();
    bIsSaveData = false;
    for (bool Hello : {false, true}) {
        for (int32 Slot = 0; Slot < 8; ++Slot) {
            const FString Name = MIAPreview::Slot(Slot, Hello);
            if (!UGameplayStatics::DoesSaveGameExist(Name,0)) continue;
            if (auto* Data = Cast<UMIASaveGame>(UGameplayStatics::LoadGameFromSlot(Name,0))) {
                SlotInfos.Add(Data->SaveHeader);
                bIsSaveData = true;
            }
        }
    }
    bSaveLoadCompleted = true;
    OnListupCompleted.Broadcast();
}

bool UMIAGameInstance::IsTutorialViewed(const int32 ID) {
    const auto Row = UMIADatabaseFunctionLibrary::GetTutorialInfo(ID);
    const int32 Bit = Row.FlagNo;
    return Row.ID && Bit >= 0 && MergedTutorialFlags.IsValidIndex(Bit/8) && (MergedTutorialFlags[Bit/8] & (1 << (Bit & 7))) != 0;
}

bool UMIAGameInstance::IsRetireHide() const {
    return bIsHelloMode && PlayEventNo >= 100451;
}

bool UMIAGameInstance::IsPlayEvent() const {
    const auto* Singleton = UMIASingletonObject::GetInstance();
    return Singleton && Singleton->AngelScriptLevel && Singleton->AngelScriptLevel->bIsPlayEvent;
}

bool UMIAGameInstance::IsOrthMap() const {
    return UGameplayStatics::GetCurrentLevelName(this, true).Equals(TEXT("Map80"));
}

bool UMIAGameInstance::IsNameDifferentLanguage() const {
    return PlayerAttribute.NameLanguage != Option.DisplayLanguage;
}

bool UMIAGameInstance::IsLevelSaveData() {
    return CurrentSaveGame && CurrentSaveGame->bLevelSnapshot;
}

bool UMIAGameInstance::IsGameLoaded() {
    return CurrentSaveGame != nullptr;
}

bool UMIAGameInstance::IsFastTravelParam() const {
    return TravelLifeCost != 0.f || TravelSatietyCost != 0.f;
}

bool UMIAGameInstance::IsEventMarkingPoint(const int32 EventId, const int32 SubIndex) {
    return UMIAMappingFunctionLibrary::IsEventMarkingPoint(EventId, SubIndex);
}

bool UMIAGameInstance::IsEventFlag(const int32 FlagNo) {
    return FlagNo >= 0 && EventFlags.IsValidIndex(FlagNo / 8)
        && (EventFlags[FlagNo / 8] & (1u << (FlagNo & 7))) != 0;
}

bool UMIAGameInstance::IsActiveEventSkip(const bool bIsSequence) const {
    if ((Option.ConfirmEventSkip || bIsSequence) && (ULibFade::IsFadeOut(this) || !ULibFade::IsFaded(this))) return false;
    const auto* PC = GetWorld() ? Cast<AMIAPlayerController>(GetWorld()->GetFirstPlayerController()) : nullptr;
    return !PC || !PC->bDisableSkipConfirm;
}


bool UMIAGameInstance::InitializeNewGame_Implementation(bool bKeepPlayTime) {
    if (!bKeepPlayTime) PlayTime = 0.0;
    PlayerAttribute = FMIACharacterAttribute();
    BackPackContents = FMIABackPack();
    Itembox = FMIAItemBox();
    ImportantBag = FMIAImportantBag();
    Money = EventProgress = PlayEventNo = 0;
    QuestManager.OrderQuests.Reset();
    HiredSupporter.Reset();
    EventFlags.Reset();
    EventValues.Reset();
    BackLogs.Reset();
    TempBackLogs.Reset();
    TutorialQueueForPlayback.Reset();
    PlayMapNo = 60;
    PrevMapNo = PrevMapPoint = 0;
    ++PlayCount;
    return true;
}


bool UMIAGameInstance::InitializeMapGimmicks_Implementation(const int32 MapId) {
    return false;
}

void UMIAGameInstance::InitializeHelloParamater(const FMIAHelloParamater& Paramater) {
    PlayerAttribute.ExplorerManager.Level = Paramater.Level;
    PlayerAttribute.SkillManager.ExplorerLv = Paramater.Level;
    auto& Flags = PlayerAttribute.SkillManager.ReleaseFlags;
    Flags.Reset();
    for (int32 Id : Paramater.SkillIds) {
        if (Id < 0 || Id > 65535) continue;
        if (!Flags.IsValidIndex(Id/8)) Flags.SetNumZeroed(Id/8 + 1);
        Flags[Id/8] |= 1 << (Id & 7);
    }
}


void UMIAGameInstance::InitFastTravelParam() {
    TravelLife = TravelMaxLife = TravelLifeCost = 0.f;
    TravelSatiety = TravelSatietyCost = 0.f;
}

bool UMIAGameInstance::HasOrderQuest(const int32 ID) const {
    return QuestManager.OrderQuests.ContainsByPredicate([ID](const FMIAOrderQuestInfo& Q){ return Q.ID == ID; });
}

bool UMIAGameInstance::HasItemKind(const EItemKind InKind, const bool bBackpack, const bool bItembox, const bool bImportant) const {
    return ExpandHasItemKind(InKind, INDEX_NONE, bBackpack, bItembox, bImportant);
}

bool UMIAGameInstance::HasItem(const int32 ID, const bool bBackpack, const bool bItembox, const bool bImportant) const {
    return (bBackpack && BackPackContents.Units(ID) > 0)
        || (bItembox && Itembox.Units(ID) > 0)
        || (bImportant && ImportantBag.Units(ID) > 0);
}

bool UMIAGameInstance::HasClientQuest(const int32 CharaID) const {
    for (const auto& Order : QuestManager.OrderQuests) {
        const auto Quest = UMIADatabaseFunctionLibrary::GetMIAQuestInfo(Order.ID);
        if (Quest.ID && Quest.ClientId == CharaID && static_cast<uint8>(Quest.Kind) != 0) return true;
    }
    return false;
}

void UMIAGameInstance::GoToOrth_Implementation() {
    if (auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this, 0))) {
        if (Player->StatusManager) PlayerAttribute = Player->StatusManager->Attribute;
        if (Player->BackpackComponent) BackPackContents = Player->BackpackComponent->BackPack;
    }
    PrevMapNo = PlayMapNo;
    PlayMapNo = 60;
    bAbyssTimeTick = false;
}

void UMIAGameInstance::GoToAbyss_Implementation() {
    EnemyLotteryList.Init(0, 50);
    MakeSaveData(false);
    RetireSaveGame = CurrentSaveGame;
    CurrentSaveGame = nullptr;
}

float UMIAGameInstance::GetVoiceVolume() {
    return 0.0f;
}

FText UMIAGameInstance::GetUserNameOfDisplayLanguage() const {
    return PlayerAttribute.NameLanguage == Option.DisplayLanguage ? FText::FromString(PlayerAttribute.Name) : GetDefaultName();
}

int32 UMIAGameInstance::GetSupporterNum() const {
    int32 Count = 0;
    for (const int32 Entry : HiredSupporter) if (Entry != 0) ++Count;
    return Count;
}

int32 UMIAGameInstance::GetSupporterIndex(const int32 SupporterID) const {
    return HiredSupporter.IndexOfByKey(SupporterID);
}

int32 UMIAGameInstance::GetStageFloorNo() const {
    if (PlayMapNo > 38) return 5;
    if (PlayMapNo > 29) return 4;
    if (PlayMapNo > 20) return 3;
    return PlayMapNo > 9 ? 2 : 1;
}

float UMIAGameInstance::GetSeVolume() {
    return 0.0f;
}

void UMIAGameInstance::GetScreenResolutions(TArray<FString>& List, TArray<FVector2D>& Values) {
    TArray<FIntPoint> Sizes;
    if (!UKismetSystemLibrary::GetSupportedFullscreenResolutions(Sizes)) return;
    List.Reserve(Sizes.Num());
    Values.Reserve(Sizes.Num());
    for (const FIntPoint& Size : Sizes) {
        List.Add(FString::Printf(TEXT("%dx%d"), Size.X, Size.Y));
        Values.Emplace(Size.X, Size.Y);
    }
}

int32 UMIAGameInstance::GetOrderQuestWork(const int32 ID, const int32 Index) const {
    for (const auto& Q : QuestManager.OrderQuests) if (Q.ID == ID && Q.Works.IsValidIndex(Index)) return Q.Works[Index];
    return 0;
}

int32 UMIAGameInstance::GetOptionHelpGuide() const {
    return static_cast<int32>(Option.HelpGuide);
}

int32 UMIAGameInstance::GetLastSaveSlot(const bool bIsSkipAuto, bool& bIsHello) {
    int32 Result = INDEX_NONE;
    FDateTime Latest = FDateTime::MinValue();
    bIsHello = false;
    for (const auto& Header : SlotInfos) {
        if (!Header.State || (bIsSkipAuto && Header.SlotNo == 0) || Header.DateTime <= Latest) continue;
        Result = Header.SlotNo;
        Latest = Header.DateTime;
        bIsHello = Header.bIsHelloMode;
    }
    return Result;
}

UMIAGameInstance* UMIAGameInstance::GetGameInstance() {
    if (!GEngine || !GEngine->GameViewport) {
        return nullptr;
    }
    const FWorldContext* Context = GEngine->GetWorldContextFromGameViewport(GEngine->GameViewport);
    return Context ? Cast<UMIAGameInstance>(Context->OwningGameInstance) : nullptr;
}

UMIAFlagManagerSubsystem* UMIAGameInstance::GetFlagManager() const {
    return GetSubsystem<UMIAFlagManagerSubsystem>();
}

void UMIAGameInstance::GetFastTravelParam(float& OutMaxLife, float& OutOldLife, float& OutNowLife, float& OutOldSatiety, float& OutNowSatiety) {
    OutMaxLife = TravelMaxLife;
    OutOldLife = TravelLife;
    OutNowLife = FMath::Max(0.f, TravelLife - TravelLifeCost);
    OutOldSatiety = TravelSatiety;
    OutNowSatiety = FMath::Max(0.f, TravelSatiety - TravelSatietyCost);
}

int32 UMIAGameInstance::GetEventValue(const int32 FlagNo) {
    return EventValues.IsValidIndex(FlagNo) ? EventValues[FlagNo] : 0;
}


int32 UMIAGameInstance::GetCurrentSaveGameVersion() const {
    return CurrentSaveGame ? CurrentSaveGame->SavedDataVersion : 0;
}

float UMIAGameInstance::GetBgmVolume() {
    return 0.0f;
}

void UMIAGameInstance::GetAbyssTime(int32& Hour, int32& Minute) {
    Hour = FMath::Clamp(FMath::FloorToInt(AbyssTime / 300.f), 0, 23);
    Minute = FMath::Clamp(FMath::FloorToInt(FMath::Fmod(AbyssTime, 300.f) * 0.2f), 0, 59);
}

FString UMIAGameInstance::get_PlayTime() {
    const int32 Seconds = static_cast<int32>(PlayTime + 0.5);
    return FString::Printf(TEXT("%03d:%02d:%02d"), Seconds / 3600, (Seconds / 60) % 60, Seconds % 60);
}

FText UMIAGameInstance::FTextReplacePlayerName(const FText Text) const {
    const FString Name = GetUserNameOfDisplayLanguage().ToString();
    return FText::FromString(Text.ToString().Replace(TEXT("{NAME}"), *Name, ESearchCase::CaseSensitive));
}

FText UMIAGameInstance::FTextReplaceItemName(const FText Text, const int32 ItemId) const {
    const FString NameText = UMIADatabaseFunctionLibrary::GetItemName(ItemId).ToString();
    return FText::FromString(Text.ToString().Replace(TEXT("{ITEM}"), *NameText, ESearchCase::CaseSensitive));
}

FText UMIAGameInstance::FTextReplaceEnemyName(const FText Text, const int32 EnemyId) const {
    const FString NameText = UMIADatabaseFunctionLibrary::GetMonsterName(EnemyId).ToString();
    return FText::FromString(Text.ToString().Replace(TEXT("{ENEMY}"), *NameText, ESearchCase::CaseSensitive));
}

void UMIAGameInstance::ForcedQuestClear(const int32 ID) {
    const int32 Index = QuestManager.OrderQuests.IndexOfByPredicate(
        [ID](const FMIAOrderQuestInfo& Entry) { return Entry.ID == ID; });
    if (Index != INDEX_NONE) QuestManager.OrderQuests.RemoveAt(Index);
    if (auto* Flags = GetFlagManager()) Flags->ClearQuestFlagOn(ID);
}

bool UMIAGameInstance::ExpandHasItemKind(const EItemKind InKind, const int32 InWork, const bool bBackpack, const bool bItembox, const bool bImportant) const {
    auto HasKind = [InKind, InWork](const FMIABagBase& Bag, bool bCheckEquipped) {
        for (const auto& Item : Bag.Items) {
            if (bCheckEquipped && Item.Num <= (Item.EquipWork ? 1 : 0)) continue;
            const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(Item.ID);
            if (!Row.ID || (Row.Kind != InKind && Row.Kind2 != InKind)) continue;
            if (InWork == INDEX_NONE) return true;
            if (InKind == EItemKind::IK_Cuisine) {
                const int32 WorkType = FMath::TruncToInt(Row.GeneralValue);
                if (WorkType == 0 || (WorkType < 3 && WorkType == InWork)) return true;
            } else if (InKind == EItemKind::IK_Material && InWork == 0 && Row.ID >= 4701 && Row.ID <= 4705) {
                return true;
            }
        }
        return false;
    };
    return (bBackpack && HasKind(BackPackContents, true))
        || (bItembox && HasKind(Itembox, false))
        || (bImportant && HasKind(ImportantBag, false));
}

void UMIAGameInstance::EventFlagOn(const int32 FlagNo) {
    if (FlagNo >= 0 && EventFlags.IsValidIndex(FlagNo / 8)) {
        EventFlags[FlagNo / 8] |= static_cast<uint8>(1u << (FlagNo % 8));
    }
}

void UMIAGameInstance::EventFlagOff(const int32 FlagNo) {
    if (FlagNo >= 0 && EventFlags.IsValidIndex(FlagNo / 8)) {
        EventFlags[FlagNo / 8] &= static_cast<uint8>(~(1u << (FlagNo & 7)));
    }
}




void UMIAGameInstance::DeleteItem(const int32 ID, const int32 Num) {
    if (UMIADatabaseFunctionLibrary::IsImportantItem(ID)) {
        if (ID == 0) return;
        const int32 Index = ImportantBag.Items.IndexOfByPredicate([ID](const FMIAItem& Entry) { return Entry.ID == ID; });
        if (Index != INDEX_NONE) ImportantBag.Items.RemoveAt(Index);
    } else {
        if (Num <= 0 || !UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ID).ID) return;
        auto& Entries = Itembox.Items;
        TArray<int32> Matching;
        for (int32 I = 0; I < Entries.Num(); ++I) {
            if (Entries[I].ID == ID) Matching.Add(I);
        }
        Matching.Sort([&Entries](int32 A, int32 B) { return Entries[A].Num < Entries[B].Num; });
        const int32 FreshWork = UMIADatabaseFunctionLibrary::IsDurableValue(ID)
            ? UMIADatabaseFunctionLibrary::MakeMIAItem(ID, 1, INDEX_NONE).Work : INDEX_NONE;
        int32 Remaining = Num;
        bool bPrune = false;
        for (const int32 I : Matching) {
            const int32 Amount = FMath::Min(Remaining, Entries[I].Num);
            Entries[I].Num -= Amount;
            Remaining -= Amount;
            if (Entries[I].Num <= 0) bPrune = true;
            else if (FreshWork != INDEX_NONE) Entries[I].Work = FreshWork;
            if (Remaining == 0) break;
        }
        if (bPrune) Entries.RemoveAll([](const FMIAItem& Entry) { return Entry.Num <= 0; });
    }
}

void UMIAGameInstance::DeleteGame(const int32 SlotNo, const bool bIsHello) {
    if (SlotNo < 0 || SlotNo >= 8) return;
    const auto Slot = MIAPreview::Slot(SlotNo,bIsHello);
    if (UGameplayStatics::DoesSaveGameExist(Slot, 0) && UGameplayStatics::DeleteGameInSlot(Slot,0)) ListupSaveData();
}

void UMIAGameInstance::ClearTempBackLog() {
    TempBackLogs.Empty();
}

void UMIAGameInstance::CleanupSaveData() {
    CurrentSaveGame = nullptr;
}


bool UMIAGameInstance::ChangeDisplayLanguage_Implementation() {
    return false;
}

bool UMIAGameInstance::CanClearOrderQuest(const int32 ID) {
    for (const auto& Q : QuestManager.OrderQuests) {
        if (Q.ID != ID) continue;
        const auto Row = UMIADatabaseFunctionLibrary::GetMIAQuestInfo(ID);
        if (Q.bAchieve) return true;
        if (!Row.TargetItems.Num()) return false;
        for (const auto& Need : Row.TargetItems) if (BackPackContents.Units(Need.ID) + ImportantBag.Units(Need.ID) < Need.Num) return false;
        return true;
    }
    return false;
}


void UMIAGameInstance::ApplyLoadData() {
    const auto* Snapshot = CurrentSaveGame;
    if (!Snapshot) return;
    const bool bLevel = Snapshot->bLevelSnapshot;
    if (GetWorld() && (Snapshot->PreviewPlayerAttribute.IsSet() || Snapshot->PreviewPlayerPack.IsSet())) {
        if (auto* Local = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(this, 0))) {
            if (Snapshot->PreviewPlayerAttribute.IsSet() && Local->StatusManager) {
                auto* Stats = Local->StatusManager;
                Stats->Attribute = Snapshot->PreviewPlayerAttribute.GetValue();
                Stats->Life = Snapshot->PreviewLife;
                Stats->Satiety = Snapshot->PreviewSatiety;
                Stats->Stamina = Snapshot->PreviewStamina;
                Stats->RisingLoadGauge = Snapshot->PreviewLoadGauge;
                Stats->RisingLoadReleaseTimer = Snapshot->PreviewLoadTimer;
            }
            if (Snapshot->PreviewPlayerPack.IsSet() && Local->BackpackComponent) {
                Local->BackpackComponent->BackPack = Snapshot->PreviewPlayerPack.GetValue();
            }
            Local->OnApplyLoadData.Broadcast();
        }
    }
    if (!bLevel && SpawnManager && Snapshot->PreviewMapStayTime.IsSet()) {
        SpawnManager->MapStayTime = Snapshot->PreviewMapStayTime.GetValue();
    }
    if (SetupItemManager && GetWorld()) {
        auto* Pawn = UGameplayStatics::GetPlayerPawn(this, 0);
        if (Pawn && Pawn->GetClass()->ImplementsInterface(UMIAHoldingItemInterface::StaticClass())) {
            auto* Items = IMIAHoldingItemInterface::Execute_GetHoldingItemManagerComponent(Pawn);
            if (Items) {
                TArray<int32> Keys;
                SetupItemManager->ItemWithReuseTimeUsedTimes.GetKeys(Keys);
                for (int32 Key : Keys) {
                    auto* Item = Key == 4305 ? Items->CurrentHeadLightItem : Items->SpawnedItems.FindRef(Key);
                    if (IsValid(Item)) OnPreviewReuseItemLoad.Broadcast(Key, Item);
                }
            }
        }
    }
    CurrentSaveGame = nullptr;
}

void UMIAGameInstance::ApplyLevelSaveData() {
    if (CurrentSaveGame) RestorePreviewData(CurrentSaveGame);
}

void UMIAGameInstance::AddTempBackLog(const int32 ID, const int32 Work) {
    FMIALog Entry;
    Entry.ID = ID;
    Entry.Work = Work;
    TempBackLogs.Add(Entry);
}

void UMIAGameInstance::AddQuest(const int32 ID) {
    if (HasOrderQuest(ID)) return;
    const auto Quest = UMIADatabaseFunctionLibrary::GetMIAQuestInfo(ID);
    if (!Quest.ID) return;
    FMIAOrderQuestInfo Entry;
    Entry.ID = ID;
    Entry.Category = int32(Quest.Category);
    Entry.Works.SetNumZeroed(FMath::Max(1,Quest.TargetEnemies.Num()));
    QuestManager.OrderQuests.Add(Entry);
    UpdateQuestMark();
}

int32 UMIAGameInstance::AddMoney(const int32 Value) {
    // Win64 uses a 32-bit add followed by signed saturation.
    const int32 Sum = static_cast<int32>(static_cast<uint32>(Money) + static_cast<uint32>(Value));
    Money = FMath::Clamp(Sum, 0, 9999999);
    return Money;
}

void UMIAGameInstance::AddItem(const int32 ID, const int32 Num) {
    const bool bKeyItem = UMIADatabaseFunctionLibrary::IsImportantItem(ID);
    auto& Entries = bKeyItem ? ImportantBag.Items : Itembox.Items;
    const FMIAItem Incoming = UMIADatabaseFunctionLibrary::MakeMIAItem(ID, bKeyItem ? 1 : Num, INDEX_NONE);
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ID);
    if (!Row.ID || Incoming.Num <= 0) return;
    const int32 Limit = FMath::Max(1, Row.MaxHave);
    TArray<int32> Existing;
    int32 Remaining = Incoming.Num;
    if (Limit > 1) {
        for (int32 I = 0; I < Entries.Num(); ++I) {
            if (Entries[I].ID == ID && Entries[I].Num < Limit) Existing.Add(I);
        }
        Existing.Sort([&Entries](int32 A, int32 B) { return Entries[A].Num > Entries[B].Num; });
    }
    TArray<int32> Increases;
    for (const int32 I : Existing) {
        const int32 Amount = FMath::Min(Remaining, Limit - Entries[I].Num);
        Increases.Add(Amount);
        Remaining -= Amount;
        if (!Remaining) break;
    }
    const int32 NewStacks = Remaining ? 1 + (Remaining - 1) / Limit : 0;
    if (!bKeyItem && NewStacks > 0 && NewStacks > ItemBoxCapacity - Entries.Num()) return;
    for (int32 I = 0; I < Increases.Num(); ++I) Entries[Existing[I]].Num += Increases[I];
    while (Remaining > 0) {
        const int32 Amount = FMath::Min(Remaining, Limit);
        Entries.Add(UMIADatabaseFunctionLibrary::MakeMIAItem(ID, Amount, Incoming.Work));
        Remaining -= Amount;
    }
    if (auto* Flags = GetFlagManager()) Flags->ObtainItemFlagOn(ID);
}

void UMIAGameInstance::AddEventMarkingPoint(const EMappingEventType EventType, const int32 EventId, const int32 SubIndex, const int32 MapId, const FVector Location, const bool bShowLocation, const int32 QuestId) {
    UMIAMappingFunctionLibrary::AddEventMarkingPoint(EventType, EventId, SubIndex, MapId, Location, bShowLocation, QuestId);
    OnAddEventMarkingPoint(EventType, EventId, SubIndex, MapId, Location, bShowLocation, QuestId);
}

void UMIAGameInstance::AddBackLog(const int32 ID, const int32 Work) {
    if (BackLogs.Num() >= 200) BackLogs.RemoveAt(0);
    FMIALog Entry;
    Entry.ID = ID;
    Entry.Work = Work;
    if (ID > 0) {
        const auto Message = UMIADatabaseFunctionLibrary::GetEventMessage(ID);
        if (Message.Voice == 0 || Message.CharaID == -2) Entry.ID = -ID;
    }
    BackLogs.Add(Entry);
}

void UMIAGameInstance::AddAbyssTime(const int32 Hour, const int32 Minute) {
    int32 Hours = FMath::Clamp(FMath::FloorToInt(AbyssTime * (1.f / 300.f)), 0, 23);
    int32 Minutes = FMath::Clamp(FMath::FloorToInt(FMath::Fmod(AbyssTime, 300.f) * .2f), 0, 59);
    Minutes += Minute;
    if (Minutes < 0) { Minutes += 60; --Hours; }
    else if (Minutes >= 60) { Minutes -= 60; ++Hours; }
    Hours += Hour;
    if (Hours < 0) Hours += 24;
    else if (Hours >= 24) Hours -= 24;
    SetAbyssTime(Hours, Minutes);
}

void UMIAGameInstance::RestorePreviewData(UMIASaveGame* Snapshot) {
    if (!Snapshot) return;
    CurrentSaveGame = Snapshot;
    const auto& Header = Snapshot->SaveHeader;
    bIsHelloMode = Header.bIsHelloMode;
    PlayTime = Header.PlayTime;
    MergedTutorialFlags = Header.TutorialFlags;
    PlayerAttribute = Snapshot->PlayerAttribute;
    BackPackContents = Snapshot->BackPackContents;
    Money = Snapshot->Money;
    Itembox = Snapshot->Itembox;
    ImportantBag = Snapshot->ImportantBag;
    HiredSupporter = Snapshot->HiredSupporter;
    PlayCount = Snapshot->PlayCount;
    EventProgress = Snapshot->EventProgress;
    QuestManager = Snapshot->QuestManager;
    EnemyLotteryList = Snapshot->EnemyLotteryList;
    PlayEventNo = Snapshot->PlayEventNo;
    PlayMapNo = Snapshot->PlayMapNo;
    PrevMapNo = Snapshot->PrevMapNo;
    PrevMapPoint = Snapshot->PrevMapPoint;
    EventFlags = Snapshot->EventFlags;
    EventValues = Snapshot->EventValues;
    BackLogs = Snapshot->BackLogs;
}
