import Core.Fiber;
import Core.Utils;

#define DEBUG_CAMERA_ANGLE 0

class AScenarioActor : AActor
{
  default Tags.Add(n"Scenario");

  UASFibers Fibers;
  AActor OriginalViewTarget;
  AActor TalkTarget;

  AScenarioActor()
  {
  }

  UFUNCTION(BlueprintCallable)
  bool TalkEvent(AActor TalkTarget)
  {
    return false;
  }
  
  UFUNCTION(BlueprintOverride)
  void BeginPlay()
  {
    Fibers = UASFibers::Create();
  }
  
  UFUNCTION(BlueprintOverride)
  void EndPlay(EEndPlayReason)
  {
  }

  UFUNCTION(BlueprintOverride) 
  void Tick(float DeltaTime)
  {
    Fibers.Execute(DeltaTime);
  }    

  void OnBeginEvent()
  {
    APlayerController pc = Gameplay::GetPlayerController(0);
    APawn playerPawn = Gameplay::GetPlayerPawn(0);

    OriginalViewTarget = pc.GetViewTarget();

    playerPawn.DisableInput(pc);

    LookAtTheTalkTarget();
  }

  void OnEndEvent()
  {
    APlayerController pc = Gameplay::GetPlayerController(0);
    APawn playerPawn = Gameplay::GetPlayerPawn(0);

    pc.SetViewTargetWithBlend(OriginalViewTarget, 0.f);
    LookAtTheFront();
    playerPawn.EnableInput(pc);

    TalkTarget = nullptr;
  }

  bool IsLookingAtTheTarget(AActor TargetActor, const float threashold = 0.2617f)
  {
    APawn playerPawn = Gameplay::GetPlayerPawn(0);
    FVector v = TargetActor.ActorLocation - playerPawn.ActorLocation;
    v.Normalize(0.00001f);
    float dp = playerPawn.GetActorForwardVector().DotProduct( v );
    if( dp > threashold ) return true;
    return false;
  }

  void LookAtTheFront()
  {
    APawn playerPawn = Gameplay::GetPlayerPawn(0);
    auto character = Cast<ACharacter>(playerPawn);
    auto animeBP = character.Mesh.AnimInstance;
    auto containerStruct = Cast<UStruct>(animeBP.Class);
    {
      auto& prop = containerStruct.FindPropertyByName(n"LookAtAlpha");
      if( ! prop.IsValid() )
      {
        Throw("Can't lookup property");
      }
      prop.SetValue(animeBP, 0.f);
    }
  }

  void LookAtTheTalkTarget()
  {
    APawn playerPawn = Gameplay::GetPlayerPawn(0);
    auto character = Cast<ACharacter>(playerPawn);
    auto animeBP = character.Mesh.AnimInstance;
    auto containerStruct = Cast<UStruct>(animeBP.Class);
    {
      auto& prop = containerStruct.FindPropertyByName(n"LookAtAlpha");
      if( ! prop.IsValid() )
      {
        Throw("Can't lookup property");
      }
      prop.SetValue(animeBP, 0.7f);
    }
    {
      auto& prop = containerStruct.FindPropertyByName(n"LookAtLocation");
      if( ! prop.IsValid() )
      {
        Throw("Can't lookup property");
      }
      auto c = Cast<ACharacter>(TalkTarget);
      if( c == nullptr )
        prop.SetValue(animeBP, TalkTarget.ActorLocation);
      else
      {
        FVector Origin;  
        FVector BoundsExtent;  
        float SphreRadius = 0.f;
        System::GetComponentBounds(c.Mesh, Origin, BoundsExtent, SphreRadius);
        prop.SetValue(animeBP, Origin+FVector(0,0,BoundsExtent.Z-(SphreRadius*0.5)));
      }
    }
#if EDITOR
    {
      FVector tmp;
      {
        auto& prop = containerStruct.FindPropertyByName(n"LookAtLocation");
        if( ! prop.IsValid() )
        {
          Throw("Can't lookup property");
        }
        prop.GetValue(animeBP, tmp);
      }
      PrintLog("LookAtLocation:"+tmp);
    }
#endif
  }

  // ----------------------------------------------------------------------------------
  // ----------------------------------------------------------------------------------
  // ----------------------------------------------------------------------------------

  // Calculate which viewpoint is best
  FRotator CalcBestCameraAngle( const FVector&in Base, const FVector&in Center
                              , const float HeightOffset = 60.f, const int Slide = 2, const uint TotalSteps = 8
                              )
  {
    const float min_score = 70.f;
    const float max_score = 400.f;
    FVector center = Center;
    FVector basis = Base;
    basis.Z = center.Z + HeightOffset;
    basis = basis - center;
    basis.Normalize(0.00001f);
    float best_score = 0.f;
    FVector best_vector = basis * max_score;
    for(uint i = 0; i < TotalSteps; ++i)
    {
      FVector v = FRotator(0,float(Slide+i)/TotalSteps*360,0).RotateVector(basis);
      FVector From = center + v*min_score;
      FVector To = center + v*max_score;
      float score = GetCameraAngleScore( From, To, max_score );
      if(IsHidesPlayer(To))
      {
        score = -1.f;
      }
#if DEBUG_CAMERA_ANGLE
      Log(" i:"+i+" score:"+score);
#endif
      if( score > best_score )
      {
#if DEBUG_CAMERA_ANGLE
        Log("best!!");
#endif
        best_score = score;
        best_vector = To - center;
      }
    }
#if DEBUG_CAMERA_ANGLE
    System::DrawDebugSphere( center + best_vector, 25.f, 16, FLinearColor::White, Duration: 15.f );
#endif
    return (-best_vector).Rotation();
  }

  float GetCameraAngleScore( const FVector&in From,  const FVector&in To, const float MaxScore )
  {
    FHitResult hitResult;
    TArray<AActor> ignoreActor;
    ignoreActor.Add(TalkTarget);
    auto filter = ETraceTypeQuery(ETraceTypeQuery::UCelVisibility|ETraceTypeQuery::Character|ETraceTypeQuery::Visibility);
#if DEBUG_CAMERA_ANGLE
    auto debugTrace = EDrawDebugTrace::ForDuration;
#else
    auto debugTarce = EDrawDebugTrace::None;
#endif
    if( ! System::SphereTraceSingle( From, To, /*Radius:*/60.f
                                    , filter
                                    , /*bTraceComplex:*/true
                                    , ignoreActor
                                    , debugTarce
                                    , hitResult
                                    , /*bIgnoreSelf:*/true ) )
      return MaxScore;
  #if DEBUG_CAMERA_ANGLE
    Log("hit: "+hitResult.Actor.Name);
  #endif
    return hitResult.Distance;
  }

  bool IsHidesPlayer( const FVector&in To )
  {
    APawn playerPawn = Gameplay::GetPlayerPawn(0);
    FHitResult hitResult;
    TArray<AActor> ignoreActor;
    ignoreActor.Add(playerPawn);
    ignoreActor.Add(TalkTarget);
    auto filter = ETraceTypeQuery::Character;
    FVector From = playerPawn.ActorLocation + FVector(0,0,20.f);
#if DEBUG_CAMERA_ANGLE
    auto debugTrace = EDrawDebugTrace::ForDuration;
#else
    auto debugTarce = EDrawDebugTrace::None;
#endif
    if( System::SphereTraceSingle( From, To, /*Radius:*/20.f
                                  , filter
                                  , /*bTraceComplex:*/true
                                  , ignoreActor
                                  , debugTarce
                                  , hitResult
                                  , /*bIgnoreSelf:*/true ) )
      return true;
    return false;
  }

};
