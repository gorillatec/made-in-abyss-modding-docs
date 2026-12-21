#include "MovieWidget.h"

UMovieWidget::UMovieWidget() {
    this->MediaPlayer = NULL;
    this->MediaSource = NULL;
    this->bIsSkip = true;
    this->SkipWait = 1.00f;
}


