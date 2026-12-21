#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotifyState.h"
#include "MIAANS_RegAttack.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew)
class MADEINABYSS_API UMIAANS_RegAttack : public UAnimNotifyState {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 AttackID;
    
public:
    UMIAANS_RegAttack();

};

