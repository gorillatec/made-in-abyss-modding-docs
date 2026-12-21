#include "AsyncSwitchKeyboard.h"

UAsyncSwitchKeyboard::UAsyncSwitchKeyboard() {
}

UAsyncSwitchKeyboard* UAsyncSwitchKeyboard::AsyncSwitchKeyboard(UObject* WorldContextObject, const uint8 InKeyboardType, const FText& InText) {
    auto* Task = NewObject<UAsyncSwitchKeyboard>();
    Task->InitialText = InText;
    Task->KeyboardType = InKeyboardType;
    if (WorldContextObject) Task->RegisterWithGameInstance(WorldContextObject);
    return Task;
}

void UAsyncSwitchKeyboard::Activate() {
    Completed.Broadcast(InitialText, ETextCommit::OnCleared);
    SetReadyToDestroy();
}
