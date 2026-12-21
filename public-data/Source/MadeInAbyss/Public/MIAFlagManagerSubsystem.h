#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Subsystems/GameInstanceSubsystem.h"
#include "ECollectInfoKind.h"
#include "EMappingEventType.h"
#include "EMappingPointType.h"
#include "EOrthSelectPlace.h"
#include "EPBCategory.h"
#include "EShopKind.h"
#include "EWhistleRank.h"
#include "MIAEventMarkingPointInfo.h"
#include "MIAItem.h"
#include "MIAMappingInfo.h"
#include "MIAMappingLinkInfo.h"
#include "MIAMappingStampInfo.h"
#include "MIAMarkingPointInfo.h"
#include "MIAMonsterCollectInfo.h"
#include "MIAFlagManagerSubsystem.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAFlagManagerSubsystem : public UGameInstanceSubsystem {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> ItemObtainFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> ItemNewFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> StageEnterFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> StageCrossFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMonsterCollectInfo> MonsterCollectInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 OrthPlaceReleaseFlag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> SyntheticItemFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> SyntheticItemNewFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> QuestClearFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> QuestNewFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> RecipeReleaseFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> RecipeNewFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMappingInfo> MappingInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAMappingLinkInfo> MappingLinkInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAEventMarkingPointInfo> EventMarkingInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAMappingStampInfo MappingStampInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> FishReleaseFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> CharaReleaseInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 RisingLoadActivateFlag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> ShopDisplayWhistles;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 CaveUnionWhistle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> PBFishNewFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> PBMonsterNewFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> PBCharaNewFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> PBItemNewFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MiningRelicCounter;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<EMappingEventType> OrthPlaceEventTypes;
    
    UMIAFlagManagerSubsystem();

    UFUNCTION(BlueprintCallable)
    void UpdateNewDisplay(const EShopKind eKind);
    
    UFUNCTION(BlueprintCallable)
    void UpdateCaveUnionRank();
    
    UFUNCTION(BlueprintCallable)
    void UnmarkPoint(const int32 MapId, const EMappingPointType PointType, const int32 PointIndex);
    
    UFUNCTION(BlueprintCallable)
    void TriggerRisingLoad(const int32 Floor);
    
    UFUNCTION(BlueprintCallable)
    void SyntheticFlagOn(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void StageFlagOn(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void SetShopDisplayWhistle(const EShopKind eKind, const EWhistleRank Whistle, const bool bForce);
    
    UFUNCTION(BlueprintCallable)
    void SetReleaseMonsterWeakness(const int32 ID, const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    void SetOrthPlaceRelease(const EOrthSelectPlace Place, const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    void SetOrthPlaceEventMark(const EOrthSelectPlace Place, const EMappingEventType Type);
    
    UFUNCTION(BlueprintCallable)
    void SetMappingLink(const int32 MapId0, const int32 MapId1, const int32 MapPoint);
    
    UFUNCTION(BlueprintCallable)
    void SetEncounteMonster(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void SetCaveUnionWhistle(const EWhistleRank Whistle, const bool bForce);
    
    UFUNCTION(BlueprintCallable)
    void ReturnOrth();
    
    UFUNCTION(BlueprintCallable)
    void ReleaseRecipe(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void ReleaseProtistAllInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void ReleaseFish(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void ReleasedAllPictureBook();
    
    UFUNCTION(BlueprintCallable)
    void ReleaseCollectMonsterInfo(const int32 ID, const ECollectInfoKind Kind, const int32 Work, const bool bSkillPoint);
    
    UFUNCTION(BlueprintCallable)
    void ReleaseCharacter(const int32 ID, const int32 Features);
    
    UFUNCTION(BlueprintCallable)
    void ObtainItemFlagOn(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void NewSynthesizedItemFlagOff(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void NewRecipeFlagOff(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void NewQuestFlagOff(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void NewPictureBookFlagOff(const EPBCategory Category, const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void NewItemFlagOff(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void MarkPoint(const int32 MapId, const EMappingPointType PointType, const int32 PointIndex, const FVector& Location, const bool bUndiscovered, const int32 GoToMapId, const int32 GoToMapPoint, int32& RemoveIndex, FMIAMarkingPointInfo& PointInfo, bool& bNew);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsTriggeredRisingLoad(const int32 Floor) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsSynthesizedItem(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedRecipe(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedProtistInfo(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedPictureBook(const EPBCategory Category, const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedOrthPlace(const EOrthSelectPlace Place) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedMonsterWeakness(const int32 ID, const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedFish(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedCollectMonsterKind(const int32 ID, const ECollectInfoKind Kind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedCollectMonsterInfo(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedCharacter(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedAllFeatures(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsObtainedItem(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewedSynthesizedItem(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewedRecipe(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewedQuest(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewedPictureBook(const EPBCategory Category, const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewedPBCategory(const EPBCategory Category) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewedPBAll() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewedItem(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsNewDisplayPlace(const EOrthSelectPlace Place) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsMarkedPoint(const int32 MapId, const EMappingPointType PointType, const int32 PointIndex, int32& MarkingIndex, FVector& Location) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsMappingLink(const int32 MapId0, const int32 MapId1, const int32 MapPoint) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsEnteredStage(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsEnteredFloor(const int32 Floor) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsEncountedMonster(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsCrossedStage(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsCompletedAllMonster() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsClearedQuest(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable)
    void InitOrthPlaceEventMark();
    
    UFUNCTION(BlueprintCallable)
    void InitFlagManager();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EWhistleRank GetShopDisplayWhistle(const EShopKind eKind) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetReleasedCharacterInfo(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EMappingEventType GetOrthPlaceEventMark(const EOrthSelectPlace Place) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAMonsterCollectInfo GetMonsterCollectInfo(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetMapMenuFastTravelDestination(TArray<int32>& FloorList, TArray<int32>& MapIdList) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TArray<int32> GetAbyssGateDestination() const;
    
    UFUNCTION(BlueprintCallable)
    void ExplorerLatterRandomRelease(int32& ID, bool& bUnopened);
    
    UFUNCTION(BlueprintCallable)
    bool CollectMonsterInfo(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void ClearQuestFlagOn(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void CaughtFish(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void AddMiningRelicCount(const TArray<FMIAItem>& Items);

private:
    uint32 EnteredFloors = 0;
    bool HasCompleteRecord(int32 ID) const;
};

