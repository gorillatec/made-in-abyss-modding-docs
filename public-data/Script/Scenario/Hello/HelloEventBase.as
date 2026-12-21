//*****************************************************************************
//	HelloEvent base
//*****************************************************************************
import Scenario.EventBase;

class HelloEventBase : EventBase
{
//*****************************************************************************
//	Check event progress
//*****************************************************************************
	//*************************************************************************
	//	Whether the map travel point is valid
	//*************************************************************************
	bool IsMapPointActive( const int MapNo = 0, const int MapPoint = 0 ) override
	{
		return true;
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEventState() override
	{
		const int EvNo = GetEventNo();

		Log("UpdateEventState Start(" + EvNo + ") ----------------");

		// Initialize event occurrence state
		EventStatus.Initialize();
		// Delete all map cautions
		Adv.RemoveAllCaution();
		//---------------------------------------------------------------------
		//	Abyss
		//---------------------------------------------------------------------
		// MIA_1_002_10Help Nat!
		if(EvNo == 100210)
		{
			if(Adv.PlayMapNo != 2) EventStatus.AddEvent(1, 0, EMIACautionEnum::Main, EvNo);
			// Item "Sun Sphere"5piece
			if(Adv.PlayMapNo == 1 && GetNextMining() == 5)
			{
				// Map04's move point!
				AddAbyssEvent(1, 0, EvNo, EMIACautionEnum::Main, FVector(27.f, 10164.f, 1404.f), 1);
			}
			// Item "Sun Sphere"9piece
			else if(Adv.PlayMapNo == 4 && GetNextMining() == 9)
			{
				// Map02's move point!
				AddAbyssEvent(4, 0, EvNo, EMIACautionEnum::Main, FVector(3812.f, 4987.f, 2296.f), 1);
			}
		}
		// MIA_1_002_20Escape from the Crimson Splitjaw
		else if(EvNo == 100211)
		{
			// To the escape destination from the Crimson Splitjaw!
			AddAbyssEvent(2, 0, EvNo, EMIACautionEnum::Main, FVector(618.f, -260.f, -25.f));
		}
		// MIA_1_002_21Incinerator bombardment
		else if(EvNo == 100221)
		{
			// To the event location!
			AddAbyssEvent(2, 0, EvNo, EMIACautionEnum::Main, FVector(-516.f, -2546.f, -392.f));
		}
		// MIA_1_002_30Encounter with Reg
		else if(EvNo == 100230)
		{
			// To the fallen Reg!
			AddAbyssEvent(2, 20, EvNo, EMIACautionEnum::Main, FVector(-4608.f, -2662.f, -394.f));
		}
		// MIA_1_002_40Carry Reg to the Belchero Orphanage
		else if(EvNo == 100240)
		{
			// To Nat!
			AddAbyssEvent(2, 160, EvNo, EMIACautionEnum::Main, FVector(919.f, 3253.f, 180.f));
		}
		// MIA_1_003_32"Settle 2 quests"
		else if(EvNo == 100332)
		{
			if(Hello100332_IsActive() && Adv.PlayMapNo == 1)
			{
				// Map01's Orth move point!
				AddAbyssEvent(1, 0, EvNo, EMIACautionEnum::Main, FVector(-5598.f - 400.f, 3973.f, 4690.f), 2);
			}
		}
		// MIA_1_004_50Departure
		else if(EvNo == 100450)
		{
			// Map03's move point!
			EventStatus.AddEvent(3, 0, EMIACautionEnum::Main, EvNo);
		}
		// MIA_1_005_10Edge of the Abyss
		else if(EvNo == 100510)
		{
			if(Adv.PlayMapNo == 3)
			{
				// Map08's move point!
				AddAbyssEvent(3, 0, EvNo, EMIACautionEnum::Main, FVector(314.f, 4283.f, -39.f), 4);
			}
			else if(Adv.PlayMapNo == 8)
			{
				// Map07's move point!
				AddAbyssEvent(8, 0, EvNo, EMIACautionEnum::Main, FVector(-7810.f, 5268.f, 8187.f), 5);
			}
		}
		// MIA_1_006_10Shake off the pursuers!
		else if(EvNo == 100610)
		{
			if(Adv.PlayMapNo == 7)
			{
				// Map09's move point!
				AddAbyssEvent(7, 0, EvNo, EMIACautionEnum::Main, FVector(2160.f, 3336.f,-1786.f), 6);
			}
		}
		// MIA_1_006_20Found by the Silkfang
		else if(EvNo == 100620)
		{
			// To the silkfang encounter location!
			AddAbyssEvent(9, 0, EvNo, EMIACautionEnum::Main, FVector(-2049.f, 2303.f, 1372.f));
		}
		else if(EvNo == 100621)
		{
			// To the place to escape from the Silkfang!
			AddAbyssEvent(9, 0, EvNo, EMIACautionEnum::Main, FVector(-1616.f, 230.f, 673.f));
		}
		// MIA_1_006_40Encounter with Black Whistle Hablog
		else if(EvNo == 100640)
		{
			// Map10's move point!
			AddAbyssEvent(9, 0, EvNo, EMIACautionEnum::Main, FVector(-758.f, -4361.f, 73.f), 7);
		}
		// MIA_1_007_10Arrive at the Forest of Temptation
		else if(EvNo == 100710)
		{
			if(Adv.PlayMapNo == 9)
			{
				// Map10's move point!
				AddAbyssEvent(9, 0, EvNo, EMIACautionEnum::Main, FVector(-758.f, -4361.f, 73.f), 7);
			}
		}
		// MIA_1_007_20Run from the Corpse-weeper!
		else if(EvNo == 100720)
		{
			if(Adv.PlayMapNo == 10)
			{
				// Map11's move point!
				AddAbyssEvent(10, 0, EvNo, EMIACautionEnum::Main, FVector(-30.f, -7614.f, -33.f), 8);
			}
			else if(Adv.PlayMapNo == 11)
			{
				// To the Corpse-Weeper encounter location!
				AddAbyssEvent(11, 0, EvNo, EMIACautionEnum::Main, FVector(231.f, 601.f, -57.f));
			}
		}
		// MIA_1_008_00Arrive at the Inverted Forest
		else if(EvNo == 100800)
		{
			if(Adv.PlayMapNo == 11)
			{
				// Map12's move point!
				AddAbyssEvent(11, 0, EvNo, EMIACautionEnum::Main, FVector(-68.f, -5379.f, -2000.f), 9);
			}
		}
		// MIA_1_008_10On the way through the Inverted Forest
		else if(EvNo == 100810)
		{
			if(Adv.PlayMapNo == 12)
			{
				// Map13's move point!
				AddAbyssEvent(12, 0, EvNo, EMIACautionEnum::Main, FVector(-1380.f, 14283.f, -221.f), 10);
			}
			else if(Adv.PlayMapNo == 13)
			{
				// Map15's move point!
				AddAbyssEvent(13, 0, EvNo, EMIACautionEnum::Main, FVector(1618.f, 16104.f, 473.f), 11);
			}
			else if(Adv.PlayMapNo == 15)
			{
				// To the event location!
				AddAbyssEvent(15, 0, EvNo, EMIACautionEnum::Main, FVector(-359.f, -3283.f, -4257.f));
			}
		}
		// MIA_1_008_20Unmovable Sovereign
		else if(EvNo == 100820)
		{
			// To Seeker Camp!
			AddAbyssEvent(15, 0, EvNo, EMIACautionEnum::Main, FVector(-1653.f, 3903.f, -3494.f), 11);
		}
		// MIA_1_009_10Survival training
		else if(EvNo == 100910)
		{
			if(Adv.PlayMapNo == 15 || Adv.PlayMapNo == 16)
			{
				// Map18's move point!
				AddAbyssEvent(15, 0, EvNo, EMIACautionEnum::Main, FVector(-2976.f, 10361.f, -3701.f), 12);
			}
			else if(Adv.PlayMapNo == 18)
			{
				// To Ozen!
				AddAbyssEvent(18, 0, EvNo, EMIACautionEnum::Main, FVector(-439.f, 10833.f, 1032.f), 12);
			}
		}
		//---------------------------------------------------------------------
		//	Orphanage
		//---------------------------------------------------------------------
		// --- Main(Jiruo)
		if(false
			// MIA_1_001_20Belchero Orphanage, classroom, daytime (part 2)
			|| EvNo == 100120
			// MIA_1_001_30Let's bring back 10 Relics
			|| EvNo == 100130
			// MIA_1_002_42Report to Jiruo
			|| EvNo == 100242
			// MIA_1_003_31Accept 2 quests
			|| EvNo == 100331
			// MIA_1_004_20Let's ask Jiruo about Lyza
			|| EvNo == 100420
		) {
			EventStatus.AddEvent(80, 140, EMIACautionEnum::Main, EvNo, 1);
		}
		// MIA_1_003_32"Settle 2 quests"
		else if(EvNo == 100332)
		{
			if(Hello100332_IsActive())
			{
				EventStatus.AddEvent(80, 140, EMIACautionEnum::Main, 100332, 1);
			}
			else
			{
				// Map01to!
				EventStatus.AddEvent(1, 0, EMIACautionEnum::Main, 100332);
			}
		}
		// --- Main(Reg)
		if(false
			// MIA_1_003_10Let's examine Reg
			|| EvNo == 100310
			// MIA_1_003_30Supreme Treasure of the Abyss
			|| EvNo == 100330
			// MIA_1_004_40"Reg decides to descend into the Abyss"
			|| EvNo == 100440
		) {
			EventStatus.AddEvent(
				80,
				EvNo == 100310 ? 21 : EvNo == 100330 ? 20 : 22,
				EMIACautionEnum::Main, EvNo, 2
			);
		}
		//---------------------------------------------------------------------
		//	Orth
		//---------------------------------------------------------------------
		if(false
			// MIA_1_004_10Black Whistle Habo's triumphant return
			|| EvNo == 100410
			// MIA_1_004_30"View Lyza's sealed letter"
			|| EvNo == 100430
			// MIA_1_004_50Departure
			|| EvNo == 100450
		) {
			EventStatus.AddEvent(60, 0, EMIACautionEnum::Main, EvNo);
		}
		//---------------------------------------------------------------------
		//	Seeker Camp
		//---------------------------------------------------------------------
		// --- Main(Ozen)
		if(false
			// MIA_1_008_30Conversation with Ozen
			|| EvNo == 100830
			// MIA_1_008_50Riko's upbringing
			|| EvNo == 100850
			// MIA_1_009_50The truth of the Abyss
			|| EvNo == 100950
		) {
			EventStatus.AddEvent(16, 40, EMIACautionEnum::Main, EvNo, EvNo == 100830 ? 1 : 3);
		}
		// --- Main(Marulk)
		if(false
			// MIA_1_008_40Conversation with Marulk
			|| EvNo == 100840
			// MIA_1_010_10Epilogue
			|| EvNo == 101010
		) {
			EventStatus.AddEvent(16, 180, EMIACautionEnum::Main, EvNo, EvNo == 100840 ? 2 : 1);
		}

		// Dump event state
		EventStatus.DebugDump("Update");

		Log("UpdateEventState End(" + EvNo + ") ----------------");
	}
	//*************************************************************************
	//	MIA_1_003_32"Settle 2 quests"
	//*************************************************************************
	bool Hello100332_IsActive()
	{
		return (true
			// MIA_1_003_32"Settle 2 quests"
			&& GetEventNo() == 100332
			// Quest clear? Defeat Man-toyer
			&& Adv.CanClearQuest(2)
			// Quest clear? Eternal Fortunes
			&& Adv.CanClearQuest(3)
		);
	}
	//*************************************************************************
	//	Get the next Sun Stone mining point
	//*************************************************************************
	int GetNextMining()
	{
		for(int i = 0 ; i < 10 ; ++ i)
		{
			if(!BitGetEvVal(EEventValue::HELLO_MINING, i)) return i;
		}
		return -1;
	}
	//*************************************************************************
	//	Mark the Sun Stone mining point as mined
	//*************************************************************************
	void SetMined(const AActor Actor)
	{
		// Actor Tagget the index from
		if(Actor.Tags.Num() > 0)
		{
			const FString TagName = Actor.Tags[Actor.Tags.Num() - 1].ToString();
			if(TagName.Mid(0, 5) == "Index")
			{
				int Index = ULibUtilities::Atoi(FText::FromString(TagName.RightChop(5))) - 1;

				BitSetEvVal(EEventValue::HELLO_MINING, Index);
			}
		}
	}

}; // class HelloEventBase
