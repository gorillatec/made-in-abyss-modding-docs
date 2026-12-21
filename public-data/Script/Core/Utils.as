void PrintLog(const FString&in Str, const float InDuration = 10.f)
{
  Log(Str);
  Print(Str, InDuration);
}

// ----------------------------------------------------------------------------------

// ----------------------------------------------------------------------------------
// ----------------------------------------------------------------------------------
// ----------------------------------------------------------------------------------
// ----------------------------------------------------------------------------------

// Pointsthe position group given byNormalGets the minimum of the results projected onto the axis (and also applies an offset that accounts for size).
float GetMinProjection(FVector Normal, const TArray<FVector> &Points, const TArray<float> &Sizes)
{
	float Retval = MAX_flt;

	for (int i = 0; i < Points.Num(); ++i)
	{
		Retval = FMath::Min(Retval, Points[i].DotProduct(Normal) - Sizes[i]);
	}

	return Retval;
}

// Determine the optimal camera position from the target's position, size, and camera direction.
FVector CalcCameraLocationByTargetPoints(const TArray<FVector> &Points, const TArray<float> &Sizes, const FRotator CameraRotation, const float FovXDegrees, const float AspectRatio, const float FovLeftMargin, const float FovRightMargin, const float FovBottomMargin, const float FovTopMargin)
{
	const float HalfFov_X = FMath::DegreesToRadians(FovXDegrees*0.5f);

	const float HalfTanX = FMath::Tan(HalfFov_X);
	const float HalfTanY = HalfTanX / AspectRatio;

	// Support asymmetric safe frames
	// Calculate the safe-frame FOV for up, down, left, and right
	const float HalfFovLeft = FMath::Atan(HalfTanX * (1.0f - FovLeftMargin * 2.0f));
	const float HalfFovRight = FMath::Atan(HalfTanX * (1.0f - FovRightMargin * 2.0f));
	const float HalfFovBottom = FMath::Atan(HalfTanY * (1.0f - FovBottomMargin * 2.0f));
	const float HalfFovTop = FMath::Atan(HalfTanY * (1.0f - FovTopMargin * 2.0f));

	const float HalfFovLeftDeg = FMath::RadiansToDegrees(HalfFovLeft);
	const float HalfFovRightDeg = FMath::RadiansToDegrees(HalfFovRight);
	const float HalfFovBottomDeg = FMath::RadiansToDegrees(HalfFovBottom);
	const float HalfFovTopDeg = FMath::RadiansToDegrees(HalfFovTop);

	// You can simplify the calculation by making the position axes parallel to the camera's.
	// Keep the origin as is and match rotation only
	// Note that the camera position is not the origin.
	TArray<FVector> PointsCS;
	PointsCS.SetNum(Points.Num());

	for (int i = 0; i < Points.Num(); ++i)
	{
		PointsCS[i] = CameraRotation.UnrotateVector(Points[i]);
	}

	// Store the calculation result here
	FVector CameraLocationCS;


	// Constraint by the left and right planes
	float XbyLR;
	float Dydx;
	{
		// In a coordinate system parallel to the camera,XYCan be calculated on the plane
		const FVector LeftBoundNormalCS = FVector::RightVector.RotateAngleAxis(-HalfFovLeftDeg, FVector::UpVector);
		const float LeftBoundPosCS = GetMinProjection(LeftBoundNormalCS, PointsCS, Sizes);

		const FVector RightBoundNormalCS = -FVector::RightVector.RotateAngleAxis(HalfFovRightDeg, FVector::UpVector);
		const float RightBoundPosCS = GetMinProjection(RightBoundNormalCS, PointsCS, Sizes);

		// Solve the simultaneous equations
		// Q is XYIntersection of the left and right planes projected onto the plane
		// dot(Q, LeftBoundNormalCS) = LeftBoundPosCS
		// dot(Q, RightBoundNormalCS) = RightBoundPosCS
		// 
		// Rearranging yields the following equation
		const float QX = (RightBoundNormalCS.Y*LeftBoundPosCS - LeftBoundNormalCS.Y*RightBoundPosCS) / (LeftBoundNormalCS.X*RightBoundNormalCS.Y - LeftBoundNormalCS.Y*RightBoundNormalCS.X);
		const float QY = (LeftBoundPosCS - QX * LeftBoundNormalCS.X) / LeftBoundNormalCS.Y;

		// Temporarily store the solution.
		// Xis a temporary value, and must be compared with the value from the upper and lower face conditions.
		// Yis determined by this.
		// Zcannot be known until the upper and lower face conditions are checked.
		XbyLR = QX;
		CameraLocationCS.Y = QY;

		// XRelative toY's amount of change (to handle safe-frame asymmetry) is saved
		Dydx = HalfTanX * (FovLeftMargin - FovRightMargin);
	}

	// Constraint by the upper and lower faces
	float XbyTB;
	float Dzdx;
	{
		// XZCan be calculated on the plane
		const FVector BottomBoundNormalCS = FVector::UpVector.RotateAngleAxis(-HalfFovBottomDeg, -FVector::RightVector);
		const float BottomBoundPosCS = GetMinProjection(BottomBoundNormalCS, PointsCS, Sizes);

		const FVector TopBoundNormalCS = -FVector::UpVector.RotateAngleAxis(HalfFovTopDeg, -FVector::RightVector);
		const float TopBoundPosCS = GetMinProjection(TopBoundNormalCS, PointsCS, Sizes);

		// Same as for the left and right planes.
		const float QX = (TopBoundNormalCS.Z*BottomBoundPosCS - BottomBoundNormalCS.Z*TopBoundPosCS) / (BottomBoundNormalCS.X*TopBoundNormalCS.Z - BottomBoundNormalCS.Z*TopBoundNormalCS.X);
		const float QZ = (BottomBoundPosCS - QX * BottomBoundNormalCS.X) / BottomBoundNormalCS.Z;

		// Obtained from the left-right and top-bottom conditionsXof them, the smaller one (the one pulled further back) is the desired value.
		XbyTB = QX;
		CameraLocationCS.Z = QZ;

		// XRelative toZ's amount of change (to handle safe-frame asymmetry) is saved
		Dzdx = HalfTanY * (FovBottomMargin - FovTopMargin);
	}

	CameraLocationCS.X = FMath::Min(XbyLR, XbyTB);
	CameraLocationCS.Y += (Dydx * (CameraLocationCS.X - XbyLR));
	CameraLocationCS.Z += (Dzdx * (CameraLocationCS.X - XbyTB));

	// WorldRestore to world coordinates and return
	return CameraRotation.RotateVector(CameraLocationCS);
}
