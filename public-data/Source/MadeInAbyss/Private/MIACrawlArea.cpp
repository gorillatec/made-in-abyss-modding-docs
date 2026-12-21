#include "MIACrawlArea.h"
#include "Components/BoxComponent.h"
#include "Components/SceneComponent.h"
#include "Kismet/GameplayStatics.h"
#include "MIAPlayerBase.h"

AMIACrawlArea::AMIACrawlArea(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("SceneComp"));
    this->SceneComp = (USceneComponent*)RootComponent;
    this->InnerCollision = CreateDefaultSubobject<UBoxComponent>(TEXT("InnerCollision"));
    this->OuterCollision = CreateDefaultSubobject<UBoxComponent>(TEXT("OuterCollision"));
    this->InnerCollision->SetupAttachment(RootComponent);
    this->OuterCollision->SetupAttachment(InnerCollision);
}

void AMIACrawlArea::OnComponentEndOverlap_Outer(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex) {
    // The game targets player zero even when a different actor generated the overlap.
    if (auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this,0))) {
        Player->LeavePreviewCrawlArea(this);
    }
}

void AMIACrawlArea::OnComponentBeginOverlap_Inner(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult) {
    // The game targets player zero even when a different actor generated the overlap.
    if (auto* Player = Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerCharacter(this,0))) {
        Player->EnterPreviewCrawlArea(this);
    }
}


