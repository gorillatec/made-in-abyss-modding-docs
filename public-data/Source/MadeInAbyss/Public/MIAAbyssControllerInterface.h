#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "MIAAbyssControllerInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAAbyssControllerInterface : public UInterface {
    GENERATED_BODY()
};

class MADEINABYSS_API IMIAAbyssControllerInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool UpdateSupporterLifeBar(const int32 Index, const float MaxLife, const float Life);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetSystemLog(const FString& Log, const bool bAbnomal, const bool bUnion);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetSupporterRevival(const int32 Index, const float Rate);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetSupporterLifeBar(const int32 Index, const float Life, const bool bAnimation);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetSequencerPlayerPause(const bool bPause);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetRegBattleHUD(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetObtainRelic(const int32 ItemId);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetMonocleMagnification(const float InMagnification);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetMonocleEnemyId(const int32 EnemyId);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetMonocleAnalysisGaugeRate(const float Rate);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetMenuOpenBanFlag(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetLifeBar(const float Life, const bool bAnimation);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetHoldingKindFlag(const int32 KindMask, const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetHoldingItemFlag(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetGetItemLog(const int32 ItemId);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetAttentionHelp(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool ReleaseSupporterLifeBar(const int32 Index);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OptionReflection();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsSequencerPlayerPause() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool InitMonocleWidget(const int32 ItemId);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool InitializeSupporterLifeBar(const int32 Index, const FText& Name, const float MaxLife, const int32 JobIcon);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool InitializeLifeBar(const float MaxLife);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool ForceCloseRingMenu();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool DisplayRingMenu(const bool bIsDisplay);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool CloseMonocleWidget();
    
};

