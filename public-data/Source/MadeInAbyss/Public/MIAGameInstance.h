#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
// Vector2D is supplied by CoreMinimal.h
#include "Engine/GameInstance.h"
#include "EItemKind.h"
#include "EMappingEventType.h"
#include "EWeaponKind.h"
#include "MIABackPack.h"
#include "MIACharacterAttribute.h"
#include "MIAHelloParamater.h"
#include "MIAImportantBag.h"
#include "MIAInputMapping.h"
#include "MIAItemBox.h"
#include "MIAListupCompletedDelegateDelegate.h"
#include "MIALoadCompletedDelegateDelegate.h"
#include "MIALog.h"
#include "MIAMapScreenState.h"
#include "MIAOption.h"
#include "MIAQuestManager.h"
#include "MIASaveCompletedDelegateDelegate.h"
#include "MIASystemLoadCompletedDelegateDelegate.h"
#include "MIASystemSaveCompletedDelegateDelegate.h"
#include "MIAWeatherParams.h"
#include "SaveHeader.h"
#include "Templates/SubclassOf.h"
#include "MIAGameInstance.generated.h"

class AActor;
class ALevelScriptActor;
class AMIAPhantomManager;
class UForceFeedbackEffect;
class ULoadScreenWidget;
class UMIAFlagManagerSubsystem;
class UMIAGameInstance;
class UMIAGimmickState;
class UMIASaveGame;
class UMIASetupItemManager;
class UMIASpawnManager;
class UMIASystemSaveGame;
class UMIAWeatherState;
class UUserWidget;

UCLASS(Blueprintable, NonTransient, Config=Engine)
class MADEINABYSS_API UMIAGameInstance : public UGameInstance {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString ShippingCountry;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAOption Option;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAInputMapping InputMapping;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsSysLoad;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsSaveData;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PlayBgmNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float PlayBgmVolume;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PlayBgmHandle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 TitleIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterAttribute PlayerAttribute;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIABackPack BackPackContents;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Money;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAItemBox Itembox;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAImportantBag ImportantBag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsHelloMode;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bRegMode;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bForceExplorerCloth;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> HiredSupporter;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    double PlayTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PlayCount;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 EventProgress;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAQuestManager QuestManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bClearedHello;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bReleasedDeep;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint32> EnemyLotteryList;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MenuIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PlayEventNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PlayMapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PrevMapNo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PrevMapPoint;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> EventFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> EventValues;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UForceFeedbackEffect*> FFBEs;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIALog> BackLogs;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIALog> TempBackLogs;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<ULoadScreenWidget> LoadWidget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    ULoadScreenWidget* LoadWidgetObject;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UUserWidget> AutoSaveWidget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UUserWidget* AutoSaveWidgetObject;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAbyssTimeTick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAMapScreenState MapScreenState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAWeatherState* WeatherState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEventWeatherEnabled;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAWeatherParams EventWeatherParams;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 EventWeatherVolumeIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bResetWeather;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bPauseWeather;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAGimmickState* GimmickState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASpawnManager* SpawnManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAPhantomManager* PhantomManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASetupItemManager* SetupItemManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> TutorialQueueForPlayback;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASystemSaveGame* SystemSaveGame;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASaveGame* CurrentSaveGame;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASaveGame* DeleteSaveGame;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FSaveHeader> SlotInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> MergedTutorialFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSaveLoadCompleted;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIASaveGame* RetireSaveGame;
    
protected:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASystemLoadCompletedDelegate OnSystemLoadCompleted;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASystemSaveCompletedDelegate OnSystemSaveCompleted;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIALoadCompletedDelegate OnLoadCompleted;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASaveCompletedDelegate OnSaveCompleted;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAListupCompletedDelegate OnListupCompleted;
    
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LSD_PlayVoiceID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName LS_WorkTag;
    
    UMIAGameInstance();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void WriteAchievement(const FName Name, const float Progress);
    
    UFUNCTION(BlueprintCallable)
    void UpdateQuestMark();
    
    UFUNCTION(BlueprintCallable)
    void ShowAutoSaveIcon(const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    void SetTutorialFlag(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    int32 SetSupporter(const int32 SupporterID);
    
    UFUNCTION(BlueprintCallable)
    void SetSpecificIndexSupporter(const int32 Index, const int32 SupporterID);
    
    UFUNCTION(BlueprintCallable)
    void SetQuestSurveyCountup();
    
    UFUNCTION(BlueprintCallable)
    void SetQuestSubjugation(const int32 EnemyId, const EWeaponKind WeaponKind);
    
    UFUNCTION(BlueprintCallable)
    bool SetOrderQuestWork(const int32 ID, const int32 Index, const int32 Value);
    
    UFUNCTION(BlueprintCallable)
    bool SetOrderQuestAchieve(const int32 ID, const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetMiniMapUnknown(const bool bUnknown);
    
    UFUNCTION(BlueprintCallable)
    void SetMapInfo(const int32 InPlayNo, const int32 InPrevNo, const int32 InPrevPoint);
    
    UFUNCTION(BlueprintCallable)
    void SetFastTravelParam(const float InLife, const float InMaxLife, const float InDecLife, const float InSatiety, const float InDecSatiety);
    
    UFUNCTION(BlueprintCallable)
    void SetEventValue(const int32 FlagNo, const int32 Value);
    
    UFUNCTION(BlueprintCallable)
    void SetAbyssTime(const int32 Hour, const int32 Minute);
    
    UFUNCTION(BlueprintCallable)
    void SaveSystemData();
    
    UFUNCTION(BlueprintCallable)
    void SaveGame(const int32 SlotNo, const bool bIsHello);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ReturnSysMenuOrth();
    
    UFUNCTION(BlueprintCallable)
    bool RemoveSupporter(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    void RemoveEventMarkingPoint(const int32 EventId, const int32 SubIndex);
    
    UFUNCTION(BlueprintCallable)
    void RemoveAllEventMarkingPoint();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ReinitializeWeatherOnSubLoaded();
    
    UFUNCTION(BlueprintCallable)
    bool PlayTutorial(int32 tutorialId, bool bUseQueue);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OrbitingTakeOver(const bool bTakeOver);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnRemoveEventMarkingPoint(const int32 EventId, const int32 SubIndex);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnAddEventMarkingPoint(const EMappingEventType EventType, const int32 EventId, const int32 SubIndex, const int32 MapId, const FVector Location, const bool bShowLocation, const int32 QuestId);
    
    UFUNCTION(BlueprintCallable)
    void MakeSaveData(const bool LevelSave);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TArray<FMIALog> MakeBackLogList() const;
    
    UFUNCTION(BlueprintCallable)
    void LoadSystemData();
    
    UFUNCTION(BlueprintCallable)
    void LoadGame(const int32 SlotNo, const bool bIsHello);
    
    UFUNCTION(BlueprintCallable)
    void ListupSaveData();
    
    UFUNCTION(BlueprintCallable)
    bool IsTutorialViewed(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRetireHide() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsPlayEvent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsOrthMap() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNameDifferentLanguage() const;
    
    UFUNCTION(BlueprintCallable)
    bool IsLevelSaveData();
    
    UFUNCTION(BlueprintCallable)
    bool IsGameLoaded();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsFastTravelParam() const;
    
    UFUNCTION(BlueprintCallable)
    bool IsEventMarkingPoint(const int32 EventId, const int32 SubIndex);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsEventFlag(const int32 FlagNo);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsActiveEventSkip(const bool bIsSequence) const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void InitializeWeatherOnLoaded(const bool bInitState);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool InitializeNewGame(bool bKeepPlayTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void InitializeMappingOnLoaded();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool InitializeMapGimmicks(const int32 MapId);
    
    UFUNCTION(BlueprintCallable)
    void InitializeHelloParamater(const FMIAHelloParamater& Paramater);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void InitializeGimmicksOnLoaded(const bool bLoaded);
    
    UFUNCTION(BlueprintCallable)
    void InitFastTravelParam();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HasOrderQuest(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HasItemKind(const EItemKind InKind, const bool bBackpack, const bool bItembox, const bool bImportant) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HasItem(const int32 ID, const bool bBackpack, const bool bItembox, const bool bImportant) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HasClientQuest(const int32 CharaID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GoToOrth();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GoToAbyss();
    
    UFUNCTION(BlueprintCallable)
    float GetVoiceVolume();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FText GetUserNameOfDisplayLanguage() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetSupporterNum() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetSupporterIndex(const int32 SupporterID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetStageFloorNo() const;
    
    UFUNCTION(BlueprintCallable)
    float GetSeVolume();
    
    UFUNCTION(BlueprintCallable)
    void GetScreenResolutions(TArray<FString>& List, TArray<FVector2D>& Values);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetOrderQuestWork(const int32 ID, const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetOptionHelpGuide() const;
    
    UFUNCTION(BlueprintCallable)
    int32 GetLastSaveSlot(const bool bIsSkipAuto, bool& bIsHello);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UMIAGameInstance* GetGameInstance();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UMIAFlagManagerSubsystem* GetFlagManager() const;
    
    UFUNCTION(BlueprintCallable)
    void GetFastTravelParam(float& OutMaxLife, float& OutOldLife, float& OutNowLife, float& OutOldSatiety, float& OutNowSatiety);
    
    UFUNCTION(BlueprintCallable)
    int32 GetEventValue(const int32 FlagNo);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
    FText GetDefaultName() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCurrentSaveGameVersion() const;
    
    UFUNCTION(BlueprintCallable)
    float GetBgmVolume();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetAbyssTime(int32& Hour, int32& Minute);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FString get_PlayTime();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FText FTextReplacePlayerName(const FText Text) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FText FTextReplaceItemName(const FText Text, const int32 ItemId) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FText FTextReplaceEnemyName(const FText Text, const int32 EnemyId) const;
    
    UFUNCTION(BlueprintCallable)
    void ForcedQuestClear(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool ExpandHasItemKind(const EItemKind InKind, const int32 InWork, const bool bBackpack, const bool bItembox, const bool bImportant) const;
    
    UFUNCTION(BlueprintCallable)
    void EventFlagOn(const int32 FlagNo);
    
    UFUNCTION(BlueprintCallable)
    void EventFlagOff(const int32 FlagNo);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void EnableEventWeather(const FMIAWeatherParams& WeatherParams, AActor* ViewTarget);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void DownloadMarkingInfos();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void DisableEventWeather(AActor* ViewTarget);
    
    UFUNCTION(BlueprintCallable)
    void DeleteItem(const int32 ID, const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    void DeleteGame(const int32 SlotNo, const bool bIsHello);
    
    UFUNCTION(BlueprintCallable)
    void ClearTempBackLog();
    
    UFUNCTION(BlueprintCallable)
    void CleanupSaveData();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ChangeLevel(const int32 MapNo);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool ChangeDisplayLanguage();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanClearOrderQuest(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ASPlaySequence(ALevelScriptActor* Level, const FName SeqName, const FName RemoteEvent);
    
    UFUNCTION(BlueprintCallable)
    void ApplyLoadData();
    
    UFUNCTION(BlueprintCallable)
    void ApplyLevelSaveData();
    
    UFUNCTION(BlueprintCallable)
    void AddTempBackLog(const int32 ID, const int32 Work);
    
    UFUNCTION(BlueprintCallable)
    void AddQuest(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    int32 AddMoney(const int32 Value);
    
    UFUNCTION(BlueprintCallable)
    void AddItem(const int32 ID, const int32 Num);
    
    UFUNCTION(BlueprintCallable)
    void AddEventMarkingPoint(const EMappingEventType EventType, const int32 EventId, const int32 SubIndex, const int32 MapId, const FVector Location, const bool bShowLocation, const int32 QuestId);
    
    UFUNCTION(BlueprintCallable)
    void AddBackLog(const int32 ID, const int32 Work);
    
    UFUNCTION(BlueprintCallable)
    void AddAbyssTime(const int32 Hour, const int32 Minute);

private:
    float TravelLife = 0.f;
    float TravelMaxLife = 0.f;
    float TravelLifeCost = 0.f;
    float TravelSatiety = 0.f;
    float TravelSatietyCost = 0.f;
    float AbyssTime = 0.f;
    float AbyssTimeDelta = 0.f;

private:
    void RestorePreviewData(UMIASaveGame* Snapshot);

public:
    DECLARE_MULTICAST_DELEGATE(FQuestMarksUpdated);
    FQuestMarksUpdated OnQuestMarksUpdated;

private:
    bool bAutoSaveIconAttached = false;

public:
    // Native item-box capacity defaults to 24. Preview callers can supply upgraded capacity.
    void SetPreviewItemBoxCapacity(int32 Slots) { ItemBoxCapacity = FMath::Max(0, Slots); }

private:
    int32 ItemBoxCapacity = 24;

public:
    // Extension point for held-item subclass callbacks unavailable in the preview.
    DECLARE_MULTICAST_DELEGATE_TwoParams(FPreviewReuseItemLoad, int32, AActor*);
    FPreviewReuseItemLoad OnPreviewReuseItemLoad;
};

