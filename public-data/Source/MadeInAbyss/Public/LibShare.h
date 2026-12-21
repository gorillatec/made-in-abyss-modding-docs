#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "LibShare.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API ULibShare : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    ULibShare();

    UFUNCTION(BlueprintCallable)
    static void EnableScreenShot(const bool flag);
    
    UFUNCTION(BlueprintCallable)
    static void EnableRecording(const bool flag);
    
    UFUNCTION(BlueprintCallable)
    static void EnableLiveStreaming(const bool flag);
    
};

