//*****************************************************************************
//	"Deep" arc: Seeker Camp generic conversation
//
//		MIA_3_009 Subquest arc: Trap of the Abyss 1
//		MIA_3_011 Subquest arc: Trap of the Abyss 3
//		MIA_4_021 Character Quest arc: Seeker Camp 3
//		MIA_4_022 Character Quest arc: Seeker Camp 4
//		MIA_4_023 Character Quest arc: Seeker Camp 5
//		MIA_4_024 Character Quest arc: Seeker Camp 6
//		MIA_4_031 Character Quest arc: Laffi 2
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent16_COMMON : DeepEventBase
{
	//*************************************************************************
	//	variable
	//*************************************************************************
	protected	UASPreloadActor		TalkOzen;	// Ozen
	protected	UASPreloadActor		TalkMarulk;	// Marulk

	// MIA_4_031_20Letter contents
	// MIA_4_031_21After the letter contents
	private		UASPreloadActor		TalkHabolg;	// Habo

	// MIA_4_032_20Delivery complete
	// MIA_4_032_21After delivery complete
	protected	UASPreloadActor		TalkYelme;	// Yelme
	protected	UASPreloadActor		TalkZapo;	// Old Man Zapo
	protected	UASPreloadActor		TalkSimred;	// Simred
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Ozen's guest room(EvPos10)
		TalkOzen   = Adv.PreloadTalkActor("0040Ozen", "EV", n"EvPos10");
		// Marulk guest room(EvPos11)
		TalkMarulk = Adv.PreloadTalkActor(EvNo <= 200750 ? "0181Marulk" : "0180Marulk", "EV", n"EvPos11");

		// MIA_4_031_20Letter contents
		// MIA_4_031_21After the letter contents
		if(Chr4031_IsActive(1) || Chr4031_IsActive(2))
		{
			// Habo
			TalkHabolg = Adv.PreloadTalkActor("0100Habolg" , "EV", n"EvPos44");
		}
		// MIA_4_032_20Delivery complete
		// MIA_4_032_21After delivery complete
		else if(Chr4032_IsActive(1) || Chr4032_IsActive(2))
		{
			// Yelme
			TalkYelme  = Adv.PreloadTalkActor("0210Yelme" , "EV", n"EvPos40");
			// Old Man Zapo
			TalkZapo   = Adv.PreloadTalkActor("0200Zapo"  , "EV", n"EvPos41");
			// Simred
			TalkSimred = Adv.PreloadTalkActor("0190Simred", "EV", n"EvPos42");
		}
	}
	//*************************************************************************
	//	Setup character for conversation
	//*************************************************************************
	void Common_TalkSetup()
	{
		const int EvNo = GetEventNo();

		//---------------------------------------------------------------------
		//	Show in all events
		//---------------------------------------------------------------------
		TalkOzen.Show().PlayAnim(10, 0.f).Teleport(n"EvPos10");
		TalkMarulk.Show();
		//---------------------------------------------------------------------
		//	MIA_4_021After Seeker Camp 3 cleared
		//---------------------------------------------------------------------
		if(IsEvCleared(EEventValue::CHR_MONITORING_BASE_3))
		{
			TalkOzen.Teleport(n"EvPos30");
		}
		//---------------------------------------------------------------------
		//	MIA_4_031_20Letter contents
		//---------------------------------------------------------------------
		if(TalkHabolg != nullptr)
		{
			TalkHabolg.Show();
			TalkOzen.Teleport(n"EvPos43");
		}
		//---------------------------------------------------------------------
		//	MIA_4_032_20Delivery complete
		//---------------------------------------------------------------------
		if(TalkYelme != nullptr)
		{
			TalkYelme.Show().PlayAnim(1);
			TalkZapo.Show().PlayAnim(1);
			TalkSimred.Show().PlayAnim(1);
		}
	}
	//*************************************************************************
	//	Generic character conversation event
	//*************************************************************************
	bool Common_TalkEvent(const int id)
	{
		// Ozen
			 if(id ==  40) OnExecEvent(n"Common_TalkOzen");
		// Marulk
		else if(id == 180 || id == 181) OnExecEvent(n"Common_TalkMarulk");
		// none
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
		auto Ozen = Ctrl.SpawnActor( 40, "0040Ozen", true);
		Ozen.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, TalkOzen.TargetName);

		// Bind to camera
		Ctrl.BindSwitcher(1, Ozen);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		//---------------------------------------------------------------------
		//	MIA_3_009"Trap of the Abyss 1"
		//	MIA_4_021After Seeker Camp 3 cleared
		//	MIA_4_022_10Go look for antidote herbs with Marulk
		//
		//	Seeker Camp, Ozen's private room
		//---------------------------------------------------------------------
		if(IsEvCleared(EEventValue::CHR_MONITORING_BASE_3))
		{
// ToDo
			// Note: If the face parts are not to Ozen's liking (not the upturned-eye type)
			if(true)
			{
				Msg(4021052); // [Unmovable Sovereign Ozen] This is my private room.
				Msg(4021053); // [Unmovable Sovereign Ozen] ...Won't you hurry up and get out?
			}
// ToDo
			// Note: If the face parts are to Ozen's liking (upturned-eye type)
			else
			{
				Msg(4021054); // [Unmovable Sovereign Ozen] This is my private room.
				Msg(4021055); // [Unmovable Sovereign Ozen] If you mess with things on your own or get noisy, I'll throw you out.
			}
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
		auto Marulk = Ctrl.SpawnActor(180, EvNo <= 200750 ? "0181Marulk" : "0180Marulk", true);
		Marulk.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkMarulk.TargetName);

		// Bind to camera
		Ctrl.BindSwitcher(1, Marulk);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_3_009 Subquest arc: Trap of the Abyss 1
		//---------------------------------------------------------------------
		if(false)
		{
		}
		//---------------------------------------------------------------------
		//	MIA_4_021Before "Seeker Camp 3" cleared
		//---------------------------------------------------------------------
		else if(!IsEvCleared(EEventValue::CHR_MONITORING_BASE_3))
		{
			Marulk.Facial("Idle.Painful");
			pause(); pause(); Adv.FadeIn();

			Marulk.PlayAnim(2);

			Msg(4021001); // [Marulk] Master... I wonder if she's angry...?
			Msg(4021002); // [Marulk] That I disobeyed Master's orders...
		}
		//---------------------------------------------------------------------
		//	MIA_4_021After Seeker Camp 3 cleared
		//---------------------------------------------------------------------
		else if(!IsEvCleared(EEventValue::CHR_MONITORING_BASE_4))
		{
			Marulk.Facial("Idle.Painful");
			pause(); pause(); Adv.FadeIn();

			Marulk.PlayAnim(3);

			Msg_(4021056);// [Marulk] ......

			Marulk.PlayAnim(0).Facial("Idle.Happy");

			Msg(4021057); // [Marulk] ...Huh? Come on, I'm perfectly fine.

			Marulk.PlayAnim(3).Facial("Idle.Sad");

			Msg(4021058); // [Marulk] Being disciplined is just the usual...
			Msg(4021059); // [Marulk] I'm not... worried... or anything...
		}
		//---------------------------------------------------------------------
		//	MIA_4_023After "Seeker Camp 5" cleared
		//	MIA_4_023_20Battle with the primeval creature in the flower field ended
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Msg(4023045); // [Marulk] The Cave Raider who took the deadly poison looks like they'll get treatment in time.

			Marulk.Facial("Idle.Happy");

			Msg(4023046); // [Marulk] Thank you very much for helping gather the antidote herbs.

			Marulk.Facial("Idle.Normal");

			Msg(4023047); // [Marulk] Huh? Am I all right?

			Marulk.Facial("Idle.BitterSmile");

			Msg(4023048); // [Marulk] Of course. Compared to being strung up naked by Master, something like that is nothing at all.
		}

		Adv.OnEndEvent();
	}

}; // class DeepEvent16_COMMON
