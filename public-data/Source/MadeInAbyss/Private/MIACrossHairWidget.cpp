#include "MIACrossHairWidget.h"
#include "Components/Image.h"

UMIACrossHairWidget::UMIACrossHairWidget() {
    this->RefArrowTop = NULL;
    this->RefArrowBottom = NULL;
    this->RefArrowLeft = NULL;
    this->RefArrowRight = NULL;
}

void UMIACrossHairWidget::SetSpreadDecreaseSpeed(float Speed) {
    DecreaseSpeed = Speed;
    IncreaseSpread(1.f);
}

void UMIACrossHairWidget::SetPredictHitFlag(bool bHit) {
    bPredictHit = bHit;
}

void UMIACrossHairWidget::PauseDecreaseSpread(bool bPause) {
    bSpreadPaused = bPause;
}

void UMIACrossHairWidget::OnTick(float deltaTime) {
    if (!bSpreadPaused && bDecreasing) {
        DecreaseElapsed += deltaTime;
        const float T = DecreaseTime > 0.f ? FMath::Clamp(DecreaseElapsed / DecreaseTime, 0.f, 1.f) : 1.f;
        Spread = FMath::Lerp(DecreaseFrom, 0.f, T);
        if (T >= 1.f) bDecreasing = false;
    }
    const auto Color = bPredictHit ? PredictHitColor : NormalColor;
    const float Offset = FMath::Clamp(Spread,0.f,1.f) * MaxSpread;
    auto Draw = [&](UImage* Part, float X, float Y) {
        if (Part) { Part->SetRenderTranslation(FVector2D(X,Y)); Part->SetColorAndOpacity(Color); }
    };
    Draw(RefArrowTop,0,-Offset);
    Draw(RefArrowBottom,0,Offset);
    Draw(RefArrowLeft,-Offset,0);
    Draw(RefArrowRight,Offset,0);
    for (auto* Part : RefMiscParts) if (Part) Part->SetColorAndOpacity(Color);
}

void UMIACrossHairWidget::InitParam(float maxSpreadUnit, float decSpreadTime, float decSpreadSpeed) {
    MaxSpread = maxSpreadUnit;
    SpreadDuration = decSpreadTime;
    DecreaseSpeed = decSpreadSpeed;
    IncreaseSpread(1.f);
}

void UMIACrossHairWidget::Init(UImage* arrowTop, UImage* arrowBottom, UImage* arrowLeft, UImage* arrowRight, TArray<UImage*> miscParts) {
    RefArrowTop = arrowTop;
    RefArrowBottom = arrowBottom;
    RefArrowLeft = arrowLeft;
    RefArrowRight = arrowRight;
    RefMiscParts = MoveTemp(miscParts);
    IncreaseSpread(1.f);
}

void UMIACrossHairWidget::IncreaseSpread(float Amount) {
    if (FMath::Abs(Amount) <= SMALL_NUMBER) {
        bDecreasing = true;
        return;
    }
    bDecreasing = false;
    Spread = FMath::Min(1.f, Spread + Amount);
    DecreaseFrom = Spread;
    DecreaseTime = SpreadDuration / DecreaseSpeed;
    if (FMath::Abs(DecreaseTime) <= SMALL_NUMBER) DecreaseTime = 0.f;
    DecreaseElapsed = 0.f;
}

float UMIACrossHairWidget::GetSpreadRate() const {
    return Spread;
}


