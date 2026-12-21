#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "ECharaStatusKind.h"
#include "MIACookingRecipeInfo.h"
#include "MIACookingControl.generated.h"

class UMIACharacterStatus;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIACookingControl : public UObject {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> RecipeReleaseFlags;
    
public:
    UMIACookingControl();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedRecipe(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable)
    void Initialize(UMIACharacterStatus* InStatus, const bool bInIsAbys);
    
    UFUNCTION(BlueprintCallable)
    void GetRecoverySubgaugeInfo(const FMIACookingRecipeInfo Info, const ECharaStatusKind Kind, float& Value, float& Rate, float& Predict);
    
    UFUNCTION(BlueprintCallable)
    void GetRecoveryLifeInfo(const FMIACookingRecipeInfo Info, float& Value, float& MaxValue, float& Rate, float& Predict);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TArray<int32> GetRecipetList() const;

private:
    TWeakObjectPtr<UMIACharacterStatus> CookStatus;
    bool bInAbyss = false;
};

