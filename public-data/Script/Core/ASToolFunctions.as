//*****************************************************************************
//	Debug tool functions
//
//	Namespace abbreviation
//	UGameplayStatics	Gameplay
//*****************************************************************************
import Core.Utils;

namespace UASToolFunctions
{
	/**
	 * Map placement info struct
	 */
	struct FMapEntryInfoStruct
	{
		int				ID	  = 0;
		FString			Name  = "";
		int				Count = 0;
		TArray<FString>	Entry;

		/** Constructor */
		FMapEntryInfoStruct()
		{
			Entry.Reserve(50);
			for(int i = 0 ; i < 50 ; ++ i) Entry.Add("");
		}

		/** CSVFile export*/
		FString toCsv() const
		{
			FString Csv;

			Csv = FString::Printf("%d,\"%s\",%d", ID, Name, Count);
			for(int i = 0 ; i < 50 ; ++ i)
			{
				Csv += FString::Printf(",\"%s\"", Entry[i]);
			}

			return Csv;
		}

	} // struct FMapEntryInfoStruct

	/**
	 * Update enemy placement info
	 *
	 * @param AssetNames  Source asset name list
	 * @param EnemyInfos  Placement info storage destination
	 * @param EnemyID	  EnemyID
	 */
	UFUNCTION(Category = "ASToolFunctions")
	void UpdateEnemyEntry(
		const TArray<FName>& AssetNames,
		TArray<FMapEntryInfoStruct>& EnemyInfos,
		const int EnemyID
	) {
		FMapEntryInfoStruct Info;

		Info.ID   = EnemyID;
		Info.Name = MIADatabase::GetMIAMonsterInfomation(EnemyID).Name.ToString();

		for(const auto AssetName : AssetNames)
		{
			FString Name = AssetName.ToString();
			if(Name.Contains("/Enemies/M"))
			{
				int MapNo = ULibUtilities::Atoi(FText::FromString(Name.Mid(23, 2))) - 1;
				if(Info.Entry[MapNo] != "") Info.Entry[MapNo] += "\n";
				Name = Name.RightChop(46);
				Info.Entry[MapNo] += Name == "" ? "Permanent" : Name;
				++ Info.Count;
			}
		}

		EnemyInfos.Add(Info);
	}

	/**
	 * Enemy placement infoCSVExport to
	 *
	 * @param EnemyInfos  Placement info storage destination
	 */
	UFUNCTION(Category = "ASToolFunctions")
	void ExportEnemyEntryCsv(TArray<FMapEntryInfoStruct>& EnemyInfos)
	{
		TArray<FString> Csv;

		for(const auto Info : EnemyInfos)
		{
			Csv.Add(Info.toCsv());
		}

		ModularCharaSetting::ExportCSVFromLines(
			Csv, FString::Printf("Saved/csv/MapEntryEnemies.csv")
		);

		PrintLog("Finish Export: Saved/csv/MapEntryEnemies.csv");
	}

	/**
	 * List enemies
	 */
	UFUNCTION(Category = "ASToolFunctions")
	void ASListupEnemy()
	{
		TMap<int, FString> List;

		// List spawners
		TArray<AActor> Actors;
		Gameplay::GetAllActorsOfClass(
			AMIASpawnBase::StaticClass(), Actors
		);

		for(const auto& Actor : Actors)
		{
			const auto Spawner = Cast<AMIASpawnBase>(Actor);

			// List enemies
			for(auto& SpawnEnemy : Spawner.SpawnEnemies)
			{
				int EnemyID = AMIAEnemyBase::SubclassToEnemyID(SpawnEnemy);

				const auto Info = MIADatabase::GetMIAMonsterInfomation(EnemyID);

				List.Add(EnemyID, FString::Printf(
					"%d,\"%s\"",
					EnemyID,
					Info.Name.ToString()
				));
			}
		}

		// CSVFile export
		ModularCharaSetting::ExportCSVFromLines(
			TMapToCsv(List),
			FString::Printf("Saved/csv/%s_Enemies.csv", Gameplay::GetCurrentLevelName())
		);
	}

	/**
	 * List fish
	 */
	UFUNCTION(Category = "ASToolFunctions")
	void ASListupFish()
	{
		TMap<int, FString> List;

		// List spawners
		TArray<AActor> Actors;
		Gameplay::GetAllActorsOfClass(
			AMIAFishSpawn::StaticClass(), Actors
		);

		for(const auto& Actor : Actors)
		{
			const auto Spawner = Cast<AMIAFishSpawn>(Actor);

			// List fish
			for(auto& SpawnFish : Spawner.FishSpawnInfos)
			{
				int FishID = AMIAFishBase::SubclassToFishID(SpawnFish.Fish);

				const auto Info = MIADatabase::GetMIAFishInfomation(FishID);

				List.Add(FishID, FString::Printf(
					"%d,\"%s\"",
					FishID,
					Info.Name.ToString()
				));
			}
		}

		// CSVFile export
		ModularCharaSetting::ExportCSVFromLines(
			TMapToCsv(List),
			FString::Printf("Saved/csv/%s_Fishes.csv", Gameplay::GetCurrentLevelName())
		);
	}

	/**
	 * List gimmicks
	 */
	UFUNCTION(Category = "ASToolFunctions")
	void ASGimmickListToCsv(const TArray<FString>& List)
	{
		// CSVFile export
		ModularCharaSetting::ExportCSVFromLines(List, "Saved/csv/Gimmicks.csv");

		PrintLog("Finish Export: Saved/csv/Gimmicks.csv");
	}

	/**
	 * Get map transition depth
	 */
	UFUNCTION(Category = "ASToolFunctions")
	void ASMapPointListToCsv(const int MapNo, TArray<APlayerStart> Object, TArray<FString>& List)
	{
		// Scrapped map
		if(MapNo == 27 || MapNo == 36) return;

		if(List.Num() == 0)
		{
			for(int i = 0 ; i < 50 ; ++ i) List.Add("");
		}

		auto Info = MIADatabase::GetMIAMapInfomation(MapNo);

		for(auto Actor : Object)
		{
			FString Name = Actor.GetName().ToString();
			if(Name.Left(6) != "FromSt") continue;

			const int ToMapNo = ULibUtilities::Atoi(FText::FromString(Name.Mid(6, 2)));
			const int ToSubNo = ULibUtilities::Atoi(FText::FromString(Name.Mid(9, 1)));

			if(ToMapNo == 60 || ToMapNo == MapNo) continue;
			List[ToMapNo - 1] += FString::Printf(
				"%d\t%d\t",
				MapNo * 100 + ToSubNo,
				FMath::RoundToInt(Info.Depth - Actor.GetActorLocation().Z * 0.01f)
			);
		}
	}

	UFUNCTION(Category = "ASToolFunctions")
	void ASMapPointListSaveCsv(TArray<FString>& List)
	{
		// CSVFile export
		ModularCharaSetting::ExportCSVFromLines(List, "Saved/csv/MapPointList.csv");

		PrintLog("Finish Export: Saved/csv/MapPointList.csv");
	}

	/**
	 * TArray<int> object CSV Conversion
	 *
	 * @param List  List
	 *
	 * @return  CSV
	 *
	 */
	UFUNCTION(Category = "ASToolFunctions")
	FString ASTArrayToCsv(const TArray<int>& List)
	{
		FString Csv;
		for(int i = 0 ; i < List.Num() ; ++ i)
		{
			Csv += FString::Printf("%s%d", i == 0 ? "" : ",", List[i]);
		}
		return Csv;
	}

	/**
	 * TMap<int, FString> The list CSV Convert to list
	 *
	 * @param List  List
	 *
	 * @return  CSVList
	 *
	 */
	TArray<FString> TMapToCsv(const TMap<int, FString> List)
	{
		TArray<FString> Csv;

		for(auto& it : List)
		{
			Csv.Add(it.Value);
			PrintLog(it.Value);
		}

		return Csv;
	}

	/**
	 * TMap<FString, int> The list CSV Convert to list
	 *
	 * @param List  List
	 *
	 * @return  CSVList
	 *
	 */
	TArray<FString> TMapToCsv(const TMap<FString, int> List)
	{
		TArray<FString> Csv;

		for(auto& it : List)
		{
			Csv.Add(it.Key + "," + it.Value);
			PrintLog(it.Key + "," + it.Value);
		}

		return Csv;
	}

	UFUNCTION(Category = "ASToolFunctions")
	void MappingAreaInfosToCsv(TArray<FMIAMappingAreaInfo> AreaInfos)
	{
		TArray<FString> Csv;
		Csv.Add("---,MapNo,LeftTop,Direction,RightBottom");

		for(auto& AreaInfo : AreaInfos)
		{
			Csv.Add(FString::Printf(
				"Map%02d,\"%d\",\"(%s)\",\"(%s)\",\"(%s)\"",
				AreaInfo.MapNo, AreaInfo.MapNo,
				AreaInfo.LeftTop.ToString().Replace(" ", ","),
				AreaInfo.Direction.ToString().Replace(" ", ","),
				AreaInfo.RightBottom.ToString().Replace(" ", ",")
			));
		}
		Csv.Add("Map60,\"60\",\"(X=0,Y=0,Z=0)\",\"(X=0,Y=0,Z=0)\",\"(X=0,Y=0,Z=0)\"");
		Csv.Add("Map80,\"80\",\"(X=0,Y=0,Z=0)\",\"(X=0,Y=0,Z=0)\",\"(X=0,Y=0,Z=0)\"");

		ModularCharaSetting::ExportCSVFromLines(
			Csv, FString::Printf("Resource/Database/DT_MappingAreaInfo.csv")
		);
	}

} // namespace UASToolFunctions
