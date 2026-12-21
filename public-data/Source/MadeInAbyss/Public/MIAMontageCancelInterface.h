#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAMontageCancelInterface.generated.h"

class UAnimSequenceBase;
class UMIAANS_MontageCancel;
class USkeletalMeshComponent;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAMontageCancelInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAMontageCancelInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnMontageCancelled(const UMIAANS_MontageCancel* ans, USkeletalMeshComponent* MeshComp, UAnimSequenceBase* anim);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool MontageCancelNotifyTick(const UMIAANS_MontageCancel* ans, USkeletalMeshComponent* MeshComp, UAnimSequenceBase* anim, float deltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void MontageCancelNotifyEnd(const UMIAANS_MontageCancel* ans, USkeletalMeshComponent* MeshComp, UAnimSequenceBase* anim);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void MontageCancelNotifyBegin(const UMIAANS_MontageCancel* ans, USkeletalMeshComponent* MeshComp, UAnimSequenceBase* anim);
    
};

