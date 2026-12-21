#include "MenuCursor.h"

UMenuCursor::UMenuCursor() {
}

bool UMenuCursor::IsSelect(const int32 Index) const {
    return (static_cast<uint32>(SelectionMask) & (1u << (static_cast<uint32>(Index) & 31u))) != 0;
}

void UMenuCursor::InitMenuCursor(const int32 InListSize, const int32 InPageSize, const int32 InSelectBit, const int32 InListIndex) {
    Initialize(InListSize, InPageSize, InListIndex);
    SelectionMask = InSelectBit;
    FirstSelectable = LastSelectable = INDEX_NONE;
    if (InListSize > 32) return;
    for (int32 I = 0; I < InListSize; ++I) {
        if (SelectionMask & (1u << I)) {
            if (FirstSelectable == INDEX_NONE) FirstSelectable = I;
            LastSelectable = I;
        }
        if (!(SelectionMask & (1u << (GetListIndex() & 31)))) NextCsr(true);
    }
}


