#pragma once
#include "CoreMinimal.h"
// LinearColor is supplied by CoreMinimal.h
#include "Kismet/BlueprintFunctionLibrary.h"
#include "LabColor.h"
#include "LibColor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API ULibColor : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    ULibColor();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FLabColor LinearColorToLabColor(const FLinearColor& InColor);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FLinearColor LerpLabColorToLinearColor(const FLabColor& A, const FLabColor& B, float Alpha);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FLinearColor LerpColorUsingLab(const FLinearColor& A, const FLinearColor& B, float Alpha);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FLinearColor LabColorToLinearColor(const FLabColor& InLab);
    
};

