#include "WidgetBlueprintStatics.h"
#include "Templates/SubclassOf.h"

UWidgetBlueprintStatics::UWidgetBlueprintStatics() {
}

UUserWidget* UWidgetBlueprintStatics::CreateWidget(UObject* WorldContextObject, TSubclassOf<UUserWidget> WidgetType, APlayerController* OwningPlayer) {
    return NULL;
}


