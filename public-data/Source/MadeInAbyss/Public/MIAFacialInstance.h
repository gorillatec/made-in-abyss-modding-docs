#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "MIAFacialInstance.generated.h"

class UTimelineComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAFacialInstance : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UTimelineComponent* Timeline;
    
    UMIAFacialInstance();

    UFUNCTION(BlueprintCallable)
    void OnTimelineFinished();
    
    UFUNCTION(BlueprintCallable)
    void OnTimeline(float Value);
    
    UFUNCTION(BlueprintCallable)
    void OnRepeatTimerEnd();
    
};

