#pragma once
#include "CoreMinimal.h"
#include "MIAGA_CharacterBase.h"
#include "MIAGA_AISupporterBase.generated.h"

class AMIAAISupporterBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_AISupporterBase : public UMIAGA_CharacterBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIAAISupporterBase* RefSupporter;
    
    UMIAGA_AISupporterBase();

};

