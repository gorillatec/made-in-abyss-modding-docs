//*****************************************************************************
//	"Hello" arc: Seeker Camp generic conversation
//
//		MIA_1_008_30Conversation with Ozen
//		MIA_1_008_40Conversation with Marulk
//		MIA_1_008_50Riko's upbringing
//		MIA_1_009_10Survival training
//		MIA_1_009_50The truth of the Abyss
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent16_COMMON : HelloEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	protected	UASPreloadActor		TalkOzen;
	protected	UASPreloadActor		TalkMarulk;
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		TalkOzen = Adv.PreloadTalkActor("0040Ozen", "EV", n"EvPos10");

		TalkMarulk = Adv.PreloadTalkActor(
			EvNo < 101010 ? "0180Marulk" : "0181Marulk", "EV", n"EvPos11"
		);
	}
	//*************************************************************************
	//	Setup character for conversation
	//*************************************************************************
	void Common_TalkSetup()
	{
		const int EvNo = GetEventNo();
		//---------------------------------------------------------------------
		//	Marulk
		//---------------------------------------------------------------------
		TalkMarulk.Show();

			 if(EvNo == 100840) TalkMarulk.Teleport(n"EvPos20");
		else if(EvNo >= 100850) TalkMarulk.Teleport(n"EvPos11");
		//---------------------------------------------------------------------
		//	Ozen
		//---------------------------------------------------------------------
		if(EvNo >= 100840) TalkOzen.Teleport(n"EvPos30");
		TalkOzen.Hide(EvNo == 100851 || EvNo == 100910);
		TalkOzen.PlayAnim(10, 0.f);
	}
	//*************************************************************************
	//	Generic character conversation event
	//*************************************************************************
	bool Common_TalkEvent(const int id)
	{
		// Ozen
			 if(id ==  40) OnExecEvent(n"Common_TalkOzen");
		// Marulk
		else if(id == 180) OnExecEvent(n"Common_TalkMarulk");
		else return false;

		return true;
	}
	//*************************************************************************
	//	Ozen conversation
	//*************************************************************************
	void Common_TalkOzen()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Ozen = Ctrl.SpawnActor(40, "0040Ozen");

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, TalkOzen.TargetName);

		// Bind to camera
		Ctrl.BindSwitcher(1, Ozen);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		//---------------------------------------------------------------------
		//	MIA_1_008_40Conversation with Marulk
		//---------------------------------------------------------------------
		if(EvNo < 101010)
		{
			Msg(1008065); // [Unmovable Sovereign Ozen] Go to Marulk and make sure to really give your bodies a good scrub. I can't stand how bad you reek of vomit.
			Msg(1008066); // [Riko] Aaah!
		}
		//---------------------------------------------------------------------
		//	MIA_1_010_10Epilogue
		//---------------------------------------------------------------------
		else
		{
			Ozen.Facial("Idle.Happy_EyeOpen");

			Msg(1009116); // [Unmovable Sovereign Ozen] Have Marulk guide you to the entrance of the 3rd Layer.
		}

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Marulk conversation
	//*************************************************************************
	void Common_TalkMarulk()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk");

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkMarulk.TargetName);

		// Bind to camera
		Ctrl.BindSwitcher(1, Marulk);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		//---------------------------------------------------------------------
		//	MIA_1_008_30Conversation with Ozen
		//---------------------------------------------------------------------
		if(EvNo < 100850)
		{
			Marulk.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

			Msg(1008035); // [Marulk] Welcome to Seeker Camp.
		}
		//---------------------------------------------------------------------
		//	MIA_1_008_50Riko's upbringing
		//---------------------------------------------------------------------
		else if(EvNo < 100910)
		{
			Msg(1008117); // [Marulk] Master says she has something to discuss with Riko and Reg.
			Msg(1008118); // [Marulk] She said she wants you to come to Master's private room.
		}
		//---------------------------------------------------------------------
		//	MIA_1_009_10Survival training
		//---------------------------------------------------------------------
		else if(EvNo < 100950)
		{
			Marulk.Facial("Idle.Happy_EyeOpen");

			Msg(1008315); // [Marulk] This Seeker Camp was built in the hollow of a tree called Great Porta.

			Marulk.PlayAnim(1);

			Msg(1008316); // [Marulk] Even now, little by little, they are widening the inner frame and building additions.
		}
		//---------------------------------------------------------------------
		//	MIA_1_009_50The truth of the Abyss
		//---------------------------------------------------------------------
		else
		{
			Marulk.Facial("Idle.BitterSmile");

			Msg(1009054); // [Marulk] I... when I did survival training, I started crying right away...

			Marulk.Facial("Idle.Sad_Close").PlayAnim(3);

			Msg(1009055); // [Marulk] Any farther out than Seeker Camp and it's super dark...
			Msg(1009056); // [Marulk] Only Master went home partway through... It was really rough.
		}

		Adv.OnEndEvent();
	}

}; // class HelloEvent16_COMMON
