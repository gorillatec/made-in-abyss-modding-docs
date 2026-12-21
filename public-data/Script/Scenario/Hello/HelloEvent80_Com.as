//*****************************************************************************
//	"Hello" arc: Orphanage generic dialogue
//
//		MIA_1_001_20Belchero Orphanage, classroom, daytime (part 2)
//		MIA_1_001_30Let's bring back 10 Relics
//		MIA_1_002_10Help Nat!
//		MIA_1_002_41Carry Reg to the Belchero Orphanage
//		MIA_1_002_42Report to Jiruo
//		MIA_1_003_20Fool Jiruo!
//		MIA_1_003_30Supreme Treasure of the Abyss
//		MIA_1_003_31Accept 2 quests
//		MIA_1_003_32"Settle 2 quests"
//		MIA_1_004_10Black Whistle Habo's triumphant return
//		MIA_1_004_20Let's ask Jiruo about Lyza
//		MIA_1_004_30"View Lyza's sealed letter"
//		MIA_1_004_40"Reg decides to descend into the Abyss"
//		MIA_1_004_50Departure
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent80_COMMON : HelloEventBase
{
	//*************************************************************************
	//	variable
	//*************************************************************************
	// Indoors(daytime)of character brightness scale
	protected	float RoomDayTimeScale = 0.30f;
	// Indoors(daytime)Character brightness scale for dark places
	protected	float RoomDayTimeScale_Dark = 0.18f;
	// Indoors(night)of character brightness scale
	protected	float RoomNightScale = 0.20f;

	protected	UASPreloadActor		TalkJiruo;
	protected	UASPreloadActor		TalkNat;
	protected	UASPreloadActor		TalkShiggy;
	protected	UASPreloadActor		TalkKiyui;
	protected	UASPreloadActor		TalkBelchero;
	protected	UASPreloadActor		TalkRegSit;
	protected	UASPreloadActor		TalkReg20;
	protected	UASPreloadActor		TalkReg22;
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		TalkJiruo    = Adv.PreloadTalkActor("0140Jiruo"   , "EV", n"EvPos01");
		TalkNat      = Adv.PreloadTalkActor("0161Nat"     , "EV", n"EvPos05");
		TalkShiggy   = Adv.PreloadTalkActor("0151Shiggy"  , "EV", n"EvPos06");
		TalkKiyui    = Adv.PreloadTalkActor("0170Kiyui"   , "EV", n"EvPos50");
		TalkBelchero = Adv.PreloadTalkActor("0130Belchero", "EV", n"EvPos40");

		// MIA_1_002_41Carry Reg to the Belchero Orphanage
		// MIA_1_002_42Report to Jiruo
		// MIA_1_003_10Let's examine Reg
		if(EvNo >= 100241 && EvNo <= 100310)
		{
			TalkRegSit = Adv.PreloadTalkActor("0020Reg", "Sit", n"EvPos21", false);
		}

		// MIA_1_002_41Carry Reg to the Belchero Orphanage
		// MIA_1_002_42Report to Jiruo
		// MIA_1_003_10Let's examine Reg
		// MIA_1_003_20Fool Jiruo!
		// MIA_1_003_30Supreme Treasure of the Abyss
		if(EvNo >= 100241 && EvNo <= 100330)
		{
			// Reg(cloak)
			TalkReg20 = Adv.PreloadTalkActor("0020Reg", "EV", n"EvPos20");
		}

		// MIA_1_002_41Carry Reg to the Belchero Orphanage
		// MIA_1_002_42Report to Jiruo
		// MIA_1_003_10Let's examine Reg
		// MIA_1_003_20Fool Jiruo!
		// MIA_1_003_30Supreme Treasure of the Abyss
		// MIA_1_003_31Accept 2 quests
		// MIA_1_003_32"Settle 2 quests"
		// MIA_1_004_10Black Whistle Habo's triumphant return
		// MIA_1_004_20Let's ask Jiruo about Lyza
		// MIA_1_004_30"View Lyza's sealed letter"
		// MIA_1_004_40"Reg decides to descend into the Abyss"
		// MIA_1_004_50Departure
		if(EvNo >= 100241)
		{
			// Reg(orphanage clothes)
			TalkReg22 = Adv.PreloadTalkActor("0022Reg", "EV", n"EvPos20");
		}
	}
	//*************************************************************************
	//	Setup character for conversation
	//*************************************************************************
	void Common_TalkSetup()
	{
		const int EvNo = GetEventNo();

		// Hide all characters
		Adv.HideAllTalkActor(true);
		//---------------------------------------------------------------------
		//	Show in all events
		//---------------------------------------------------------------------
		TalkJiruo.Show();
		TalkShiggy.Show();
		TalkNat.Show();
		//---------------------------------------------------------------------
		//	Belchero
		//---------------------------------------------------------------------
		// Classroom first, then the director's office
		TalkBelchero.Teleport(EvNo < 100241 ? n"EvPos02" : n"EvPos40");
		TalkBelchero.Show().PlayAnim(20, 0.f);
		//---------------------------------------------------------------------
		//	Kiyui
		//---------------------------------------------------------------------
		if(EvNo >= 100130)
		{
			TalkKiyui.Teleport(n"EvPos50").Show();

			if(EvNo < 100440)
			{
				TalkKiyui.PlayAnim(30, 0.f);
			}
			else
			{
				// Sleeping
				TalkKiyui.Facial("Idle.Sleep").PlayAnim(37, 0.f).NoLook();
			}
		}
		//---------------------------------------------------------------------
		//	Shiggy, Nat
		//---------------------------------------------------------------------
		if(EvNo >= 100241)
		{
			// Kiyui's room
			if(EvNo <= 100440)
			{
				TalkShiggy.Teleport(n"EvPos51");
				TalkNat.Teleport(n"EvPos52");
			}
			// Riko's room
			else
			{
				TalkShiggy.Teleport(n"EvPos23");
				TalkNat.Teleport(n"EvPos22");
			}
		}
		//---------------------------------------------------------------------
		//	Reg(cloak)
		//
		//	MIA_1_003_20Fool Jiruo!
		//	MIA_1_003_30Supreme Treasure of the Abyss
		//---------------------------------------------------------------------
		if(EvNo >= 100320 && EvNo <= 100330)
		{
			TalkReg20.Show().PlayAnim(0, 0.f);
		}
		//---------------------------------------------------------------------
		//	Reg(orphanage clothes)
		//
		//	MIA_1_003_31Accept 2 quests
		//	MIA_1_003_32"Settle 2 quests"
		//	MIA_1_004_10Black Whistle Habo's triumphant return
		//	MIA_1_004_20Let's ask Jiruo about Lyza
		//	MIA_1_004_30"View Lyza's sealed letter"
		//	MIA_1_004_40"Reg decides to descend into the Abyss"
		//	MIA_1_004_50Departure
		//---------------------------------------------------------------------
		if(EvNo >= 100331)
		{
			TalkReg22.Show();

			TalkReg22.Teleport(EvNo != 100430 ? n"EvPos20" : n"EvPos06");
		}
		//---------------------------------------------------------------------
		//	Fix request
		//
		//	MIA_1_002_42Report to Jiruo
		//	MIA_1_003_20Fool Jiruo!
		//---------------------------------------------------------------------
		if(EvNo >= 100242 && EvNo < 100320)
		{
			TalkShiggy.Teleport(n"EvPos04");
			TalkNat   .Teleport(n"EvPos14");
			TalkKiyui .Teleport(n"EvPos15").PlayAnim(0, 0.f);
		}
		else if(EvNo == 100330)
		{
			TalkShiggy.Teleport(n"EvPos28");
			TalkNat   .Teleport(n"EvPos27");
			TalkKiyui .Teleport(n"EvPos29").PlayAnim(30, 0.f);
		}
		else if(EvNo == 100331 && !Adv.HasOrderQuest(2))
		{
			TalkReg22.Teleport(n"EvPos53");
		}
	}
	//*************************************************************************
	//	Generic character conversation event
	//*************************************************************************
	bool Common_TalkEvent(const int id)
	{
		// Jiruo
			 if(id == 140) OnExecEvent(n"Common_TalkJiruo");
		// Nat
		else if(id == 161) OnExecEvent(n"Common_TalkNat");
		// Shiggy
		else if(id == 151) OnExecEvent(n"Common_TalkShiggy");
		// Kiyui
		else if(id == 170) OnExecEvent(n"Common_TalkKiyui");
		// Belchero
		else if(id == 130) OnExecEvent(n"Common_TalkBelchero");
		// Reg(cloak)
		else if(id ==  20) OnExecEvent(n"Common_TalkReg20");
		// Reg(orphanage clothes)
		else if(id ==  22) OnExecEvent(n"Common_TalkReg22");
		// none
		else return false;

		return true;
	}
	//*************************************************************************
	//	Jiruo conversation
	//*************************************************************************
	void Common_TalkJiruo()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Jiruo = Ctrl.SpawnActor(140, "0140Jiruo");

		// Wait for loading
		Ctrl.WaitLoading();

		// Set brightness scale according to Abyss time
		SetLightScaleToAbyssTime(Ctrl);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvPos01");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_1_002_10Help Nat!
		//---------------------------------------------------------------------
		if(EvNo < 100241)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1001137); // [Jiruo] What's wrong? Hurry and go cave raiding.
		}
		//---------------------------------------------------------------------
		//	MIA_1_002_41Carry Reg to the Belchero Orphanage
		//---------------------------------------------------------------------
		else if(EvNo < 100330)
		{
			pause(); pause(); Adv.FadeIn();

// The following lines are MIA_1_002_42To "Report to Jiruo"
//			Msg(1002109); // [Jiruo] You seem to have returned safely. How were the results of the cave raid?
//			Msg(1002110); // [Riko] Umm...about that...

			Msg(1001117); // [Jiruo] Yes, Riko. What is it?
		}
		//---------------------------------------------------------------------
		//	MIA_1_003_30Supreme Treasure of the Abyss
		//	MIA_1_003_31Accept 2 quests
		//	MIA_1_003_32"Settle 2 quests"
		//---------------------------------------------------------------------
		else if(EvNo < 100410)
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.Facial("Idle.Angry").PlayAnim(7);

			Msg(1003094); // [Jiruo] ...You hear me? Do anything else, and I'll make it five essays of deep reflection.
			Msg(1003095); // [Riko] Ahh!
		}
		//---------------------------------------------------------------------
		//	MIA_1_004_10Black Whistle Habo's triumphant return
		//---------------------------------------------------------------------
		else if(EvNo < 100430)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1003170); // [Jiruo] What happened, Riko?
			Msg(1003171); // [Jiruo] Weren't you going to the Grand Pier?
		}
		//---------------------------------------------------------------------
		//	MIA_1_004_30"View Lyza's sealed letter"
		//	MIA_1_004_40"Reg decides to descend into the Abyss"
		//	MIA_1_004_50Departure
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.Facial("Idle.Sad").PlayAnim(7);

			Msg(1004114); // [Jiruo] Riko has the motivation, but that alone won't get her anywhere.
			Msg(1004115); // [Jiruo] Even now, the bedwetting won't go away either.
		}

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Nat conversation
	//*************************************************************************
	void Common_TalkNat()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Nat = Ctrl.SpawnActor(160, "0161Nat");

		// Wait for loading
		Ctrl.WaitLoading();

		// Set brightness scale according to Abyss time
		SetLightScaleToAbyssTime(Ctrl);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkNat.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Nat);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_1_001_20Belchero Orphanage, classroom, daytime (part 2)
		//---------------------------------------------------------------------
		if(EvNo < 100130)
		{
			pause(); pause(); Adv.FadeIn();

			Nat.Facial("Idle.Angry").PlayAnim(4, 0.5f, false);

			Msg(1001049); // [Nat] Sorry, Riko. I thank you for your noble sacrifice!
			Msg(1001050); // [Riko] Boooo!
		}
		//---------------------------------------------------------------------
		//	MIA_1_001_30Let's bring back 10 Relics
		//	MIA_1_002_10Help Nat!
		//---------------------------------------------------------------------
		else if(EvNo < 100241)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1001105); // [Nat] This cave raiding still doesn't seem to be solo.
			Msg(1001106); // [Nat] Somewhere around 130 meters deep?
		}
		//---------------------------------------------------------------------
		//	MIA_1_002_41Carry Reg to the Belchero Orphanage
		//	MIA_1_002_42Report to Jiruo
		//---------------------------------------------------------------------
		else if(EvNo < 100330)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1002111); // [Nat] Riko, what are you going to do with that robot?
			Msg(1002112); // [Riko] First, I'll look into it a little. Then I'll call Shiggy too, and we'll all think about what to do.
		}
		//---------------------------------------------------------------------
		//	MIA_1_003_30Supreme Treasure of the Abyss
		//---------------------------------------------------------------------
		else if(EvNo < 100331)
		{
			pause(); pause(); Adv.FadeIn();

			Nat.Facial("Idle.Happy").PlayAnim(2);

			Msg(1003096); // [Nat] Nice work, Riko. The Leader hasn't found out about that robot.
		}
		//---------------------------------------------------------------------
		//	MIA_1_003_31Accept 2 quests
		//	MIA_1_003_32"Settle 2 quests"
		//	MIA_1_004_10Black Whistle Habo's triumphant return
		//	MIA_1_004_20Let's ask Jiruo about Lyza
		//	MIA_1_004_30"View Lyza's sealed letter"
		//---------------------------------------------------------------------
		else if(EvNo < 100440)
		{
			pause(); pause(); Adv.FadeIn();

			Nat.PlayAnim(7);

			Msg(1003172); // [Nat] Remember when Riko checked Reg's butt with a measuring rod and it broke off inside?
			Msg(1003173); // [Nat] I wonder if that thing is still left inside Reg?
			Msg(1003174); // [Riko] I was able to get it out later.
		}
		//---------------------------------------------------------------------
		//	MIA_1_004_40"Reg decides to descend into the Abyss"
		//	MIA_1_004_50Departure
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Nat.Facial("Idle.Angry").PlayAnim(2);

			Msg(1004173); // [Nat] I'm really against it, you know. I mean, she's still a Red Whistle... and only 12 years old...

			Nat.PlayAnim(3);

			Msg(1004174); // [Nat] But you're already set on your decision.
		}

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Shiggy conversation
	//*************************************************************************
	void Common_TalkShiggy()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy");

		// Wait for loading
		Ctrl.WaitLoading();

		// Set brightness scale according to Abyss time
		SetLightScaleToAbyssTime(Ctrl);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkShiggy.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Shiggy);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_1_001_20Belchero Orphanage, classroom, daytime (part 2)
		//---------------------------------------------------------------------
		if(EvNo < 100130)
		{
			pause(); pause(); Adv.FadeIn();

			Shiggy.Facial("Idle.Sleep").PlayAnim(5, 0.5f, false);

			Msg(1001051); // [Shiggy] Sorry, Riko. It's our fault too. If we have to, we'll get strung up naked with you...
			Msg_(1001052);// [Riko] ......
			Msg(1001053); // [Riko] Nooo! Don't dig up a maiden's trauma!!!
		}
		//---------------------------------------------------------------------
		//	MIA_1_001_30Let's bring back 10 Relics
		//	MIA_1_002_10Help Nat!
		//---------------------------------------------------------------------
		else if(EvNo < 100241)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1001107); // [Shiggy] Where am I? Around the windmill ruins, maybe about 200 meters deep.
		}
		//---------------------------------------------------------------------
		//	MIA_1_002_41Carry Reg to the Belchero Orphanage
		//	MIA_1_002_42Report to Jiruo
		//---------------------------------------------------------------------
		else if(EvNo < 100330)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1002113); // [Shiggy] How did the cave raiding go, Riko?
			Msg(1002114); // [Riko] About that, I have something to discuss with you, Shiggy.

			Shiggy.PlayAnim(3, 0.5f, true).Facial("Idle.Sleep");

			Msg(1002115); // [Shiggy] A consultation...? Another hassle, I suppose...
		}
		//---------------------------------------------------------------------
		//	MIA_1_003_30Supreme Treasure of the Abyss
		//---------------------------------------------------------------------
		else if(EvNo < 100331)
		{
			pause(); pause(); Adv.FadeIn();

			Shiggy.Facial("Idle.Normal").PlayAnim(8);

			Msg(1003097); // [Shiggy] I've never seen or heard of a Relic like that robot.
		}
		//---------------------------------------------------------------------
		//	MIA_1_003_31Accept 2 quests
		//	MIA_1_003_32"Settle 2 quests"
		//	MIA_1_004_10Black Whistle Habo's triumphant return
		//	MIA_1_004_20Let's ask Jiruo about Lyza
		//	MIA_1_004_30"View Lyza's sealed letter"
		//---------------------------------------------------------------------
		else if(EvNo < 100440)
		{
			pause(); pause(); Adv.FadeIn();

			Shiggy.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

			Msg(1003175); // [Shiggy] But Reg is amazing. He doesn't take the Curse of the Abyss at all.
			Msg(1003176); // [Shiggy] As a Cave Raider, that's incredible talent.
		}
		//---------------------------------------------------------------------
		//	MIA_1_004_40"Reg decides to descend into the Abyss"
		//---------------------------------------------------------------------
		else if(EvNo < 100450)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1004175); // [Shiggy] What's wrong? Hurry up and go see Reg.
			Msg_(1004176); // [Shiggy] (Maybe... Reg will try to stop Riko.)
		}
		//---------------------------------------------------------------------
		//	MIA_1_004_50Departure
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1004233); // [Shiggy] Even if Reg is with you, the Abyss is no easy place. Please be very careful.
		}

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Kiyui conversation
	//*************************************************************************
	void Common_TalkKiyui()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Kiyui = Ctrl.SpawnActor(170, "0170Kiyui");

		// Wait for loading
		Ctrl.WaitLoading();

		// Set brightness scale according to Abyss time
		SetLightScaleToAbyssTime(Ctrl);

		// Create switcher
		Ctrl.CreateSwitcher(1, 60, TalkKiyui.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Kiyui);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_1_001_30Let's bring back 10 Relics
		//	MIA_1_002_10Help Nat!
		//---------------------------------------------------------------------
		if(EvNo < 100241)
		{
			Kiyui.Facial("Idle.Sad").PlayAnim(31,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(1001111); // [Kiyui] Riko cave raiding. Lucky!
			Msg(1001112); // [Riko] You'll get bigger and bigger, Kiyui. Soon, you'll be able to go cave raiding. For now, please watch our home.

			Kiyui.Facial("Idle.Happy_EyeOpen").PlayAnim(34);

			Msg(1001113); // [Kiyui] Yeah
		}
		//---------------------------------------------------------------------
		//	MIA_1_002_41Carry Reg to the Belchero Orphanage
		//	MIA_1_002_42Report to Jiruo
		//---------------------------------------------------------------------
		else if(EvNo < 100330)
		{
			Kiyui.PlayAnim(31,0.f, true);
			pause(); pause(); Adv.FadeIn();

			Msg(1002116); // [Kiyui] Welcome back, Riko
			Msg(1002117); // [Riko] Later, there's something I want Kiyui to help with too.

			Kiyui.PlayAnim(34, 0.5f, false);

			Msg(1002118); // [Kiyui] Okay.
		}
		//---------------------------------------------------------------------
		//	MIA_1_003_30Supreme Treasure of the Abyss
		//---------------------------------------------------------------------
		else if(EvNo < 100331)
		{
			Kiyui.Facial("Idle.Normal").PlayAnim(36,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(1003098); // [Kiyui] Riko, are you okay?
		}
		//---------------------------------------------------------------------
		//	MIA_1_003_31Accept 2 quests
		//	MIA_1_003_32"Settle 2 quests"
		//	MIA_1_004_10Black Whistle Habo's triumphant return
		//	MIA_1_004_20Let's ask Jiruo about Lyza
		//	MIA_1_004_30"View Lyza's sealed letter"
		//---------------------------------------------------------------------
		else if(EvNo < 100440)
		{
			Kiyui.Facial("Idle.Sad").PlayAnim(32,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(1003177); // [Kiyui] I want to go cave raiding soon too.
		}
		//---------------------------------------------------------------------
		//	MIA_1_004_40"Reg decides to descend into the Abyss"
		//	MIA_1_004_50Departure
		//---------------------------------------------------------------------
		else
		{
			Kiyui.Facial("Idle.Sleep").PlayAnim(37, 0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(1004177); // [Kiyui] Mumble mumble... I'm sleepy.
		}

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Belchero conversation
	//*************************************************************************
	void Common_TalkBelchero()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Belchero = Ctrl.SpawnActor(130, "0130Belchero");
		Belchero.PlayAnimNo = 20;

		// Wait for loading
		Ctrl.WaitLoading();

		// Set brightness scale according to Abyss time
		SetLightScaleToAbyssTime(Ctrl);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkBelchero.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Belchero);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_1_001_30Let's bring back 10 Relics
		//	MIA_1_002_41Carry Reg to the Belchero Orphanage
		//	MIA_1_002_42Report to Jiruo
		//---------------------------------------------------------------------
		if(EvNo < 100330)
		{
			pause(); pause(); Adv.FadeIn();

//			Belchero.Facial("Idle.Angry").PlayAnim(2);
			Belchero.Facial("Idle.Angry");

			Msg(1001108); // [Belchero] ...Listen. Swiping Relics is strictly forbidden.
			Msg(1001109); // [Belchero] Next time, being strung up naked won't be enough. Keep that in mind.
			Msg(1001110); // [Riko] Y-Yes!
		}
		//---------------------------------------------------------------------
		//	MIA_1_003_30Supreme Treasure of the Abyss
		//---------------------------------------------------------------------
		else if(EvNo < 100331)
		{
			pause(); pause(); Adv.FadeIn();

//			Belchero.Facial("Idle.Normal").PlayAnim(2);
			Belchero.Facial("Idle.Normal");

			Msg(1003099); // [Belchero] ...Listen. Running this orphanage isn't that easy, either.
			Msg(1003100); // [Belchero] Everything depends on the results of your cave raiding. Earn well, and bring back Relics.
		}
		//---------------------------------------------------------------------
		//	MIA_1_003_31Accept 2 quests
		//	MIA_1_003_32"Settle 2 quests"
		//	MIA_1_004_10Black Whistle Habo's triumphant return
		//	MIA_1_004_20Let's ask Jiruo about Lyza
		//	MIA_1_004_30"View Lyza's sealed letter"
		//	MIA_1_004_40"Reg decides to descend into the Abyss"
		//	MIA_1_004_50Departure
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

//			Belchero.PlayAnim(2);

			Msg(1003178); // [Belchero] Listen. Make sure you earn well.
			Msg(1003179); // [Belchero] Find Relics that sell high, and contribute to our orphanage.
		}

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Reg conversation(cloak)
	//*************************************************************************
	void Common_TalkReg20()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Reg = Ctrl.SpawnActor(20, "0020Reg");

		// Wait for loading
		Ctrl.WaitLoading();

		// Set brightness scale according to Abyss time
		SetLightScaleToAbyssTime(Ctrl);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam21_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Reg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_1_003_20Fool Jiruo!
		//---------------------------------------------------------------------
		{
			pause(); pause(); Adv.FadeIn();

			Reg.Facial("Idle.Sad");

			Msg(1003063); // [Riko] Listen, robot boy! Stay hidden well. Okay?
			Msg(1003064); // [Robot Boy] But just where am I supposed to hide?
		}

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Reg conversation(orphanage clothes)
	//*************************************************************************
	void Common_TalkReg22()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Reg = Ctrl.SpawnActor(20, "0022Reg");

		// Wait for loading
		Ctrl.WaitLoading();

		// Set brightness scale according to Abyss time
		SetLightScaleToAbyssTime(Ctrl);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10,
			TalkReg22.TargetName == n"EvPos20" ? n"EvCam21_C1" : TalkReg22.GetCameraName()
		);

		// Bind to camera
		Ctrl.BindSwitcher(1, Reg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_1_003_31Accept 2 quests
		//	MIA_1_003_32"Settle 2 quests"
		//---------------------------------------------------------------------
		if(EvNo < 100410)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1005001); // [Reg] What happened, Riko.
		}
		//---------------------------------------------------------------------
		//	MIA_1_004_10Black Whistle Habo's triumphant return
		//---------------------------------------------------------------------
		else if(EvNo < 100420)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1003168); // [Reg] I don't mind going to the Grand Pier, but... what business do you have?
			Msg(1003169); // [Riko] You’ll know when you get there!
		}
		//---------------------------------------------------------------------
		//	MIA_1_004_20Let's ask Jiruo about Lyza
		//---------------------------------------------------------------------
		else if(EvNo < 100430)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1004065); // [Reg] If you want to hear about Lyza, why not go meet the leader?
		}
		//---------------------------------------------------------------------
		//	MIA_1_004_30"View Lyza's sealed letter"
		//---------------------------------------------------------------------
		else if(EvNo < 100440)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1004112); // [Reg] Where is the Cave Raider Guild headquarters...?
			Msg(1004113); // [Reg] If we can view Lyza's sealed letter, I'm interested too.
		}
		//---------------------------------------------------------------------
		//	MIA_1_004_40"Reg decides to descend into the Abyss"
		//	MIA_1_004_50Departure
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Msg(1004185); // [Reg] I want to confirm what I am.
		}

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Set brightness scale according to Abyss time
	//*************************************************************************
	private void SetLightScaleToAbyssTime(UASEventController Ctrl)
	{
		Ctrl.SetLightScaleToAllActor(
			GetAbyssTime() < 2000 ? RoomDayTimeScale : RoomNightScale
		);
	}

}; // class HelloEvent80_COMMON
