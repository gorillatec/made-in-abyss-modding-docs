//*****************************************************************************
//	Event preset camera class
//*****************************************************************************
import Core.Utils;

class AASEventPresetCamera : ACineCameraActor
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Camera index */
	UPROPERTY( EditDefaultsOnly, Category="MIA|Event" )
	int Index;

	/** Event picture display distance */
	UPROPERTY( EditDefaultsOnly, Category="MIA|Event" )
	float PictureLength = 300;

	/** Character standing position(front left) */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UArrowComponent ArrowPosFL;

	/** Character standing position(front right) */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UArrowComponent ArrowPosFR;

	/** Character standing position(back left) */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UArrowComponent ArrowPosBL;

	/** Character standing position(back right) */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UArrowComponent ArrowPosBR;

	/** Character light(front left) */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UArrowComponent LightDirFL;

	/** Character light(Front center) */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UArrowComponent LightDirFC;

	/** Character light(front right) */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UArrowComponent LightDirFR;

	/** Character light(back left) */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UArrowComponent LightDirBL;

	/** Character light(Back center) */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UArrowComponent LightDirBC;

	/** Character light(back right) */
	UPROPERTY(DefaultComponent, Attach = RootComponent)
	UArrowComponent LightDirBR;

	/** Camera shake */
	UFUNCTION(BlueprintEvent)
	void Shake(const int ShakeNo) {}

	/** Actorof standing position */
	TArray<FTransform> CharaPos;

	/** Character light direction */
	TArray<FRotator> LightRot;

	//-------------------------------------------------------------------------
	//	function
	//-------------------------------------------------------------------------
	/** BeginPlay */
	UFUNCTION(BlueprintOverride)
	void BeginPlay()
	{
		// TickStop
		SetActorTickEnabled(false);
		auto Comp = GetComponentByClass(UCameraComponent::StaticClass());
		if(Comp != nullptr) Comp.SetComponentTickEnabled(false);
	}

}; // class AASEventPresetCamera
