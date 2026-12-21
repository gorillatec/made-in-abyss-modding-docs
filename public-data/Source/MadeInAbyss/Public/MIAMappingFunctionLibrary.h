#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Kismet/BlueprintFunctionLibrary.h"
#include "EMappingEventType.h"
#include "EMappingPointType.h"
#include "EMappingStampType.h"
#include "MIAMarkingPointInfo.h"
#include "MIAMappingFunctionLibrary.generated.h"

class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAMappingFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIAMappingFunctionLibrary();

    UFUNCTION(BlueprintCallable)
    static void RemoveStamp(const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    static void RemoveEventMarkingPoint(const int32 EventId, const int32 SubIndex);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void MarkAllGimmicksForDebug(const UObject* WorldContextObject);
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static void IsVisibleMarkingPoint(const UObject* WorldContextObject, const FMIAMarkingPointInfo& MarkingPoint, bool& bVisible);
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static void IsMarkedPoint2(const UObject* WorldContextObject, const FMIAMarkingPointInfo& MarkingPoint, bool& bVisible, int32& IconId, FVector& Location);
    
    UFUNCTION(BlueprintCallable)
    static bool IsEventMarkingPoint(const int32 EventId, const int32 SubIndex);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void GetStampNum(bool& bAddable, int32& Num, int32& Max);
    
    UFUNCTION(BlueprintCallable)
    static void GetMarkingPointType(const FMIAMarkingPointInfo& MarkingPoint, EMappingPointType& PointType);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void GetMarkingPointsForMiniMap(const UObject* WorldContextObject, const int32 MapId, const bool bEdge, TArray<FMIAMarkingPointInfo>& MarkingPoints);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void GetMarkingPointsForDetailMap(const UObject* WorldContextObject, const int32 MapId, TArray<FMIAMarkingPointInfo>& MarkingPoints);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void GetMarkingPoints(const UObject* WorldContextObject, const int32 MapId, const bool bUndiscoveredMapChange, TArray<FMIAMarkingPointInfo>& MarkingPoints);
    
    UFUNCTION(BlueprintCallable)
    static void AddStamp(int32& Index, const int32 MapId, const FVector& Location, const EMappingStampType StampType);
    
    UFUNCTION(BlueprintCallable)
    static void AddEventMarkingPoint(const EMappingEventType EventType, const int32 EventId, const int32 SubIndex, const int32 MapId, const FVector Location, const bool bShowLocation, const int32 QuestId);

private:
    static class UMIAFlagManagerSubsystem* MapFlags();
};

