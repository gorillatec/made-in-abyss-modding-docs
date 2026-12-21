#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "ECostumePart.h"
#include "MIAEquipCostume.h"
#include "AccessoryCursor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UAccessoryCursor : public UObject {
    GENERATED_BODY()
public:
    UAccessoryCursor();

    UFUNCTION(BlueprintCallable)
    bool PrevSlot(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool PrevPart(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextSlot(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    bool NextPart(const bool IsLoop);
    
    UFUNCTION(BlueprintCallable)
    void Initialize(const FMIAEquipCostume InCostume);
    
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

