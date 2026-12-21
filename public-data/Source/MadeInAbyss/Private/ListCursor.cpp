#include "ListCursor.h"

UListCursor::UListCursor() {
}

bool UListCursor::SetPagePosition(const int32 Position) {
    if (WindowSize >= ItemCount) return false;
    const int32 NewFirst = FMath::Clamp(Position, 0, ItemCount - WindowSize);
    if (FirstVisible == NewFirst) return false;
    FirstVisible = NewFirst;
    Selected = FMath::Clamp(Selected, FirstVisible, FirstVisible + WindowSize - 1);
    Normalize();
    return true;
}

bool UListCursor::SetListIndex(const int32 Index) {
    if (Index >= ItemCount || Index == Selected) return false;
    Selected = Index;
    Normalize();
    return true;
}

bool UListCursor::Select(const int32 Index) {
    if (Index >= ItemCount || Index == RelativeIndex) return false;
    Selected = Index + FirstVisible;
    Normalize();
    return true;
}

bool UListCursor::PrevPagePosition(const bool IsLoop) {
    if (ItemCount <= WindowSize || (!IsLoop && FirstVisible == 0)) return false;
    return SetPagePosition(FirstVisible == 0 ? ItemCount - WindowSize : FirstVisible - 1);
}

bool UListCursor::PrevPage(const bool IsLoop) {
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

bool UListCursor::PrevCsr(const bool IsLoop) {
    if (ItemCount < 2 || (!IsLoop && Selected == 0)) return false;
    Selected = Selected == 0 ? ItemCount - 1 : Selected - 1;
    Normalize();
    return true;
}

bool UListCursor::NextPagePosition(const bool IsLoop) {
    const int32 End = ItemCount - WindowSize;
    if (End <= 0 || (!IsLoop && FirstVisible >= End)) return false;
    return SetPagePosition(FirstVisible >= End ? 0 : FirstVisible + 1);
}

bool UListCursor::NextPage(const bool IsLoop) {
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

bool UListCursor::NextCsr(const bool IsLoop) {
    if (ItemCount < 2 || (!IsLoop && Selected == ItemCount - 1)) return false;
    Selected = Selected == ItemCount - 1 ? 0 : Selected + 1;
    Normalize();
    return true;
}

void UListCursor::Initialize(const int32 ListSize, const int32 PageSize, const int32 ListIndex) {
    ItemCount = ListSize;
    WindowSize = PageSize;
    Selected = ListIndex;
    FirstVisible = RelativeIndex = 0;
    Normalize();
}

int32 UListCursor::GetPageSize() const {
    return WindowSize;
}

int32 UListCursor::GetPagePosition() const {
    return FirstVisible;
}

TArray<int32> UListCursor::GetPageListIndicesWithMargin(const int32 Margin) {
    TArray<int32> Result;
    // The leading margin includes negative placeholders for slots before the first entry.
    const int64 Begin = int64(FirstVisible) - Margin;
    const int64 End = FMath::Min<int64>(int64(FirstVisible) + WindowSize + Margin, ItemCount);
    for (int64 Index = Begin; Index < End; ++Index) Result.Add(static_cast<int32>(Index));
    return Result;
}

TArray<int32> UListCursor::GetPageListIndicesWithBackMargin(const int32 Margin) {
    TArray<int32> Result;
    const int64 Requested = static_cast<int64>(WindowSize) + Margin;
    const int64 Available = static_cast<int64>(ItemCount) - FirstVisible;
    const int64 Count = FMath::Min(Requested, Available);
    for (int32 Offset = 0; Offset < Count; ++Offset) Result.Add(FirstVisible + Offset);
    return Result;
}

TArray<int32> UListCursor::GetPageListIndices() {
    TArray<int32> Result;
    for (int32 Slot = 0; Slot < WindowSize && FirstVisible + Slot < ItemCount; ++Slot) {
        Result.Add(FirstVisible + Slot);
    }
    return Result;
}

int32 UListCursor::GetPageIndex() const {
    return RelativeIndex;
}

int32 UListCursor::GetListSize() const {
    return ItemCount;
}

TArray<int32> UListCursor::GetListIndices() {
    TArray<int32> Result;
    for (int32 I = 0; I < ItemCount; ++I) Result.Add(I);
    return Result;
}

int32 UListCursor::GetListIndex() const {
    return Selected;
}

int32 UListCursor::GetIndexOfIndicesWithMargin(const int32 Index, const int32 Margin) {
    return GetPageListIndicesWithMargin(Margin).IndexOfByKey(Index);
}

FString UListCursor::Conv_ListCursorToString() const {
    return FString::Printf(TEXT("LI=%d PI=%d PP=%d Size[L=%d P=%d]"),
        Selected, RelativeIndex, FirstVisible, ItemCount, WindowSize);
}

void UListCursor::ChangeListSize(const int32 InListSize) {
    ItemCount = InListSize;
    Normalize();
}

bool UListCursor::AddCsr(const int32 Value, const bool IsLoop) {
    if (ItemCount < 2) return false;
    const bool bAtEdge = Value < 0 ? Selected == 0 : Selected == ItemCount - 1;
    if (bAtEdge && !IsLoop) return false;
    if (bAtEdge) Selected = Value < 0 ? ItemCount - 1 : 0;
    else Selected = static_cast<int32>(static_cast<uint32>(Selected) + static_cast<uint32>(Value));
    Normalize();
    return true;
}

void UListCursor::Normalize() {
    ItemCount = FMath::Max(0, ItemCount);
    WindowSize = FMath::Max(1, WindowSize);
    Selected = FMath::Max(0, FMath::Min(Selected, ItemCount - 1));
    FirstVisible = FMath::Clamp(FirstVisible, Selected - WindowSize + 1, Selected);
    FirstVisible = FMath::Clamp(FirstVisible, 0, FMath::Max(0, ItemCount - WindowSize));
    RelativeIndex = Selected - FirstVisible;
}
