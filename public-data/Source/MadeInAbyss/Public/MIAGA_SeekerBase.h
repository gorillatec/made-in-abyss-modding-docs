#pragma once
#include "CoreMinimal.h"
#include "MIAGA_CharacterBase.h"
#include "MIASeekerAbilityInterface.h"
#include "MIAGA_SeekerBase.generated.h"

class AActor;
class AMIASeekerBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_SeekerBase : public UMIAGA_CharacterBase, public IMIASeekerAbilityInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIASeekerBase* RefSeeker;
    
    UMIAGA_SeekerBase();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsValidTarget(AActor* Target) const;
    

    // Fix for true pure virtual functions not being implemented
};

