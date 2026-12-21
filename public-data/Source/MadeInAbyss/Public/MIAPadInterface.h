#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAPadInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAPadInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAPadInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedRU();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedRR();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedRL();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedRD();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedR3();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedR2();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedR1();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedOK();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedLU_DigitalOnly();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedLU();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedLR_DigitalOnly();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedLR();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedLL_DigitalOnly();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedLL();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedLD_DigitalOnly();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedLD();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedL3();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedL2();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedL1();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnReleasedCancel();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedRU();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedRR();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedRL();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedRD();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedR3();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedR2();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedR1();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedOK();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedLU_DigitalOnly();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedLU();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedLR_DigitalOnly();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedLR();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedLL_DigitalOnly();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedLL();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedLD_DigitalOnly();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedLD();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedL3();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedL2();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedL1();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPressedCancel();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnInputRightLeverUD(float AxisValue);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnInputRightLeverLR(float AxisValue);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnInputMouseUD(float AxisValue);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnInputMouseLR(float AxisValue);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnInputLeftLeverUD(float AxisValue);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnInputLeftLeverLR(float AxisValue);
    
};

