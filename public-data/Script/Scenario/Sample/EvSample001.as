import Core.Fiber;
import Core.ScenarioActor;
import Core.Utils;

#define DEBUG_BOUNDS       0

class AEvSample001 : AScenarioActor
{
  default Tags.Add(n"Scenario");

  void E0001()
  {
    OnBeginEvent();

    APlayerController pc = Gameplay::GetPlayerController(0);
    APawn playerPawn = Gameplay::GetPlayerPawn(0);
    auto cameraManager = pc.PlayerCameraManager;

    TArray<FVector> Points;
    TArray<float> Sizes;
    {
      FVector Origin;  
      FVector BoundsExtent;  
      float SphreRadius;
      auto character = Cast<ACharacter>(playerPawn);
      System::GetComponentBounds(character.CapsuleComponent, Origin, BoundsExtent, SphreRadius);
#if DEBUG_BOUNDS
      System::DrawDebugBox( Origin, BoundsExtent, FLinearColor::Blue
                          , playerPawn.GetActorRotation(), Duration: 5.f );
#endif
      Points.Add(Origin+FVector(0,0,BoundsExtent.Z-(BoundsExtent.Z*0.25)));
      Sizes.Add(20.f);
    }
    {
      FVector Origin;  
      FVector BoundsExtent;  
      float SphreRadius;
      auto character = Cast<ACharacter>(TalkTarget);
      if( character != nullptr )
        System::GetComponentBounds(character.CapsuleComponent, Origin, BoundsExtent, SphreRadius);
      else
        TalkTarget.GetActorBounds(false, Origin, BoundsExtent);
#if DEBUG_BOUNDS
      System::DrawDebugBox( Origin, BoundsExtent, FLinearColor::Yellow
                          , TalkTarget.GetActorRotation(), Duration: 5.f );
#endif
      Points.Add(Origin+FVector(0,0,BoundsExtent.Z-(BoundsExtent.Z*0.25)));
      Sizes.Add(BoundsExtent.Size());
    }
#if DEBUG_BOUNDS
//    System::DrawDebugSphere( Points[0], Sizes[0], 16, FLinearColor::Blue, Duration: 5.f );
//    System::DrawDebugSphere( Points[1], Sizes[1], 16, FLinearColor::Yellow, Duration: 5.f );
#endif

    auto optimalCameraRot = CalcBestCameraAngle( Points[0], Points[1], HeightOffset: 60.f );
    auto optimalCameraLoc = CalcCameraLocationByTargetPoints(
        Points, Sizes
      , optimalCameraRot
      , FovXDegrees:       cameraManager.GetFOVAngle()
      , AspectRatio:       cameraManager.DefaultAspectRatio
      , FovLeftMargin:     0.1f
      , FovRightMargin:    0.1f
      , FovBottomMargin:   0.1f
      , FovTopMargin:      0.1f 
      );

    auto EventCamera = ACameraActor::Spawn( optimalCameraLoc, optimalCameraRot );

    pc.SetViewTargetWithBlend(EventCamera, 0.f);

    PrintLog("Morning!");
    wait(120);
    PrintLog("Good afternoon!");
    wait(60);
    PrintLog("!?");
    wait(60);
    PrintLog("!?");

    OnEndEvent();
  }

  void OnBeginEvent() override
  {
    Super::OnBeginEvent();
  }

  void OnEndEvent() override
  {
    Super::OnEndEvent();
  }

  UFUNCTION()
  void OnSignal(UObject, EFiberSignal Signal)
  {
     OnEndEvent();
  }

  bool StartTalkEvent(const FName& EventName)
  {
    auto MainFiber = UASFiber::Create(this, EventName);
    if( MainFiber == nullptr)
      return false;
    MainFiber.OnSignalEvent.AddUFunction(this, n"OnSignal");
    Fibers.PushBack( MainFiber );
    return true;
  }

  UFUNCTION()
  bool TalkEvent(AActor TalkTarget)
  {
#if EDITOR
    PrintLog("Check TalkEvent:"+TalkTarget.Name);
#endif

    if( ! IsLookingAtTheTarget(TalkTarget) )
      return false;

    this.TalkTarget = TalkTarget;

    if( TalkTarget.Name == "BP_AISupporterSetting_2"
        || TalkTarget.Name == "BP_AISupporterSetting2_5" )
    {
      return StartTalkEvent(n"E0001");
    }

    this.TalkTarget = nullptr;

    return false;
  }

  UFUNCTION(BlueprintOverride)
  void BeginPlay() override
    {
      Super::BeginPlay();
    }

  UFUNCTION(BlueprintOverride) 
  void Tick(float DeltaTime) override
  {
    Super::Tick(DeltaTime);
  }    
};
