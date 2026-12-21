#pragma once
#include "CoreMinimal.h"
#include "MIACharacterBase.h"
#include "MIAPhantomActor.generated.h"

class UMIAFacialManagerComponent;
class UMIAModularCharacterComponent;
class UUCelCharaComponent;

UCLASS(Abstract, Blueprintable)
class MADEINABYSS_API AMIAPhantomActor : public AMIACharacterBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UUCelCharaComponent* UCelCharaComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAModularCharacterComponent* ModularCharacterComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAFacialManagerComponent* FacialManagerComponent;
    
    AMIAPhantomActor(const FObjectInitializer& ObjectInitializer);

public:
    bool bPhantomRetirementRequested = false;
};

