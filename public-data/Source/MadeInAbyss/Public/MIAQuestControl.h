#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "ECUHDecideKind.h"
#include "ECUHInfoIcon.h"
#include "EQuestKindIcon.h"
#include "EQuestTabKind.h"
#include "EWhistleRank.h"
#include "MIADrawTargetInfo.h"
#include "SimpleTabInfo.h"
#include "MIAQuestControl.generated.h"

class UMIACharacterStatus;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAQuestControl : public UObject {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> QuestReleaseFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> QuestDisplayFlags;
    
public:
    UMIAQuestControl();

    UFUNCTION(BlueprintCallable)
    void UpdateQuestTabInfo(UPARAM(Ref) FSimpleTabInfo& Tab, const bool bUpdate, const EQuestTabKind Kind);
    
    UFUNCTION(BlueprintCallable)
    bool OrderQuest(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void ListDecideFunc(const int32 ID, ECUHDecideKind& DecideKind);
    
    UFUNCTION(BlueprintCallable)
    void LiquidateQuest(const int32 ID, const bool bSubtraction);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedQuest(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsQuestTearmsTarget(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewDisplay(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable)
    void Initialize(UMIACharacterStatus* InStatus, UObject* InBackPack, const bool bInIsAbyss, const bool bInIsUnion);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TArray<FMIADrawTargetInfo> GetQuestTarget(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable)
    void GetQuestListState(const int32 ID, bool& bNewed, ECUHInfoIcon& Icon);
    
    UFUNCTION(BlueprintCallable)
    void GetQuestListInfo(const int32 ID, EQuestKindIcon& IcKind, bool& bCleared);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetExplorerInfo(int32& Lv, int32& Exp, EWhistleRank& Whistle);
    
    UFUNCTION(BlueprintCallable)
    void CreateQuestTabInfo(const EQuestTabKind Kind, UObject* Owner, const int32 InPageSize, const int32 AttentionId, FSimpleTabInfo& TabInfo, bool& bChangeIndex);
    
    UFUNCTION(BlueprintCallable)
    FSimpleTabInfo CreateAcceptQuestList(UObject* Owner, const int32 InPageSize, const int32 InListIndex);
    
    UFUNCTION(BlueprintCallable)
    bool CancelQuest(const int32 ID);

private:
    TWeakObjectPtr<UMIACharacterStatus> QuestStatus;
    TWeakObjectPtr<UObject> QuestPack;
    bool bQuestAbyss = false;
    bool bUnionMode = false;
};

