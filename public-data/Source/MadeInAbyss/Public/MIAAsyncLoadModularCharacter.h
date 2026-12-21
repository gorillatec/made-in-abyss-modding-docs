#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintAsyncActionBase.h"
#include "ECostumePart.h"
#include "EWhistleRank.h"
#include "MIAAsyncLoadModularCharacterDelegateDelegate.h"
#include "MIACharacterAppearance.h"
#include "MIAEquipCostume.h"
#include "MIAAsyncLoadModularCharacter.generated.h"

class UMIAAsyncLoadModularCharacter;
class UMIAModularCharacterComponent;
class UObject;

UCLASS(Blueprintable)
class UMIAAsyncLoadModularCharacter : public UBlueprintAsyncActionBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAAsyncLoadModularCharacterDelegate Completed;
    
    UMIAAsyncLoadModularCharacter();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static UMIAAsyncLoadModularCharacter* AsyncChangeWhistle(UObject* WorldContextObject, UMIAModularCharacterComponent* modCharaComp, EWhistleRank whistleRank, bool bSecondWhistle);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static UMIAAsyncLoadModularCharacter* AsyncChangePartsMesh(UObject* WorldContextObject, UMIAModularCharacterComponent* modCharaComp, const FMIACharacterAppearance Appearance, FMIAEquipCostume Costume, TArray<int32> miscAdditionalParts, bool inbNamed, bool inbRoomwear, EWhistleRank whistleRank, bool bSecondWhistle);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static UMIAAsyncLoadModularCharacter* AsyncChangeCostumeById(UObject* WorldContextObject, UMIAModularCharacterComponent* modCharaComp, const ECostumePart costumePart, int32 PartsId);

public:
    virtual void Activate() override;

private:
    TFunction<void()> ApplyParts;
};

