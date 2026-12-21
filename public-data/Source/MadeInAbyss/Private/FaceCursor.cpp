#include "FaceCursor.h"

UFaceCursor::UFaceCursor() {
}

bool UFaceCursor::PrevCsr(const bool IsLoop) {
    if (ItemCount < 2 || (!IsLoop && Selected == 0)) return false;
    Selected = Selected == 0 ? ItemCount - 1 : Selected - 1;
    Normalize(0);
    return true;
}

bool UFaceCursor::NextCsr(const bool IsLoop) {
    if (ItemCount < 2 || (!IsLoop && Selected == ItemCount - 1)) return false;
    Selected = Selected == ItemCount - 1 ? 0 : Selected + 1;
    Normalize(1);
    return true;
}

void UFaceCursor::Initialize(const int32 ListSize, const int32 PageSize, const int32 ListIndex) {
    ItemCount = ListSize;
    WindowSize = PageSize;
    Selected = ListIndex;
    FirstVisible = RelativeIndex = 0;
    Normalize(-1);
}

TArray<int32> UFaceCursor::GetShowList(const int32 Margin) {
    TArray<int32> Result;
    int32 First = FirstVisible - Margin;
    if (First < 0) First += ItemCount;
    for (int32 I = 0; I < WindowSize + 2 * Margin; ++I) {
        Result.Add(ItemCount > 0 ? (First + I) % ItemCount : 0);
    }
    return Result;
}

int32 UFaceCursor::GetPageSize() const {
    return WindowSize;
}

int32 UFaceCursor::GetPagePosition() const {
    return FirstVisible;
}

int32 UFaceCursor::GetPageIndex() const {
    return RelativeIndex;
}

int32 UFaceCursor::GetListSize() const {
    return ItemCount;
}

int32 UFaceCursor::GetListIndex() const {
    return Selected;
}

FString UFaceCursor::Conv_FaceCursorToString() const {
    return FString::Printf(TEXT("LI=%d PI=%d PP=%d Size[L=%d P=%d]"),
        Selected, RelativeIndex, FirstVisible, ItemCount, WindowSize);
}

void UFaceCursor::Normalize(int32 Direction) {
    ItemCount = FMath::Max(0, ItemCount);
    WindowSize = FMath::Max(1, WindowSize);
    Selected = FMath::Max(0, FMath::Min(Selected, ItemCount - 1));
    if (ItemCount <= WindowSize) {
        FirstVisible = 0;
        RelativeIndex = Selected;
    } else if (Direction < 0) {
        FirstVisible = Selected;
        RelativeIndex = 0;
    } else if (Direction > 0) {
        if (++RelativeIndex >= WindowSize) {
            RelativeIndex = WindowSize - 1;
            FirstVisible = (FirstVisible + 1) % ItemCount;
        }
    } else if (--RelativeIndex < 0) {
        RelativeIndex = 0;
        FirstVisible = FirstVisible ? FirstVisible - 1 : ItemCount - 1;
    }
}
