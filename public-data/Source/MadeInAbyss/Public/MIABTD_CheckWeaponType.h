#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTDecorator.h"
#include "EWeaponKind.h"
#include "MIABTD_CheckWeaponType.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTD_CheckWeaponType : public UBTDecorator {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EWeaponKind WeaponType;
    
public:
    UMIABTD_CheckWeaponType();

};

