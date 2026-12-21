#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "ECostumePart.h"
#include "MIAEquipCostume.h"
#include "CostumeCursor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UCostumeCursor : public UObject {
    GENERATED_BODY()
public:
    UCostumeCursor();

    UFUNCTION(BlueprintCallable)
    void Update(const FMIAEquipCostume InCostume);
    
    UFUNCTION(BlueprintCallable)
    bool PrevSlot(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool PrevPart(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextSlot(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextPart(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    void Initialize(const FMIAEquipCostume InCostume, const bool bSelRuck);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetFocus(ECostumePart& OutPart, int32& OutIndex);

private:
    FMIAEquipCostume Equipment;
    int32 FocusPart = 0;
    int32 FocusSlot = 0;
    bool bAllowRucksack = true;
    bool bOnAccessory = true;
    int32 SlotCount(int32 Part) const;
    bool MovePart(int32 Step, bool bLoop);
};

