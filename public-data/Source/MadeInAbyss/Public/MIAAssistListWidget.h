#pragma once
#include "CoreMinimal.h"
#include "MIAListItem.h"
#include "MIAPadInterface.h"
#include "PauseUserWidget.h"
#include "MIAAssistListWidget.generated.h"

class UListCursor;

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIAAssistListWidget : public UPauseUserWidget, public IMIAPadInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ListPageSize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAListItem> MainItems;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAListItem> SubItems;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UListCursor* PanelCursor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<UListCursor*> ListCursors;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UListCursor* WorkListCursor;
    
    UMIAAssistListWidget();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAListItem GetSelectSubItem() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAListItem GetSelectMainItem() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FMIAListItem GetListItem(const int32 PanelIndex, const int32 ListIndex) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool DisplayAssistList(const TArray<FMIAListItem>& InMainItems, const TArray<FMIAListItem>& InSubItems);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool CloseAssistList();
    

    // Fix for true pure virtual functions not being implemented
};

