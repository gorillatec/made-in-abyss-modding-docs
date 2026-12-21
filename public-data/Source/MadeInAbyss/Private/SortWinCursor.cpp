#include "SortWinCursor.h"

USortWinCursor::USortWinCursor() {
}

bool USortWinCursor::UpCsr(const bool IsLoop) {
    return MoveVertical(-1, IsLoop);
}

bool USortWinCursor::RightCsr(const bool IsLoop) {
    return MoveHorizontal(1, IsLoop);
}

bool USortWinCursor::LeftCsr(const bool IsLoop) {
    return MoveHorizontal(-1, IsLoop);
}

void USortWinCursor::Initialize(const TArray<uint8>& InRefineBits, const EItemSortKind InSortKind, const EItemSortOrder InSortOrder, const bool bInIsSelect, const bool bInShopBuy) {
    bSkipRefine = bInIsSelect;
    Category = bSkipRefine ? 1 : 0;
    Selection[0] = Selection[1] = Selection[2] = 0;
    if (!bSkipRefine) {
        for (int32 I = 0; I < 24 && InRefineBits.IsValidIndex(I / 8); ++I) {
            if ((InRefineBits[I / 8] & (1 << (I % 8))) != 0) { Selection[0] = I; break; }
        }
    }
    SortKindList.Reset();
    for (int32 I = bInShopBuy ? 1 : 0; I <= 10; ++I) SortKindList.Add(static_cast<EItemSortKind>(I));
    Selection[1] = FMath::Max(0, GetSortKindListIndex(InSortKind));
}

int32 USortWinCursor::GetSortKindListIndex(const EItemSortKind InSortKind) const {
    return SortKindList.IndexOfByKey(InSortKind);
}

TArray<EItemSortKind> USortWinCursor::GetSortKindList() {
    return SortKindList;
}

EItemSortKind USortWinCursor::GetFocusSortKind() const {
    return SortKindList.IsValidIndex(Selection[1]) ? SortKindList[Selection[1]] : EItemSortKind::ISK_Possession;
}

int32 USortWinCursor::GetFocusRefineKind() const {
    return Category == 0 ? Selection[0] : INDEX_NONE;
}

void USortWinCursor::GetFocus(ESortWinCategory& OutCate, int32& OutIndex) {
    OutCate = static_cast<ESortWinCategory>(Category);
    OutIndex = Category < 3 ? Selection[Category] : 0;
}

bool USortWinCursor::DownCsr(const bool IsLoop) {
    return MoveVertical(1, IsLoop);
}

bool USortWinCursor::MoveHorizontal(int32 Step, bool bLoop) {
    if (Category >= 3) return false;
    const int32 Columns = Category == 0 ? 12 : 2;
    const int32 Count = Category == 0 ? 24 : Category == 1 ? SortKindList.Num() : 2;
    int32& Index = Selection[Category];
    const int32 First = Index / Columns * Columns;
    const int32 Last = FMath::Min(Count, First + Columns) - 1;
    if (!bLoop && (Step > 0 ? Index == Last : Index == First)) return false;
    Index += Step;
    if (Index > Last) Index = First;
    if (Index < First) Index = Last;
    return true;
}

bool USortWinCursor::MoveVertical(int32 Step, bool bLoop) {
    const int32 First = bSkipRefine ? 1 : 0;
    const int32 Count = Category == 0 ? 24 : Category == 1 ? SortKindList.Num() : 2;
    const int32 Width = Category == 0 ? 12 : 2;
    int32 Column = Category < 3 ? Selection[Category] % Width : 0;
    if (Category < 2) {
        const int32 Row = Selection[Category] / Width + Step;
        if (Row >= 0 && Row * Width < Count) {
            Selection[Category] = FMath::Min(Count - 1, Row * Width + Column);
            return true;
        }
    }
    if (Step > 0 && Category == 3) {
        if (!bLoop) return false;
        Category = First;
        Selection[First] %= First == 0 ? 12 : 2;
    } else if (Step < 0 && Category == First) {
        if (!bLoop) return false;
        Selection[2] = First == 0 ? int32(Column >= 6) : Column;
        Category = 3;
    } else {
        Category += Step;
        if (Category == 0) {
            int32 Prev = Selection[0] % 12;
            Selection[0] = 12 + (Column == 0 ? FMath::Min(5, Prev) : FMath::Max(6, Prev));
        } else if (Category == 1) {
            if (Step > 0) Selection[1] = int32(Column >= 6);
            else Selection[1] = FMath::Min(SortKindList.Num() - 1, ((SortKindList.Num() - 1) / 2) * 2 + Column);
        } else if (Category == 2 && Step > 0) Selection[2] = Column;
    }
    return true;
}
