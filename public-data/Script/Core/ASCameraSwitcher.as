//*****************************************************************************
//	Camera switcher
//*****************************************************************************
import Core.ASEventPresetCamera;
import Core.ASEventUtils;
//*****************************************************************************
//	Camera switcher class
//*****************************************************************************
class UASCameraSwitcher : UObject
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** cameraLookAtActor */
	TArray<AActor> CameraLookAtActors;

	/** Actorof standing position */
	TArray<FTransform> CharaPos;

	/** Character light direction */
	TArray<FRotator> LightRot;

	/** camera */
	AASEventPresetCamera Camera;

	/** Camera position */
	FVector CameraLocation;

	/** Camera facing */
	FRotator CameraRotation;

	//-------------------------------------------------------------------------
	//	function
	//-------------------------------------------------------------------------
	/**
	 * initialization
	 *
	 * @param PosTag  Camera position
	 * @param Camera  Preset camera
	 */
	void Initialize(const FName PosTag, AASEventPresetCamera Camera)
	{
		this.Camera = Camera;

		auto Target = FindTargetPoint(PosTag);
		if(Target == nullptr || Camera == nullptr) return;

		// set camera position
		CameraLocation = Target.GetActorLocation();
		CameraRotation = Target.GetActorRotation() + FRotator(0.f, 180.f, 0.f);
		Camera.SetActorLocation(CameraLocation);
		Camera.SetActorRotation(CameraRotation);

		// ActorUpdate standing position of
		CharaPos.Empty();
		CharaPos.Reserve(4);
		CharaPos.Add(Camera.ArrowPosFL.GetWorldTransform());
		CharaPos.Add(Camera.ArrowPosFR.GetWorldTransform());
		CharaPos.Add(Camera.ArrowPosBL.GetWorldTransform());
		CharaPos.Add(Camera.ArrowPosBR.GetWorldTransform());

		// Update light direction
		LightRot.Empty();
		LightRot.Reserve(6);
		LightRot.Add(Camera.LightDirFL.GetRelativeRotation());
		LightRot.Add(Camera.LightDirFC.GetRelativeRotation());
		LightRot.Add(Camera.LightDirFR.GetRelativeRotation());
		LightRot.Add(Camera.LightDirBL.GetRelativeRotation());
		LightRot.Add(Camera.LightDirBC.GetRelativeRotation());
		LightRot.Add(Camera.LightDirBR.GetRelativeRotation());

		// cameraLookAtActorCreation of
		if(CameraLookAtActors.Num() == 0)
		{
			auto ClassName = Cast<UClass>(FindObject(
				"/Game/MadeInAbyss/Core/Event/BP_CameraLookAtActor.BP_CameraLookAtActor_C"
			));
			CameraLookAtActors.Add(Cast<AActor>(SpawnActor(ClassName)));

			FVector V = Camera.GetCineCameraComponent().GetWorldLocation();
			FVector F = Camera.GetCineCameraComponent().GetForwardVector();
			CameraLookAtActors[0].SetActorLocation(V + F * 110.f + FVector(0.f, 0.f, 10.f));

			// AdditionalLookAtActorcreate
			for(int i = 1 ; i <= 5 ; ++ i)
			{
				auto ArrowComp = Camera.GetComponentsByTag(
					UArrowComponent::StaticClass(),
					FName(FString::Printf("LockAtTarget%02d", i))
				);
				if(ArrowComp.Num() == 0) break;

				CameraLookAtActors.Add(Cast<AActor>(SpawnActor(ClassName)));
				CameraLookAtActors[i].SetActorLocation(
					Cast<UArrowComponent>(ArrowComp[0]).GetWorldLocation()
				);
			}
		}
	}

	/** Delete the switcher */
	void Destroy()
	{
		for(auto& it : CameraLookAtActors) { it.DestroyActor(); }
	}

	/**
	 * Standing position calculation
	 *
	 * @param Index    Standing position index
	 * @param Alpha    Interpolation value
	 * @param OffsetY  Offset value
	 *
	 * @return Standing position
	 */
	FVector CalcLocation(
		const int Index, const float Alpha, const float OffsetY = 0.f
	) const
	{
		const auto Offset  = FVector(0.f, 0.f, OffsetY);
		const auto Offset0 = CharaPos[Index    ].Rotator().RotateVector(Offset);
		const auto Offset1 = CharaPos[Index + 1].Rotator().RotateVector(Offset);

		return FMath::Lerp(
			CharaPos[Index].GetLocation() + Offset0,
			CharaPos[Index + 1].GetLocation() + Offset1,
			Alpha
		);
	}

	/**
	 * Facing calculation
	 *
	 * @param Index  Standing position index
	 * @param Alpha  Interpolation value
	 *
	 * @return Facing
	 */
	FRotator CalcRotator(const int Index, const float Alpha) const
	{
		return FMath::LerpShortestPath(
			CharaPos[Index].Rotator(), CharaPos[Index + 1].Rotator(), Alpha
		);
	}

	/**
	 * Get light direction
	 *
	 * @param Index  Standing position index
	 * @param Alpha  Interpolation value
	 *
	 * @return Light direction
	 */
	FVector CalcLightDirection(const int Index, const float Alpha) const
	{
		auto LerpRot = FMath::LerpShortestPath(
			LightRot[Index], LightRot[Index + 1], Alpha
		);
		auto Rot = CameraRotation + LerpRot + FRotator(0.f, 180.f, 0.f);
		auto Dir = Rot.RotateVector(FVector::ForwardVector) * FVector(1.f, 1.f, -1.f);

//		PrintLog(FString::Printf("Rot R=%.1f, P=%.1f, Y=%.1f,", Rot.Roll, Rot.Pitch, Rot.Yaw));
//		PrintLog(FString::Printf("Dir X=%.1f, Y=%.1f, Z=%.1f,", Dir.X, Dir.Y, Dir.Z));
		return Dir;
	}

}; // class UASCameraSwitcher : UObject
