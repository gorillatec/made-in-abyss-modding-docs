#pragma once
#include "CoreMinimal.h"
#include "Engine/DeveloperSettings.h"
#include "AngelscriptTestSettings.generated.h"

UCLASS(Blueprintable, DefaultConfig, Config=Editor)
class UAngelscriptTestSettings : public UDeveloperSettings {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString IntegrationTestMapRoot;
    
    UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bRunUnitTestsOnHotReload;
    
    UAngelscriptTestSettings();

};

