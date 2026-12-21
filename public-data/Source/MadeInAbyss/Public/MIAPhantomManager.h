#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "PhantomMembers.h"
#include "MIAPhantomManager.generated.h"

class AMIAPhantomActor;

UCLASS(Abstract, Blueprintable)
class MADEINABYSS_API AMIAPhantomManager : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FPhantomMembers> MembersList;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FadeOutDistance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float FadeInDistance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RelocationDistance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float VoicePlaybackIntervalMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float VoicePlaybackIntervalMax;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TWeakObjectPtr<AMIAPhantomActor>> SpawnedList;
    
    AMIAPhantomManager(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SpawnPhantom();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnSpawnPhantom(const TSoftClassPtr<AMIAPhantomActor>& Asset);
    
    UFUNCTION(BlueprintCallable)
    bool GetSpawnLocationAndRotation(FVector& Location, FRotator& Rotation);
    
    UFUNCTION(BlueprintCallable)
    void DestroyPhantom();
    
    UFUNCTION(BlueprintCallable)
    void AddSpawnedPhantom(AMIAPhantomActor* Actor);

private:
    bool bPhantomGroupActive = false;
};

