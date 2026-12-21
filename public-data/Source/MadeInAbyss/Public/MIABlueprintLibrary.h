#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Animation/AnimTypes.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "Engine/EngineTypes.h"
#include "GameplayEffectTypes.h"
#include "MIAGameplayEffectContainerSpec.h"
#include "Templates/SubclassOf.h"
#include "MIABlueprintLibrary.generated.h"

class AActor;
class ACharacter;
class UActorComponent;
class UAnimSequenceBase;
class UObject;
class USceneComponent;
class UStaticMeshComponent;
class UWorld;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABlueprintLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIABlueprintLibrary();

    UFUNCTION(BlueprintCallable)
    static void SetCustomDepthProperty(ACharacter* chara, bool bOnOff, int32 stencilValue, bool bIncludeAttachChildren);
    
    UFUNCTION(BlueprintCallable)
    static bool SetActorRootComponent(AActor* Actor, USceneComponent* newRootComp);
    
    UFUNCTION(BlueprintCallable)
    static void SetActorDisabled(AActor* InActor, bool bDisable);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool ProjectWorldLocationToScreenWithDistance(UObject* WorldContextObject, FVector WorldLocation, FVector& ScreenLocation, bool bPlayerViewportRelative);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsWithEditor();
    
    // The reference stub reads no object state. The original Seeker pose graph uses this pure call.
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(BlueprintThreadSafe))
    static bool IsValid_ThreadSafe(const UObject* Obj);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsBuildShipping();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UWorld* GetWorldContextObject(const UObject* Target);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static UObject* GetDefaultObject(UClass* ObjectClass);
    
    UFUNCTION(BlueprintCallable)
    static bool GetDefaultComponentsByClass(const TSubclassOf<AActor> InActorClass, const TSubclassOf<UActorComponent> InComponentClass, TArray<UActorComponent*>& OutComponents);
    
    UFUNCTION(BlueprintCallable)
    static void GetAllAnimNotifies(UAnimSequenceBase* animSeqBase, TArray<FAnimNotifyEvent>& outNotifies);
    
    UFUNCTION(BlueprintCallable)
    static UActorComponent* FindDefaultComponentByClass(const TSubclassOf<AActor> InActorClass, const TSubclassOf<UActorComponent> InComponentClass);
    
    UFUNCTION(BlueprintCallable)
    static void DisableComponentsSimulatePhysics(AActor* InActor);
    
    UFUNCTION(BlueprintCallable)
    static bool CopyStaticMeshByComponent(UStaticMeshComponent* srcMeshComp, AActor* dstActor);
    
    UFUNCTION(BlueprintCallable)
    static bool CopyStaticMeshByClass(TSubclassOf<AActor> srcClass, AActor* dstActor);
    
    UFUNCTION(BlueprintCallable)
    static bool CopyStaticMesh(AActor* SrcActor, AActor* dstActor);
    
    UFUNCTION(BlueprintCallable)
    static bool CopySkeletalMesh(AActor* SrcActor, AActor* dstActor);
    
    UFUNCTION(BlueprintCallable)
    static void CalcProjectileLaunchVectorAndVelocity2(const FVector& StartLoc, const FVector& TargetLoc, float heightOffset, float InitialSpeed, FVector& outLaunchVec, float& outLaunchVel, float& outLaunchPitch);
    
    UFUNCTION(BlueprintCallable)
    static void CalcProjectileLaunchVectorAndVelocity(const FVector& StartLoc, const FVector& TargetLoc, float heightOffset, FVector& outLaunchVec, float& outLaunchVel, float& outLaunchPitch);
    
    UFUNCTION(BlueprintCallable)
    static void CalcProjectileLaunchVectorAndGravity(const FVector& StartLoc, const FVector& TargetLoc, float heightOffset, float InitialSpeed, FVector& outLaunchVec, float& outGravity, float& outLaunchPitch);
    
    UFUNCTION(BlueprintCallable)
    static TArray<FActiveGameplayEffectHandle> ApplyExternalEffectContainerSpec(const FMIAGameplayEffectContainerSpec& ContainerSpec);
    
    UFUNCTION(BlueprintCallable)
    static FMIAGameplayEffectContainerSpec AddTargetsToEffectContainerSpec(const FMIAGameplayEffectContainerSpec& ContainerSpec, const TArray<FHitResult>& HitResults, const TArray<AActor*>& TargetActors);
    
};

