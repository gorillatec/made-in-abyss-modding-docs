#pragma once
#include "CoreMinimal.h"
#include "GameFramework/SaveGame.h"
#include "SaveHeader.h"
#include "MIACharacterAttribute.h"
#include "MIABackPack.h"
#include "MIAItemBox.h"
#include "MIAImportantBag.h"
#include "MIAQuestManager.h"
#include "MIALog.h"
#include "MIASaveGame.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASaveGame : public USaveGame {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SavedDataVersion;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSaveHeader SaveHeader;
    
    UMIASaveGame();

public:
    UPROPERTY()
    FMIACharacterAttribute PlayerAttribute;
    UPROPERTY()
    FMIABackPack BackPackContents;
    UPROPERTY()
    int32 Money;
    UPROPERTY()
    FMIAItemBox Itembox;
    UPROPERTY()
    FMIAImportantBag ImportantBag;
    UPROPERTY()
    TArray<int32> HiredSupporter;
    UPROPERTY()
    int32 PlayCount;
    UPROPERTY()
    int32 EventProgress;
    UPROPERTY()
    FMIAQuestManager QuestManager;
    UPROPERTY()
    TArray<uint32> EnemyLotteryList;
    UPROPERTY()
    int32 PlayEventNo;
    UPROPERTY()
    int32 PlayMapNo;
    UPROPERTY()
    int32 PrevMapNo;
    UPROPERTY()
    int32 PrevMapPoint;
    UPROPERTY()
    TArray<uint8> EventFlags;
    UPROPERTY()
    TArray<int32> EventValues;
    UPROPERTY()
    TArray<FMIALog> BackLogs;

public:
    // Typed copies for an in-memory editor round trip. The retail save uses private archives.
    bool bLevelSnapshot = false;
    TOptional<FMIACharacterAttribute> PreviewPlayerAttribute;
    TOptional<FMIABackPack> PreviewPlayerPack;
    float PreviewLife = 0.f;
    float PreviewSatiety = 0.f;
    float PreviewStamina = 0.f;
    float PreviewLoadGauge = 0.f;
    float PreviewLoadTimer = 0.f;
    TOptional<float> PreviewMapStayTime;
};

