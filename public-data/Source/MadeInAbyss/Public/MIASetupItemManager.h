#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "MIAGimmickItemSpawnInfo.h"
#include "MIASetupItemInfo.h"
#include "MIAUsedImpressionBoxInfo.h"
#include "MIASetupItemManager.generated.h"

class AActor;
class AMIAGimmickBase;
class UDataTable;
class UMIASetupItemManager;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASetupItemManager : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASetupItemInfo> RopeInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIASetupItemInfo> HakenInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<AMIAGimmickBase*, FMIASetupItemInfo> GimmickItemInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UDataTable* GimmickItemInfoDB;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, float> ItemWithReuseTimeUsedTimes;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAUsedImpressionBoxInfo> UsedImpressionBoxInfos;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAGimmickItemSpawnInfo> TempGimmickItemSpawnInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAGimmickItemSpawnInfo> UnusedGimmickItemSpawnInfos;
    
public:
    UMIASetupItemManager();

    UFUNCTION(BlueprintCallable)
    void RemoveGimmickItem(AMIAGimmickBase* Gimmick);
    
    UFUNCTION(BlueprintCallable)
    void RegisterUsedImpressionBox(AActor* Actor);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsUsedImpressionBox(AActor* Actor) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UMIASetupItemManager* GetSetupItemManager();
    
    UFUNCTION(BlueprintCallable)
    void AddGimmickItem(AMIAGimmickBase* Gimmick);

private:
    TSet<FName> UsedBoxPaths;
};

