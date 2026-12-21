/*
 * Script classes can always derive from the same classes that
 * blueprints can be derived from.
 */


class ACPPTutorial_Camera : AActor
{
  default bReplicates = true;
  default Tags.Add(n"ExampleTag");

  UPROPERTY(EditAnywhere)
  AActor CameraOne;
  
  UPROPERTY(EditAnywhere)
  AActor CameraTwo;

  float TimeToNextCameraChange;

  UFUNCTION(BlueprintOverride)
  void BeginPlay()
  {
  }

  UFUNCTION(BlueprintOverride)
  void Tick( float DeltaTime )
    {
      //Super::Tick( DeltaTime );

      const float TimeBetweenCameraChanges = 2.0f;
      const float SmoothBlendTime = 0.75f;
      TimeToNextCameraChange -= DeltaTime;

      if (TimeToNextCameraChange <= 0.0f)
      {
        TimeToNextCameraChange += TimeBetweenCameraChanges;
        
        APlayerController OurPlayerController = Gameplay::GetPlayerController(0);
        if (OurPlayerController != nullptr)
        {
          if ((OurPlayerController.GetViewTarget() != CameraOne) && (CameraOne != nullptr))
          {
            OurPlayerController.SetViewTargetWithBlend(CameraOne, 0.f);
          }
          else if ((OurPlayerController.GetViewTarget() != CameraTwo) && (CameraTwo != nullptr))
          {
            OurPlayerController.SetViewTargetWithBlend(CameraTwo, SmoothBlendTime);
          }
        }
      }
    }
};
