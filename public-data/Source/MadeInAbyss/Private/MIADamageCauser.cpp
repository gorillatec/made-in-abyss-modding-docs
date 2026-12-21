#include "MIADamageCauser.h"
#include "Components/SceneComponent.h"
#include "MIAProjectileBase.h"
#include "MIAHoldingItemBase.h"
#include "MIADatabaseFunctionLibrary.h"

AMIADamageCauser::AMIADamageCauser(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("RootSceneComponent"));
    this->Causer = NULL;
    this->OverwriteDamageReactStrengthType = EMIADamageReactStrengthType::Default;
}

float AMIADamageCauser::GetDamageValue() const {
    return DamageType.DamageValue;
}

EWeaponKind AMIADamageCauser::GetCauserWeaponKind() const {
    int32 ItemId = 0;
    if (auto* Shot = Cast<AMIAProjectileBase>(Causer)) ItemId = Shot->OwnerId;
    else if (auto* Held = Cast<AMIAHoldingItemBase>(Causer)) ItemId = Held->GetItemId();
    return UMIADatabaseFunctionLibrary::GetItemWeaponKind(ItemId);
}


