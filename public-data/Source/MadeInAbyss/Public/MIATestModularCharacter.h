#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "MIATestModularCharacter.generated.h"

class UMIAModularCharacterComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIATestModularCharacter : public ACharacter {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAModularCharacterComponent* ModCharaComponent;
    
    AMIATestModularCharacter(const FObjectInitializer& ObjectInitializer);

};

