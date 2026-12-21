#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "MIACharacterBlueprintLibrary.generated.h"

class AActor;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIACharacterBlueprintLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIACharacterBlueprintLibrary();

    UFUNCTION(BlueprintCallable)
    static int32 GetAbyssCurseLevel();
    
    UFUNCTION(BlueprintCallable)
    static void CopyAppearance(AActor* SourceActor, AActor* destinationActor, bool bHeadLightAsAddParts);
    
};

