#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
// Vector2D is supplied by CoreMinimal.h
#include "InputCoreTypes.h"
#include "EOptionCategory.h"
#include "EOptionItem.h"
#include "EOptionPlateKind.h"
#include "MIAInputMapping.h"
#include "MIAOption.h"
#include "MIAOptionControl.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAOptionControl : public UObject {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCallTitle;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FString> ResolutionTexts;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FVector2D> ResolutionValues;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> DisplayLanguages;
    
public:
    UMIAOptionControl();

    UFUNCTION(BlueprintCallable)
    void UpdateOptionValue(const EOptionItem Item, const int32 Value);
    
    UFUNCTION(BlueprintCallable)
    void UpdateDisplayLanguage(const int32 Value);
    
    UFUNCTION(BlueprintCallable)
    void SetOptionValue(UPARAM(Ref) FMIAOption& Option, const EOptionItem Item, const int32 Value);
    
    UFUNCTION(BlueprintCallable)
    void ReturnOptionsToDefalut(UPARAM(Ref) FMIAOption& Option, const int32 Index);
    
    UFUNCTION(BlueprintCallable)
    void Initialize(const bool bInCallTitle);
    
    UFUNCTION(BlueprintCallable)
    void GetResolutionPlateInfo(const FMIAOption& Option, EOptionPlateKind& Kind, TArray<FString>& Texts, int32& Value);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EOptionPlateKind GetPlateKindFromItem(const EOptionItem Item) const;
    
    UFUNCTION(BlueprintCallable)
    void GetPlateInfoFromItem(const FMIAOption& Option, const EOptionItem Item, EOptionPlateKind& Kind, int32& Value, int32& Step);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetOptionValue(const FMIAOption& Option, const EOptionItem Item) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EOptionItem GetOptionItem(const EOptionCategory Category, const int32 Index) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TArray<EOptionItem> GetOptionCategoryItems(const EOptionCategory Category) const;
    
    UFUNCTION(BlueprintCallable)
    void GetKeyConfigPlateInfo(const EOptionItem Item, int32& PadIconId, int32& KeyIconId);
    
    UFUNCTION(BlueprintCallable)
    void GetDisplayLanguagePlateInfo(const FMIAOption& Option, EOptionPlateKind& Kind, TArray<int32>& Langs, int32& Value);
    
    UFUNCTION(BlueprintCallable)
    bool DecideOptionValue(const EOptionItem Item);
    
    UFUNCTION(BlueprintCallable)
    void ClosedReflect(const FMIAOption& Option);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CheckOptionValue(const FMIAOption& LOption, const FMIAOption& ROption, const EOptionItem Item) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CheckKeyConfigValue(FMIAInputMapping InputMapping, const EOptionItem Item) const;
    
    UFUNCTION(BlueprintCallable)
    bool ChangeKeyConfig(const EOptionItem Item, const FKey InKey);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanChangeKeyConfig(const EOptionItem Item, const bool bGamePad) const;

private:
    FMIAOption WorkingOption;
    FMIAInputMapping WorkingMapping;
    FKey MappedKey(const FMIAInputMapping& Map, EOptionItem Entry) const;
};

