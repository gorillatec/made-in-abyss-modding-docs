#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "MIABackPack.h"
#include "MIABagInterface.h"
#include "MIABackPackComponent.generated.h"

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIABackPackComponent : public UActorComponent, public IMIABagInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIABackPack BackPack;
    
    UMIABackPackComponent(const FObjectInitializer& ObjectInitializer);


    // Fix for true pure virtual functions not being implemented

public:
    virtual int32 GetHaveItemNum_Implementation(int32 ID) const override { return BackPack.Units(ID); }
    virtual TArray<FMIAItem> GetItems_Implementation() const override { return BackPack.Items; }
    virtual FMIAItem GetItemByIndex_Implementation(int32 Index) const override {
        return BackPack.Items.IsValidIndex(Index) ? BackPack.Items[Index] : FMIAItem();
    }

public:
    virtual int32 GetHaveItemNumExcEqWork_Implementation(int32 ItemId) const override;
    virtual int32 GetDurableItemIndex_Implementation(int32 ItemId) const override;
    virtual void UpdateBackpackWeight_Implementation() override;
    virtual float GetWeight_Implementation() const override { return CachedWeight; }
    virtual void SetWeightIncreaseRate_Implementation(float Value) override { BackPack.WeightIncreaseRate = Value; }

private:
    float CachedWeight = 0.f;
};

