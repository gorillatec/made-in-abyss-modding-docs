#include "MIAAssistListWidget.h"
#include "ListCursor.h"

UMIAAssistListWidget::UMIAAssistListWidget() {
    this->ListPageSize = 3;
    this->PanelCursor = NULL;
    this->ListCursors.AddDefaulted(2);
    this->WorkListCursor = NULL;
}

FMIAListItem UMIAAssistListWidget::GetSelectSubItem() const {
    const auto* SelectedListCursor = PanelCursor && PanelCursor->GetListSize() > 1 && ListCursors.IsValidIndex(1)
        ? ListCursors[1] : nullptr;
    return GetListItem(1, SelectedListCursor ? SelectedListCursor->GetListIndex() : INDEX_NONE);
}

FMIAListItem UMIAAssistListWidget::GetSelectMainItem() const {
    const auto* SelectedListCursor = ListCursors.IsValidIndex(0) ? ListCursors[0] : nullptr;
    return GetListItem(0, SelectedListCursor ? SelectedListCursor->GetListIndex() : INDEX_NONE);
}

FMIAListItem UMIAAssistListWidget::GetListItem(const int32 PanelIndex, const int32 ListIndex) const {
    const auto& Items = PanelIndex == 0 ? MainItems : SubItems;
    if (Items.IsValidIndex(ListIndex)) return Items[ListIndex];
    FMIAListItem Missing;
    Missing.Item.Work = INDEX_NONE;
    return Missing;
}

bool UMIAAssistListWidget::DisplayAssistList_Implementation(const TArray<FMIAListItem>& InMainItems, const TArray<FMIAListItem>& InSubItems) {
    MainItems = InMainItems;
    SubItems = InSubItems;
    if (!MainItems.Num() && !SubItems.Num()) return false;
    if (!PanelCursor) PanelCursor = NewObject<UListCursor>(this);
    PanelCursor->Initialize(int32(MainItems.Num()>0) + int32(SubItems.Num()>0), 1, 0);
    ListCursors.Reset();
    for (int32 Count : {MainItems.Num(), SubItems.Num()}) {
        if (!Count) continue;
        auto* PageCursor = NewObject<UListCursor>(this);
        PageCursor->Initialize(Count, ListPageSize, 0);
        ListCursors.Add(PageCursor);
    }
    WorkListCursor = ListCursors[0];
    return true;
}



