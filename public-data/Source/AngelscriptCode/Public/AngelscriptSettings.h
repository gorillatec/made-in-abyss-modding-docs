#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "AngelscriptSettings.generated.h"

UCLASS(Blueprintable, Config=Engine)
class UAngelscriptSettings : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FString> PreprocessorFlags;
    
    UAngelscriptSettings();

};

