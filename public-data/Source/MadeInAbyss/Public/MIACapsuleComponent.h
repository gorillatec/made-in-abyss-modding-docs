#pragma once
#include "CoreMinimal.h"
#include "Components/CapsuleComponent.h"
#include "MIACapsuleComponent.generated.h"

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIACapsuleComponent : public UCapsuleComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSkipMoveCheckWhenZeroDelta;
    
    UMIACapsuleComponent(const FObjectInitializer& ObjectInitializer);

};

