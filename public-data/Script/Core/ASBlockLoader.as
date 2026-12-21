//*****************************************************************************
//	Sync loading
//*****************************************************************************
import Core.Fiber;
import Core.Utils;
//*****************************************************************************
//	Create sync loading class
//*****************************************************************************
UASBlockLoader CreateBlockLoader()
{
	return Cast<UASBlockLoader>(NewObject(
		WorldContext, UASBlockLoader::StaticClass()
	));
}
//*****************************************************************************
//	Sync loading class
//*****************************************************************************
class UASBlockLoader : UObject
{
	//-------------------------------------------------------------------------
	//	variable
	//-------------------------------------------------------------------------
	/** Load complete flag */
	protected bool bLoaded = true;

	/** List of asset names to load */
	protected TArray<FString> Names;

	/** Loaded classes */
	protected TArray<UClass> UClasses;

	//-------------------------------------------------------------------------
	//	function
	//-------------------------------------------------------------------------
	/**
	 * Register asset name
	 *
	 * @param Names  asset name
	 */
	void Add(FString InName)
	{
		Names.Add(InName);
	}

	/**
	 * Sync loading
	 */
	void SyncLoad()
	{
		bLoaded = false;
		TArray<FSoftObjectPath> requests;

		// Loading request
		for(int i = 0 ; i < Names.Num() ; ++ i)
		{
			requests.Add(FSoftObjectPath(FName(Names[i])));
		}
		RequestAsyncLoad(requests, this, n"OnLoaded");

		// Wait for loading
		while(!bLoaded) pause();
	}

	/**
	 * UClassget
	 *
	 * @param Index  Loading index
	 *
	 * @return  UClass
	 */
	UClass GetUClass(const int Index = 0)
	{
		if(Index >= 0 && Index < UClasses.Num())
		{
			return UClasses[Index];
		}
		return nullptr;
	}

	/** Load complete callback */
	UFUNCTION()
	protected void OnLoaded()
	{
		for(int i = 0 ; i < Names.Num() ; ++ i)
		{
			UClasses.Add(Cast<UClass>(FindObject(Names[i])));
		}

		bLoaded = true;
	}

}; // class UASBlockLoader
