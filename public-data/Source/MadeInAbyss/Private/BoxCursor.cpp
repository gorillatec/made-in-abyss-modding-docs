#include "BoxCursor.h"
#include "ListCursor.h"

UBoxCursor::UBoxCursor() {
}

bool UBoxCursor::SetListIndex(const int32 Index) {
    if (Selected == Index) return false;
    Selected = Index;
    Normalize();
    return true;
}

bool UBoxCursor::Select(const int32 Index) {
    return false;
}

bool UBoxCursor::PrevPage(const bool IsLoop) {
    if (ItemCount < 2 || (!IsLoop && Selected == 0)) return false;
    if (Selected == 0) {
        Selected = ItemCount - 1;

    } else {
        FirstVisible -= WindowSize;
        Selected -= WindowSize;
    }
    Normalize();
    return true;
}

bool UBoxCursor::PrevLine(const bool IsLoop) {
    if (RowCount < 2) return false;
    const int32 Row = Selected / Columns;
    if (!IsLoop && Row == 0) return false;
    const int32 NextRow = Row == 0 ? RowCount - 1 : Row - 1;
    Selected = FMath::Min(ItemCount - 1, NextRow * Columns + Selected % Columns);
    Normalize();
    return true;
}

bool UBoxCursor::PrevCsr(const bool IsLoop) {
    if (ItemCount < 2) return false;
    const int32 Start = (Selected / Columns) * Columns;
    const int32 End = FMath::Min(ItemCount - 1, Start + Columns - 1);
    if (!IsLoop && Selected == Start) return false;
    Selected = Selected == Start ? End : Selected - 1;
    Normalize();
    return true;
}

bool UBoxCursor::NextPage(const bool IsLoop) {
    if (ItemCount < 2 || (!IsLoop && Selected == ItemCount - 1)) return false;
    if (Selected == ItemCount - 1) {
        Selected = 0;
        FirstVisible = 0;
    } else {
        FirstVisible += WindowSize;
        Selected += WindowSize;
    }
    Normalize();
    return true;
}

bool UBoxCursor::NextLine(const bool IsLoop) {
    if (RowCount < 2) return false;
    const int32 Row = Selected / Columns;
    if (!IsLoop && Row == RowCount - 1) return false;
    const int32 NextRow = (Row + 1) % RowCount;
    Selected = FMath::Min(ItemCount - 1, NextRow * Columns + Selected % Columns);
    Normalize();
    return true;
}

bool UBoxCursor::NextCsr(const bool IsLoop) {
    if (ItemCount < 2) return false;
    const int32 Start = (Selected / Columns) * Columns;
    const int32 End = FMath::Min(ItemCount - 1, Start + Columns - 1);
    if (!IsLoop && Selected == End) return false;
    Selected = Selected == End ? Start : Selected + 1;
    Normalize();
    return true;
}

void UBoxCursor::Initialize(const int32 ListSize, const int32 LineSize, const int32 PageSize, const int32 ListIndex) {
    ItemCount = ListSize;
    Columns = LineSize;
    WindowSize = PageSize;
    Selected = ListIndex;
    FirstVisible = RelativeIndex = 0;
    // Native initialization normalizes with the previous line count before updating it.
    Normalize();
    RowCount = (ItemCount - 1) / Columns + 1;
}

bool UBoxCursor::GetScrollBarListCursor(UListCursor* Object) {
    if (!Object) return false;
    const int32 Before = Object->FirstVisible;
    Object->ItemCount = RowCount;
    Object->WindowSize = WindowSize / Columns;
    Object->Selected = Selected / Columns;
    Object->RelativeIndex = Object->Selected;
    Object->FirstVisible = FirstVisible / Columns;
    return Before != Object->FirstVisible;
}

int32 UBoxCursor::GetPageSize() const {
    return WindowSize;
}

int32 UBoxCursor::GetPagePosition() const {
    return FirstVisible;
}

TArray<int32> UBoxCursor::GetPageListIndices() {
    TArray<int32> Result;
    for (int32 Slot = 0; Slot < WindowSize && FirstVisible + Slot < ItemCount; ++Slot) {
        Result.Add(FirstVisible + Slot);
    }
    return Result;
}

int32 UBoxCursor::GetPageLinePosition() const {
    return RelativeIndex / Columns;
}

int32 UBoxCursor::GetPageIndex() const {
    return RelativeIndex;
}

int32 UBoxCursor::GetListSize() const {
    return ItemCount;
}

int32 UBoxCursor::GetListIndex() const {
    return Selected;
}

int32 UBoxCursor::GetLineSize() const {
    return Columns;
}

int32 UBoxCursor::GetLinePosition() const {
    return Selected / Columns;
}

bool UBoxCursor::DecCsr(const bool IsLoop) {
    return false;
}

FString UBoxCursor::Conv_BoxCursorToString() const {
    return FString::Printf(TEXT("LI=%d PI=%d PP=%d LM=%d Size[Ls=%d Ln=%d Pg=%d]"),
        Selected, RelativeIndex, FirstVisible, RowCount, ItemCount, Columns, WindowSize);
}

void UBoxCursor::ChangeListSize(const int32 InListSize) {
}

bool UBoxCursor::AddCsr(const bool IsLoop) {
    return false;
}

void UBoxCursor::Normalize() {
    ItemCount = FMath::Max(0, ItemCount);
    Columns = FMath::Max(1, Columns);
    WindowSize = FMath::Max(1, WindowSize);
    Selected = FMath::Max(0, FMath::Min(Selected, ItemCount - 1));
    if (FirstVisible > Selected) FirstVisible = (Selected / Columns) * Columns;
    else if (FirstVisible <= Selected - WindowSize) FirstVisible = ((Selected - WindowSize) / Columns + 1) * Columns;
    FirstVisible = FMath::Clamp(FirstVisible, 0, FMath::Max(0, Columns * RowCount - WindowSize));
    RelativeIndex = Selected - FirstVisible;
}
