//*****************************************************************************
//	Map22 3rd Layer / Captive pirate ship
//
//	MIA_2_007 "Deep" arc: Best Friend 6
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent22 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_2_007_70Near miss with Riko and Reg
		if(Deep2007_IsActive()) EnableCollisionFromFindTag(n"EvOverlap_D200770", true, EMIACautionEnum::Sub);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_2_007_70Near miss with Riko and Reg
		if(Deep2007_IsActive() && CallEvNo == 200770) OnExecEvent(n"Deep200770_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_2_007_70Near miss with Riko and Reg
		if(SeqNo == 200770) Deep200770_FreePlay();
	}
//*****************************************************************************
//	MIA_2_007 "Deep" arc: Best Friend 6
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_007_70Near miss with Riko and Reg
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Abyss 3rd Layer, somewhere (near the hole that opens onto the Great Fault cliff)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you arrive somewhere on the route required to clear the game,
	//	This event occurs.
	//	-> Reg and Riko descending the cliff side of the Great Fault
	//	 Since it is an event of watching, please trigger it near the hole in the cliff.
	//*************************************************************************
	void Deep200770_Seq()
	{
		SetEvFlag(EEventFlag::DEEP_NEARLY_MISSED);
/*
		Msg(2007116); // [Riko] What's wrong, Reg?
		Msg(2007117); // [Reg] I sensed something nearby.
		Msg(2007118); // [Riko] Maybe it was a neritantan?
		Msg(2007119); // [Reg] I feel like it was a bit bigger. But I don't see anything.
		Msg(2007120); // [Riko] It might be another Cave Raider. But now's not the time to be searching.
		Msg(2007121); // [Reg] ...Got it. We'll keep descending like this.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2007116, 2007121);

		// Play sequence
		Adv.SequenceSetup(FadeOutSpeed: 1.5f);
		Adv.Wait(3.f);	//Show a black screen briefly
		Adv.DirectPlaySequence("SEQ_MIA_2_007_70", 200770);

		// Free play after playing the sequence
	}
	//-------------------------------------------------------------------------
	//	Free play after playing the sequence
	//-------------------------------------------------------------------------
	void Deep200770_FreePlay()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Update event state
		UpdateEvent();

		// Saving causes a fall after load
		Adv.OnEndEvent();
	}

}; // class DeepEvent22
