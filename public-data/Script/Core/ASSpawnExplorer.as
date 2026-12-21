//*****************************************************************************
//	Foreign Cave Raider spawner
//*****************************************************************************
//*****************************************************************************
//	Foreign Cave Raider spawner class
//*****************************************************************************
class AASSpawnExplorer : AMIASpawnSimple
{
	/** Event number */
	UPROPERTY(BlueprintReadWrite, Category = "MIA|Spawn")
	int EventNo;

	/** Voice playback on encounter */
	UFUNCTION(BlueprintEvent)
	void PlayEncountVoice() {}

	/** Play subjugation voice */
	UFUNCTION(BlueprintEvent)
	void PlaySubjugationVoice() {}

	/** Backpack drop */
	UFUNCTION(BlueprintEvent)
	void DropBackpack() {}

}; // class ASSpawnExplorer : AMIASpawnSimple
