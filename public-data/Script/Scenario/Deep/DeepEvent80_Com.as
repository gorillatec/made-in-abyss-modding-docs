//*****************************************************************************
//	"Deep" arc: Orphanage generic dialogue
//
//		MIA_2_001_20Meeting the companions
//		MIA_2_001_30Listen to the explanation of the town facilities (system)
//		MIA_2_002_10Spot a dangerous primeval creature
//		MIA_2_002_20"Companion Raul nearly falls off a cliff"
//		MIA_2_003_10Report the fall accident to Jiruo
//		MIA_2_003_20"Encounter with a dangerous primeval creature"
//		MIA_2_003_80Return to the orphanage
//		MIA_2_003_81"Return to the orphanage" (Move)
//		MIA_2_004_10Search for materials together with Tiare
//		MIA_2_004_20"Get materials together with Tiare"
//		MIA_2_004_30"Clear the request together with Tiare"
//		MIA_2_004_31"Clear the request together with Tiare" (Move)
//		MIA_2_005_10Tiare is missing
//		MIA_2_005_20"Discover Tiare's Red Whistle"
//		MIA_2_005_30Return to the orphanage and talk to Jiruo
//		MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
//		MIA_2_006_10Accept the promotion quest to Blue Whistle
//		MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
//		MIA_2_006_20Complete the promotion quest to Blue Whistle
//		MIA_2_006_30Promote to Blue Whistle
//		MIA_2_007_10Dangerous primeval creature investigation request
//		MIA_2_007_11Decide to search for Tiare
//		MIA_2_007_20"Discover a dangerous primeval creature"
//		MIA_2_007_40Report on the primeval creatures and Tiare
//		MIA_2_007_41Report on the primeval creatures and Tiare (move)
//		MIA_2_007_50Accept the promotion quest to Moon Whistle
//		MIA_2_007_51Accept the Moon Whistle promotion quest (move)
//		MIA_2_007_60Promote to Moon Whistle
//		MIA_2_007_80Nanachi's first appearance
//		MIA_2_007_81Nanachi's first appearance (move)
//		MIA_2_008_10Accept the Black Whistle promotion quest
//		MIA_2_008_11Accept the Black Whistle promotion quest (move)
//		MIA_2_008_30Reunion with best friend Tiare
//		MIA_2_009_10Final battle with Tiare
//		MIA_2_010_10Epilogue
//
//		MIA_3_014_10Forgotten-item retrieval request
//		MIA_3_014_11Forgotten-item retrieval request(Waiting for quest completion)
//		MIA_3_015_10Additional forgotten-item retrieval request
//		MIA_3_015_11Additional forgotten-item retrieval request(Waiting for quest completion)
//		MIA_3_016_10Forgotten-item retrieval report
//		MIA_3_021_10Accept the high-temperature region ecology survey
//		MIA_3_028_40Report defeating the Head-tail
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent80_COMMON : DeepEventBase
{
	//*************************************************************************
	//	variable
	//*************************************************************************
	// Indoor character brightness scale
	protected	float RoomDayTimeScale = 0.30f;
	// Indoors(daytime)Character brightness scale for dark places
	protected	float RoomDayTimeScale_Dark = 0.18f;
	// Indoors(night)of character brightness scale
	protected	float RoomNightScale = 0.15f;

	protected	UASPreloadActor		TalkJiruo;
	protected	UASPreloadActor		TalkNat;
	protected	UASPreloadActor		TalkShiggy;
	protected	UASPreloadActor		TalkTiare0;
	protected	UASPreloadActor		TalkTiare1;
	protected	UASPreloadActor		TalkDoroth0;
	protected	UASPreloadActor		TalkDoroth1;
	protected	UASPreloadActor		TalkKiyui;
	protected	UASPreloadActor		TalkBelchero;
	protected	UASPreloadActor		TalkRaoul;

	// MIA_3_014_10Forgotten-item retrieval request
	// MIA_3_014_11Forgotten-item retrieval request(Waiting for quest completion)
	// MIA_3_015_10Additional forgotten-item retrieval request
	// MIA_3_015_11Additional forgotten-item retrieval request(Waiting for quest completion)
	// MIA_3_016_10Forgotten-item retrieval report
	protected	UASPreloadActor		TalkKanoa;

	// MIA_3_028_40Report defeating the Head-tail
	protected	UASPreloadActor		TalkRaider;
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		TalkJiruo    = Adv.PreloadTalkActor("0140Jiruo"   , "EV", n"EvPos01");
		TalkNat      = Adv.PreloadTalkActor("0161Nat"     , "EV", n"EvPos08");
		TalkShiggy   = Adv.PreloadTalkActor("0151Shiggy"  , "EV", n"EvPos09");
		TalkTiare0   = Adv.PreloadTalkActor("0380Tiare"   , "EV", n"EvPos60");
		TalkDoroth0  = Adv.PreloadTalkActor("0390Dorothea", "EV", n"EvPos71");
		TalkKiyui    = Adv.PreloadTalkActor("0170Kiyui"   , "EV", n"EvPos50");
		TalkBelchero = Adv.PreloadTalkActor("0130Belchero", "EV", n"EvPos40");

		// Raul dies early
		if(EvNo <= 200210)
		{
			// Children's room
			TalkRaoul = Adv.PreloadTalkActor("0400Raoul"  , "EV", n"EvPos70");
		}

		// MIA_3_014_10Forgotten-item retrieval request
		// MIA_3_014_20After lost item recovery
		// MIA_3_015_10Additional forgotten-item retrieval request
		// MIA_3_015_20Crimson splitjaw encounter
		// MIA_3_016_10Forgotten-item retrieval report
		// MIA_3_016_11Hold in the classroom for a while
		const int LostAndFound = GetEvVal(EEventValue::SUB_LOST_AND_FOUND);
		if(EvNo == 200760 || (LostAndFound >= 1 && LostAndFound <= 6))
		{
			TalkKanoa = Adv.PreloadTalkActor("0491Kanoa"  , "EV", n"EvPos_S301410");
		}

		if(true
			// MIA_2_003_81"Return to the orphanage" (Move)
			&& EvNo == 200381
			// 1st Layer survey quest cleared
			&& Adv.IsClearedQuest(38)
			// MIA_4_040Before "Nat" departure
			&& GetEvVal(EEventValue::CHR_NAT) <= 1
		) {
			TalkDoroth1 = Adv.PreloadTalkActor("0391Dorothea", "EV", n"EvPos71");
		}

		// MIA_2_003_80Return to the orphanage
		if(EvNo == 200380)
		{
			TalkTiare1 = Adv.PreloadTalkActor("0381Tiare", "EV", n"EvPos60");
		}
		// MIA_2_004_30"Clear the request together with Tiare"
		else if(EvNo == 200430)
		{
			TalkTiare1 = Adv.PreloadTalkActor("0381Tiare", "EV", n"EvPos14");
		}

		// MIA_3_028_40Report defeating the Head-tail
		if(Sub3028_IsActive(3))
		{
			TalkRaider = Adv.PreloadTalkActor("0530SolitaryCaveRaider", "EV", n"EvPos05");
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
		//---------------------------------------------------------------------
		//	MIA_2_001_10The protagonist is introduced
		//	MIA_2_001_20Meeting the companions
		//---------------------------------------------------------------------
		if(EvNo >= 200110 && EvNo < 200130)
		{
			// Sitting in the classroom
			TalkNat    .Teleport(n"EvPos08").Show().PlayAnim(30, 0.f);
			TalkShiggy .Teleport(n"EvPos09").Show().PlayAnim(30, 0.f);
			TalkTiare0 .Teleport(n"EvPos11").Show().PlayAnim(30, 0.f);
			TalkDoroth0.Teleport(n"EvPos12").Show().PlayAnim(30, 0.f);
			TalkRaoul  .Teleport(n"EvPos13").Show().PlayAnim(30, 0.f);
		}
		//---------------------------------------------------------------------
		//	MIA_2_001_30Listen to the explanation of the town facilities (system)
		//	MIA_2_002_10Spot a dangerous primeval creature
		//	MIA_2_002_20"Companion Raul nearly falls off a cliff"
		//	MIA_2_003_10Report the fall accident to Jiruo
		//	MIA_2_003_20"Encounter with a dangerous primeval creature"
		//	MIA_2_003_80Return to the orphanage
		//	MIA_2_003_81"Return to the orphanage" (Move)
		//	MIA_2_004_10Search for materials together with Tiare
		//	MIA_2_004_20"Get materials together with Tiare"
		//	MIA_2_004_30"Clear the request together with Tiare"
		//	MIA_2_004_31"Clear the request together with Tiare" (Move)
		//	MIA_2_005_10Tiare is missing
		//	MIA_2_005_20"Discover Tiare's Red Whistle"
		//	MIA_2_005_30Return to the orphanage and talk to Jiruo
		//	MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
		//	MIA_2_006_10Accept the promotion quest to Blue Whistle
		//	MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
		//	MIA_2_006_20Complete the promotion quest to Blue Whistle
		//	MIA_2_006_30Promote to Blue Whistle
		//	MIA_2_007_10Dangerous primeval creature investigation request
		//	MIA_2_007_11Decide to search for Tiare
		//	MIA_2_007_20"Discover a dangerous primeval creature"
		//	MIA_2_007_40Report on the primeval creatures and Tiare
		//	MIA_2_007_41Report on the primeval creatures and Tiare (move)
		//	MIA_2_007_50Accept the promotion quest to Moon Whistle
		//	MIA_2_007_51Accept the Moon Whistle promotion quest (move)
		//	MIA_2_007_60Promote to Moon Whistle
		//	MIA_2_007_80Nanachi's first appearance
		//	MIA_2_007_81Nanachi's first appearance (move)
		//	MIA_2_008_10Accept the Black Whistle promotion quest
		//	MIA_2_008_11Accept the Black Whistle promotion quest (move)
		//	MIA_2_008_20Promote to Black Whistle
		//	MIA_2_008_30Reunion with best friend Tiare
		//	MIA_2_009_10Final battle with Tiare
		//	MIA_2_010_10Epilogue
		//
		//	MIA_3_021_10Accept the high-temperature region ecology survey
		//---------------------------------------------------------------------
		else
		{
			// Nat
			TalkNat.Teleport(
				// MIA_4_040_10If Asked by Nat for help has occurred, own room
				Chr4040_IsActive(0) || Chr4040_IsActive(1) ? n"EvPos30" :
				// Otherwise, Kiyui's room
				n"EvPos52"
			).Show().PlayAnim(0, 0.f);

			// Shiggy
			TalkShiggy.Teleport(n"EvPos51").Show().PlayAnim(0, 0.f);

			// Tiare
			if(EvNo != 200380 && EvNo != 200430)
			{
				TalkTiare0.Teleport(
					// MIA_2_003_81"Return to the Orphanage (move)" until the classroom
					EvNo < 200381 ? n"EvPos60" :
					// MIA_2_004_20Get materials together with Tiare is the protagonist's room
					EvNo == 200420 ? n"EvPos31" :
					// From here on, the children's room
					n"EvPos70"
				).Show().PlayAnim(0, 0.f);

				// MIA_2_003_10Report the fall accident to Jiruo
				if(false
					|| EvNo == 200310
					|| (EvNo == 200320 && !GetPlayer().IsWearingRoomwear())
				) TalkTiare0.Hide();
			}
			// MIA_2_003_80Return to the orphanage
			// MIA_2_004_30"Clear the request together with Tiare"
			else
			{
				TalkTiare1.Show().PlayAnim(0, 0.f);
			}

			// Dorothea
			if(Chr4040_IsActive(1))
			{
				// MIA_4_040_10Asked by Nat for help
				TalkDoroth1.Teleport(n"EvPos31").Show().PlayAnim(0, 0.f);
			}
			else
			{
				// Otherwise, the children's room
				TalkDoroth0.Teleport(n"EvPos71").Show().PlayAnim(0, 0.f);
			}

			TalkKiyui.Show().PlayAnim(30, 0.f);
			TalkBelchero.Show().PlayAnim(20, 0.f);

			// Tiare
			if(true
				// MIA_4_035Orphanage Anniversary cleared
				&& IsEvCleared(EEventValue::CHR_ANNIVERSARY)
				// the quest2/3clear
				&& GetEvVal(EEventValue::CLEARED_QUEST_COUNT) >= 2
			) {
				TalkTiare0.Hide();
			}

			// Dorothea temporarily absent
			if(EvNo == 200220)
			{
				TalkDoroth0.Hide();
			}

			// Raul dies early
			if(EvNo <= 200210)
			{
				TalkRaoul.Teleport(n"EvPos70").Show().PlayAnim(0, 0.f);
			}
		}
		//---------------------------------------------------------------------
		//	MIA_3_014_10Forgotten-item retrieval request
		//	MIA_3_014_20After lost item recovery
		//	MIA_3_015_10Additional forgotten-item retrieval request
		//	MIA_3_015_20Crimson splitjaw encounter
		//	MIA_3_016_10Forgotten-item retrieval report
		//---------------------------------------------------------------------
		// Kanoa
		if(TalkKanoa != nullptr)
		{
			const int LostAndFound = GetEvVal(EEventValue::SUB_LOST_AND_FOUND);
			if(LostAndFound >= 1 && LostAndFound <= 6) TalkKanoa.Show();
		}
	}
	//*************************************************************************
	//	Generic character conversation event
	//*************************************************************************
	bool Common_TalkEvent(const int id)
	{
		// MIA_4_040"Nat" is in progress
		if((id == 161 || id == 391) && GetEvVal(EEventValue::CHR_NAT) > 0)
		{
			OnExecEvent(n"Chr404010_TalkNatAndDoroth");
		}
		// Jiruo
		else if(id == 140) OnExecEvent(n"Common_TalkJiruo");
		// Nat
		else if(id == 161) OnExecEvent(n"Common_TalkNat");
		// Shiggy
		else if(id == 151) OnExecEvent(n"Common_TalkShiggy");
		// Tiare
		else if(id == 380 || id == 381) OnExecEvent(n"Common_TalkTiare");
		// Dorothea
		else if(id == 390) OnExecEvent(n"Common_TalkDoroth");
		// Kiyui
		else if(id == 170) OnExecEvent(n"Common_TalkKiyui");
		// Belchero
		else if(id == 130) OnExecEvent(n"Common_TalkBelchero");
		// Raul
		else if(id == 400) OnExecEvent(n"Common_TalkRaoul");
		// Kanoa
		else if(id == 491) OnExecEvent(n"Sub3014_TalkEvent");
		// Solitary Cave Raider
		else if(id == 530) OnExecEvent(n"Sub300710_TalkRaider");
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

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvPos01");

		// Bind to camera
		Ctrl.BindSwitcher(1, Jiruo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_2_001_30Listen to the explanation of the town facilities (system)
		//---------------------------------------------------------------------
		if(EvNo < 200210)
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.PlayAnim(7);

			Msg(2001076); // [Jiruo] What is it?
			Msg(2001077); // [Jiruo] First, go hear what Shiggy and Nat have to say.
		}
		//---------------------------------------------------------------------
		//	MIA_2_002_10Spot a dangerous primeval creature
		//	MIA_2_002_20"Companion Raul nearly falls off a cliff"
		//---------------------------------------------------------------------
		else if(EvNo < 200320)
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.PlayAnim(7);

			Msg(2001092); // [Jiruo] I hear that your parents died in an accident.
			Msg(2001093); // [Jiruo] The kids here have all suffered something similar.
			Msg(2001094); // [Jiruo] If something painful happens, try talking to your companions.
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_20"Encounter with a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200381)
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.Facial("Idle.Angry");

			Msg(2003033); // [Jiruo] On your next cave raid, your objective mission is to discover an unexplored region on the 1st Layer. Achieving this will require luck.

			Jiruo.Facial("Idle.Normal");

			Msg(2003034); // [Jiruo] But if you keep searching without giving up, someday you should find an unexplored region.
			Msg(2003035); // [Jiruo] The danger while cave raiding is nothing beyond the 1st Layer, and yet...
			Msg(2003036); // [Jiruo] Prepare thoroughly, so my judgment does not turn out wrong yet again.
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_81"Return to the orphanage" (Move)
		//---------------------------------------------------------------------
		else if(EvNo < 200420)
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.PlayAnim(7);

			Msg(2003170); // [Jiruo] I'll be monitoring you for a while, and when I decide you are ready, I will assign a new mission.
			Msg(2003171); // [Jiruo] Until then, go cave raiding however you like.
		}
		//---------------------------------------------------------------------
		//	MIA_2_004_20"Get materials together with Tiare"
		//---------------------------------------------------------------------
		else if(EvNo < 200431)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2004029); // [Jiruo] I judged that this mission's objective would be hard for a Red Whistle to achieve alone.
			Msg(2004030); // [Jiruo] Above all, do not push yourself. Do not repeat that recent stranding incident.
		}
		//---------------------------------------------------------------------
		//	MIA_2_004_31"Clear the request together with Tiare" (Move)
		//---------------------------------------------------------------------
		else if(EvNo < 200520)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2004055); // [Jiruo] The more you think you are used to cave raiding, the more you can fall into a fatal situation.

			Jiruo.PlayAnim(7);

			Msg(2004056); // [Jiruo] ...Remember that well.
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_20"Discover Tiare's Red Whistle"
		//---------------------------------------------------------------------
		else if(EvNo < 200531)
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.PlayAnim(7);

			Msg(2005009); // [Jiruo] I will command the other whistle holders and conduct the search.
			Msg(2005010); // [Jiruo] As soon as you are ready, go ahead and set out to search. Take a supporter if needed.
			Msg(2005011); // [Jiruo] ...Hurry!
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
		//---------------------------------------------------------------------
		else if(EvNo < 200611)
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.PlayAnim(7);

			Msg(2005089); // [Jiruo] I won't allow you to chase only after Tiare.
			Msg(2005090); // [Jiruo] Only within limits that do not interfere with regular cave raiding.
		}
		//---------------------------------------------------------------------
		//	MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
		//---------------------------------------------------------------------
		else if(EvNo < 200630)
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.PlayAnim(7);

			Msg(2006006); // [Jiruo] If you can complete this request by yourself...

			Jiruo.PlayAnim(0);

			Msg(2006007); // [Jiruo] I will let you graduate from the Red Whistle. But you may take your time, so do not push yourself.
		}
		//---------------------------------------------------------------------
		//	MIA_2_006_30Promote to Blue Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200640)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2006011); // [Jiruo] Your Blue Whistle is ready. Go speak to the director.
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_11Decide to search for Tiare
		//---------------------------------------------------------------------
/*
		else if(EvNo < 200720)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2006025); // [Jiruo] Now that you are a Blue Whistle, actively dive into the 2nd Layer.

			Jiruo.PlayAnim(7);

			Msg(2006026); // [Jiruo] If you stay in the 1st Layer forever, you cannot grow. Understood?
		}
*/
		//---------------------------------------------------------------------
		//	MIA_2_007_20"Discover a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200741)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2007027); // [Jiruo] Missions as a Blue Whistle will be more difficult than before.
			Msg(2007028); // [Jiruo] This time too, you must dive to the 2nd Layer, which you are not used to. Do not neglect thorough preparation.
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_41Report on the primeval creatures and Tiare (move)
		//---------------------------------------------------------------------
		else if(EvNo < 200751)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2007078); // [Jiruo] Tiare already had high physical ability to begin with, but...
			Msg(2007079); // [Jiruo] Growing that much in such a short time might have something to do with a Relic.
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_51Accept the Moon Whistle promotion quest (move)
		//---------------------------------------------------------------------
		else if(EvNo < 200780)
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.PlayAnim(7);

			Msg(2007086); // [Jiruo] If you complete this request, I intend to recommend you for promotion to Moon Whistle.
			Msg(2007087); // [Jiruo] Put the strength you have built so far to full use, and show me you can graduate from the Blue Whistle.
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_80Nanachi's first appearance
		//---------------------------------------------------------------------
		else if(EvNo < 200781)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2007099); // [Jiruo] If you become a Moon Whistle, the depth limit will be lifted all at once...
			Msg(2007100); // [Jiruo] You will be able to challenge the 3rd Layer and the 4th Layer.
			Msg(2007101); // [Jiruo] Dive into the Abyss however you like.
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_81Nanachi's first appearance (move)
		//---------------------------------------------------------------------
		else if(EvNo < 200810)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2007126); // [Jiruo] Promotion to Black Whistle is difficult based on one's wishes and achievements alone.
			Msg(2007127); // [Jiruo] A recommendation from another Black Whistle or White Whistle... or from the Cave Raider Guild will be required.
		}
		//---------------------------------------------------------------------
		//	MIA_2_008_10Accept the Black Whistle promotion quest
		//---------------------------------------------------------------------
		else if(EvNo < 200811)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2008001); // [Jiruo] You got a summons from the Cave Raider Guild,\n{NAME}.
			Msg(2008002); // [Jiruo] Head on over to the Cave Raider Guild Headquarters.
		}
		//---------------------------------------------------------------------
		//	MIA_2_008_11Accept the Black Whistle promotion quest (move)
		//	MIA_2_008_20Promote to Black Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200830)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2008016); // [Jiruo] A promotion exam to be a Black Whistle?
			Msg(2008017); // [Jiruo] Hablog thought quite highly of you.

			Jiruo.PlayAnim(7);

			Msg(2008018); // [Jiruo] Listen. Do not betray that expectation.
		}
		//---------------------------------------------------------------------
		//	MIA_2_008_30Reunion with best friend Tiare
		//	MIA_2_009_10Final battle with Tiare
		//	MIA_2_010_10Epilogue
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Jiruo.PlayAnim(7);

			Msg(2008030); // [Jiruo] I have nothing more I can say. Go wherever you like.

			Jiruo.PlayAnim(0);

			Msg(2008031); // [Jiruo] Enjoy cave raiding even deeper places to your heart's content,{NAME}.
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

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale_Dark);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkNat.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Nat);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_2_002_10Spot a dangerous primeval creature
		//	MIA_2_002_20"Companion Raul nearly falls off a cliff"
		//---------------------------------------------------------------------
		if(EvNo < 200310)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2001090); // [Nat] If you don't understand something, ask me anything. Don't hold back,{NAME}.
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_10Report the fall accident to Jiruo
		//---------------------------------------------------------------------
		else if(EvNo < 200320)
		{
			Nat.Facial("Idle.Angry");

			pause(); pause(); Adv.FadeIn();

			Nat.PlayAnim(5, bLoop: false);

			Msg(2002054); // [Nat] ...Seriously, Raul!?\nDamn it!

			Nat.StopAnim().PlayAnim(2);

			Msg(2002055); // [Nat] No, you didn't do anything wrong. Anyway, hurry and report to the Leader.
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_20"Encounter with a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200380)
		{
			Nat.Facial("Idle.Angry");

			pause(); pause(); Adv.FadeIn();

			Nat.PlayAnim(2);

			Msg(2003037); // [Nat] Cave raiding is always side by side with death.

			Nat.Facial("Idle.Normal");

			Msg(2003038); // [Nat] But...

			Nat.PlayAnim(0).Facial("Idle.Angry");

			Msg(2003039); // [Nat] Don't you go dying,\n{NAME}.
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_80Return to the orphanage
		//	MIA_2_003_81"Return to the orphanage" (Move)
		//---------------------------------------------------------------------
		else if(EvNo < 200410)
		{
			Nat.Facial("Idle.Angry");

			pause(); pause(); Adv.FadeIn();

			Nat.PlayAnim(2);

			Msg(2003130); // [Nat] ...You idiot! Don't make me worry!
			Msg(2003131); // [Nat] If you're a Cave Raider, come back on your own properly!
		}
		//---------------------------------------------------------------------
		//	MIA_2_004_10Search for materials together with Tiare
		//	MIA_2_004_20"Get materials together with Tiare"
		//	MIA_2_004_30"Clear the request together with Tiare"
		//	MIA_2_004_31"Clear the request together with Tiare" (Move)
		//	MIA_2_005_10Tiare is missing
		//---------------------------------------------------------------------
		else if(EvNo < 200520)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2004005); // [Nat] You and Tiare... looks like you've gotten pretty close.

			Nat.PlayAnim(6).Facial("Idle.Happy");

			Msg(2004006); // [Nat] Tiare doesn't have many close friends besides you, so I'm counting on you!
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_20"Discover Tiare's Red Whistle"
		//---------------------------------------------------------------------
		else if(EvNo < 200530)
		{
			Nat.Facial("Idle.Surprise_One");

			pause(); pause(); Adv.FadeIn();

			Nat.PlayAnim(2);

			Msg(2005016); // [Nat] What did you say?!?\nTiare is missing!!!

			Nat.Facial("Idle.Angry");

			Msg(2005017); // [Nat] We gotta hurry and head to the search!
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_30Return to the orphanage and talk to Jiruo
		//	MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
		//	MIA_2_006_10Accept the promotion quest to Blue Whistle
		//	MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
		//	MIA_2_006_20Complete the promotion quest to Blue Whistle
		//	MIA_2_006_30Promote to Blue Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200640)
		{
			Nat.PlayAnim(2).Facial("Idle.Painful");

			pause(); pause(); Adv.FadeIn();

			Msg(2005066); // [Nat] Seriously... That Tiare...
			Msg_(2005067);// [Nat] ......

			Nat.PlayAnim(0).Facial("Idle.Normal");

			Msg(2005068); // [Nat] What's with you,{NAME}! Don't worry! I'm sure they're alive!
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_10Dangerous primeval creature investigation request
		//	MIA_2_007_11Decide to search for Tiare
		//	MIA_2_007_20"Discover a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200711)
		{
			Nat.Facial("Idle.Happy");

			pause(); pause(); Adv.FadeIn();

			Nat.PlayAnim(1);

			Msg(2006030); // [Nat] You did it,{NAME}! Congratulations!!!

			Nat.PlayAnim(0).Facial("Idle.Normal");

			Msg(2006031); // [Nat] ...Damn it!

			Nat.Facial("Idle.Happy");

			Msg(2006032); // [Nat] I want to become a Blue Whistle soon too, just like you.!!
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_40Report on the primeval creatures and Tiare
		//	MIA_2_007_41Report on the primeval creatures and Tiare (move)
		//	MIA_2_007_50Accept the promotion quest to Moon Whistle
		//	MIA_2_007_51Accept the Moon Whistle promotion quest (move)
		//	MIA_2_007_60Promote to Moon Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200780)
		{
			Nat.Facial("Idle.Happy");

			pause(); pause(); Adv.FadeIn();

			Nat.PlayAnim(12);

			Msg(2007007); // [Nat] The other day, I got to ride the 600-meter team's big gondola for the first time!
			Msg(2007008); // [Nat] I finally caught up to Shiggy! I'll catch up to you soon too!

			Nat.PlayAnim(3).Facial("Idle.Sad");

			Msg(2007009); // [Nat] ...But I could barely do anything at 600 meters, so it might take me a bit.
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_80Nanachi's first appearance
		//---------------------------------------------------------------------
		else if(EvNo < 200781)
		{
			Nat.Facial("Idle.Happy");

			pause(); pause(); Adv.FadeIn();

			Nat.PlayAnim(1);

			Msg(2007105); // [Nat] You did it,{NAME}! Honestly, I'm jealous!

			Nat.PlayAnim(0).Facial("Idle.Normal");

			Msg(2007106); // [Nat] What I'm aiming for too is... a Moon Whistle.
			Msg(2007107); // [Nat] I want to build an orphanage in the Wharf Quarter.
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_81Nanachi's first appearance (move)
		//	MIA_2_008_10Accept the Black Whistle promotion quest
		//	MIA_2_008_11Accept the Black Whistle promotion quest (move)
		//	MIA_2_008_20Promote to Black Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200830)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2007130); // [Nat] I'm finally getting used to cave raiding with the Big Gondola team.

			Nat.PlayAnim(1).Facial("Idle.Happy");

			Msg(2007131); // [Nat] Maybe I'll be able to become a Blue Whistle soon too?
		}
		//---------------------------------------------------------------------
		//	MIA_2_008_30Reunion with best friend Tiare
		//	MIA_2_009_10Final battle with Tiare
		//	MIA_2_010_10Epilogue
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2008035); // [Nat] A Black Whistle! Amazing!!!

			Nat.PlayAnim(3).Facial("Idle.Amazed");

			Msg(2008036); // [Nat] And I'm still in the middle of the Blue Whistle promotion exam!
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

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale_Dark);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkShiggy.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Shiggy);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_2_002_10Spot a dangerous primeval creature
		//	MIA_2_002_20"Companion Raul nearly falls off a cliff"
		//---------------------------------------------------------------------
		if(EvNo < 200310)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2001091); // [Shiggy] At first, don't push yourself too hard. You should cave raid carefully.

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 200310);
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_10Report the fall accident to Jiruo
		//	MIA_2_003_20"Encounter with a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200380)
		{
			Shiggy.PlayAnim(2).Facial("Idle.Angry");

			pause(); pause(); Adv.FadeIn();

			Msg(2002056); // [Shiggy] ...So that's what happened.
			Msg(2002057); // [Shiggy] It was your first time cave raiding, but that was rough.
			Msg(2002058); // [Shiggy] But I'm glad that at least you came back. I should thank Tiare and Dorothea.

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 200380);
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_80Return to the orphanage
		//	MIA_2_003_81"Return to the orphanage" (Move)
		//---------------------------------------------------------------------
		else if(EvNo < 200410)
		{
			Shiggy.Facial("Idle.Happy_EyeOpen");

			pause(); pause(); Adv.FadeIn();

			Msg(2003132); // [Shiggy] You went through a lot. Rest up and recover from your fatigue.

			Shiggy.Facial("Idle.Normal");

			Msg(2003133); // [Shiggy] Nat and I joined the search party too, but...

			Shiggy.PlayAnim(4, bLoop: false).Facial("Idle.Happy_EyeOpen");

			Msg(2003134); // [Shiggy] That's Habo for you! Black Whistles really are in a class of their own!

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 200410);
		}
		//---------------------------------------------------------------------
		//	MIA_2_004_10Search for materials together with Tiare
		//	MIA_2_004_20"Get materials together with Tiare"
		//	MIA_2_004_30"Clear the request together with Tiare"
		//	MIA_2_004_31"Clear the request together with Tiare" (Move)
		//	MIA_2_005_10Tiare is missing
		//---------------------------------------------------------------------
		else if(EvNo < 200520)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2004007); // [Shiggy] You and Tiare both have talent as Cave Raiders. Tiare especially has outstanding physical ability.
			Msg(2004008); // [Shiggy] I'm the senior, but I can't afford to slack off.

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 200520);
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_20"Discover Tiare's Red Whistle"
		//---------------------------------------------------------------------
		else if(EvNo < 200530)
		{
			Shiggy.PlayAnim(2).Facial("Idle.Surprise_One");

			pause(); pause(); Adv.FadeIn();

			Msg(2005018); // [Shiggy] Tiare...?

			Shiggy.Facial("Idle.Painful");

			Msg(2005019); // [Shiggy] Come to think of it, I haven't seen you for the past few days...

			Shiggy.PlayAnim(4, bLoop: false).Facial("Idle.Normal");

			Msg(2005020); // [Shiggy] Got it. Of course, I'll join the search party too!

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 200530);
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_30Return to the orphanage and talk to Jiruo
		//	MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
		//	MIA_2_006_10Accept the promotion quest to Blue Whistle
		//	MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
		//	MIA_2_006_20Complete the promotion quest to Blue Whistle
		//	MIA_2_006_30Promote to Blue Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200640)
		{
			Shiggy.PlayAnim(2).Facial("Idle.Painful");

			pause(); pause(); Adv.FadeIn();

			Msg(2005069); // [Shiggy] Who could've guessed that Tiare would go missing...
			Msg(2005070); // [Shiggy] We searched that much, and the only clue was a dropped Red Whistle. It's a little hard to believe.
			Msg(2005071); // [Shiggy] What on earth happened?

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 200710);
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_10Dangerous primeval creature investigation request
		//	MIA_2_007_11Decide to search for Tiare
		//	MIA_2_007_20"Discover a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200720)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2006033); // [Shiggy] Congratulations,{NAME}. I didn't think you'd get ahead of me.
			Msg(2006034); // [Shiggy] From now on, I'll do my best too, with you, my Blue Whistle senior, as my goal. So I can catch up to you soon.

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 200740);
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_40Report on the primeval creatures and Tiare
		//	MIA_2_007_41Report on the primeval creatures and Tiare (move)
		//	MIA_2_007_50Accept the promotion quest to Moon Whistle
		//	MIA_2_007_51Accept the Moon Whistle promotion quest (move)
		//	MIA_2_007_60Promote to Moon Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200780)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2007010); // [Shiggy] I went along on the 600-meter team's big gondola a few times, but...

			Shiggy.Facial("Idle.Painful");

			Msg(2007011); // [Shiggy] The Curse afterward is really harsh.

			Shiggy.PlayAnim(15);

			Msg(2007012); // [Shiggy] Maybe this is around my limit...

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 200780);
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_80Nanachi's first appearance
		//---------------------------------------------------------------------
		else if(EvNo < 200781)
		{
			Shiggy.Facial("Idle.Happy");

			pause(); pause(); Adv.FadeIn();

			Msg(2007108); // [Shiggy] I'm speechless, but... anyway, congratulations!

			Shiggy.Facial("Idle.Normal");

			Msg(2007109); // [Shiggy] From now on, do I have to call you something like vice leader...?

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 200781);
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_81Nanachi's first appearance (move)
		//	MIA_2_008_10Accept the Black Whistle promotion quest
		//	MIA_2_008_11Accept the Black Whistle promotion quest (move)
		//	MIA_2_008_20Promote to Black Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200830)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2007132); // [Shiggy] I've been getting used to 600-meter-class Curse lately too.
			Msg(2007133); // [Shiggy] Looks like your limit as a Cave Raider hadn't come yet.
			Msg(2007134); // [Shiggy] Lately I've been teaming up with Nat a lot to go cave raiding.

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 200830);
		}
		//---------------------------------------------------------------------
		//	MIA_2_008_30Reunion with best friend Tiare
		//	MIA_2_009_10Final battle with Tiare
		//	MIA_2_010_10Epilogue
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2008037); // [Shiggy] I thought you could surely become a Black Whistle too, but...

			Shiggy.PlayAnim(2).Facial("Idle.Surprise_One");

			Msg(2008038); // [Shiggy] Isn't that way too fast? I'm surprised.

			Shiggy.PlayAnim(0).Facial("Idle.Happy");

			Msg(2008039); // [Shiggy] Congratulations,{NAME}!

			SetEvVal(EEventValue::NEXT_TALK_SHIGGY, 999999);
		}

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Tiare conversation
	//*************************************************************************
	void Common_TalkTiare()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Tiare = Ctrl.SpawnActor(380, EvNo != 200380 && EvNo != 200430 ? "0380Tiare" : "0381Tiare");
		Tiare.PlayAnimNo = EvNo >= 200381 && EvNo < 200410 ? 3 : 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale_Dark);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkTiare0.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Tiare);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_2_001_30Listen to the explanation of the town facilities (system)
		//	MIA_2_002_10Spot a dangerous primeval creature
		//---------------------------------------------------------------------
		if(EvNo < 200310)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2001067); // [Tiare] Is this your...first cave raid too?

			Tiare.PlayAnim(1).Facial("Idle.Happy");

			Msg(2001068); // [Tiare] At last, the first step as a Cave Raider. It's exciting, right?
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_10Report the fall accident to Jiruo
		//	MIA_2_003_20"Encounter with a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200380)
		{
			pause(); pause(); Adv.FadeIn();

			Tiare.PlayAnim(2).Facial("Idle.Sad");

			Msg(2002049); // [Tiare] Raul's soul...
			Msg(2002050); // [Tiare] I wonder if they returned to the bottom of the Abyss...?
			Msg(2002051); // [Tiare] I hope that's the case.
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_80Return to the orphanage
		//---------------------------------------------------------------------
		else if(EvNo < 200381)
		{
			pause(); pause(); Adv.FadeIn();

			// because there is no dialogue MIA_2_003_80 Use the dialogue of
			Msg(2003155); // [Tiare] We could return safely because it was the two of us.
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_81"Return to the orphanage" (Move)
		//---------------------------------------------------------------------
		else if(EvNo < 200410)
		{
			Tiare.Facial("Idle.Sleep");

			pause(); pause(); Adv.FadeIn();

			Tiare.PlayAnim(0);

			Adv.MsgOpen();

			Tiare.Facial("Idle.Normal");

			Msg(2003168); // [Tiare] Waaah!
			Msg(2003169); // [Tiare] Lately I've been a bit short on sleep... I keep dreaming only about the past.
		}
		//---------------------------------------------------------------------
		//	MIA_2_004_10Search for materials together with Tiare
		//---------------------------------------------------------------------
		else if(EvNo < 200420)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2004003); // [Tiare] Somehow, the Leader, me and{NAME}the two of us are being called, I hear.
			Msg(2004004); // [Tiare] I'll go right away too, so could you head there first?
		}
		//---------------------------------------------------------------------
		//	MIA_2_004_20"Get materials together with Tiare"
		//---------------------------------------------------------------------
		else if(EvNo < 200430)
		{
			pause(); pause(); Adv.FadeIn();

			// MIA_2_004_10Excerpt of "Search for materials together with Tiare"
			Msg(2004026); // [Tiare] ...Let's see it through together, just the two of us, so the leader doesn't complain.
		}
		//---------------------------------------------------------------------
		//	MIA_2_004_30"Clear the request together with Tiare"
		//	MIA_2_004_31"Clear the request together with Tiare" (Move)
		//	MIA_2_005_10Tiare is missing
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2004053); // [Tiare] My goal right now is to get the Leader to praise me and say I'm amazing.
			Msg(2004054); // [Tiare] So next... I'll try taking on an even tougher mission.
		}

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Dorothea conversation
	//*************************************************************************
	void Common_TalkDoroth()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Doroth = Ctrl.SpawnActor(390, "0390Dorothea");
		Doroth.PlayAnimNo = EvNo >= 200520 && EvNo < 200530 ? 3 : 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkDoroth0.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Doroth);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_2_001_30Listen to the explanation of the town facilities (system)
		//	MIA_2_002_10Spot a dangerous primeval creature
		//---------------------------------------------------------------------
		if(EvNo < 200310)
		{
			Doroth.PlayAnim(1).Facial("Idle.Happy");

			pause(); pause(); Adv.FadeIn();

			Msg(2001073); // [Dorothea] ...Look, look! Don't you think my Red Whistle is cool?

			Doroth.PlayAnim(3).Facial("Idle.BitterSmile");

			Msg(2001074); // [Dorothea] Well, I mean, it's the same whistle as everyone else's, but...

			Doroth.PlayAnim(1).Facial("Idle.Happy");

			Msg(2001075); // [Dorothea] But I just got it, so it looks extra cool! Let's do our best on our first cave raid!
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_10Report the fall accident to Jiruo
		//	MIA_2_003_20"Encounter with a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200380)
		{
			Doroth.PlayAnim(2).Facial("Idle.Sad");

			pause(); pause(); Adv.FadeIn();

			Msg(2002052); // [Dorothea] ...Raul...
			Msg(2002053); // [Dorothea] Even I... might die tomorrow, and it wouldn't be strange...
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_80Return to the orphanage
		//	MIA_2_003_81"Return to the orphanage" (Move)
		//---------------------------------------------------------------------
		else if(EvNo < 200410)
		{
			Doroth.PlayAnim(1).Facial("Idle.Sad");

			pause(); pause(); Adv.FadeIn();

			Msg(2003125); // [Dorothea] Waaaaah! I'm so glad!
			Msg(2003126); // [Dorothea] You two didn't come back, so sniff, I was so worried...!

			Doroth.PlayAnim(3).Facial("Idle.Sad");

			Msg(2003127); // [Dorothea] Raul and Tiare too\n{NAME}too, if they die...
			Msg(2003128); // [Dorothea] Of the 4 classmates, I'll be the only one left...
			Msg(2003129); // [Dorothea] I absolutely don't want that---!
		}
		//---------------------------------------------------------------------
		//	MIA_2_004_10Search for materials together with Tiare
		//	MIA_2_004_20"Get materials together with Tiare"
		//	MIA_2_004_30"Clear the request together with Tiare"
		//	MIA_2_004_31"Clear the request together with Tiare" (Move)
		//	MIA_2_005_10Tiare is missing
		//---------------------------------------------------------------------
		else if(EvNo < 200520)
		{
			Doroth.Facial("Idle.Happy_EyeOpen");

			pause(); pause(); Adv.FadeIn();

			Msg(2004001); // [Dorothea] Actually, I've never met Riko in person either...

			Doroth.PlayAnim(4, bLoop: false).Facial("Idle.Happy");

			Msg(2004002); // [Dorothea] But I want to quickly build all sorts of legends, like Senior Riko's strung up naked legend!
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_20"Discover Tiare's Red Whistle"
		//---------------------------------------------------------------------
		else if(EvNo < 200530)
		{
			Doroth.Facial("Idle.Sad");

			pause(); pause(); Adv.FadeIn();

			Doroth.PlayAnim(5, bLoop: false);

			Msg(2005012); // [Dorothea] Hey... Lately, Tiare seemed kind of unwell.
			Msg(2005013); // [Dorothea] She kept saying she was short on sleep, and I sometimes heard her coughing too...

			Doroth.PlayAnim(0);

			Msg(2005014); // [Dorothea] Maybe that's why they got stranded?
			Msg(2005015); // [Dorothea] It was my fault for not reporting properly to the Leader...!?
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_30Return to the orphanage and talk to Jiruo
		//	MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
		//	MIA_2_006_10Accept the promotion quest to Blue Whistle
		//	MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
		//	MIA_2_006_20Complete the promotion quest to Blue Whistle
		//	MIA_2_006_30Promote to Blue Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200640)
		{
			Doroth.Facial("Idle.Sad");

			pause(); pause(); Adv.FadeIn();

			Doroth.PlayAnim(3);

			Msg(2005063); // [Dorothea] If Tiare doesn't come back...
			Msg(2005064); // [Dorothea] At this rate, you'll be the only classmate I have left...
			Msg(2005065); // [Dorothea] We started with 4, and now we'll be down to half...!
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_10Dangerous primeval creature investigation request
		//	MIA_2_007_11Decide to search for Tiare
		//	MIA_2_007_20"Discover a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200720)
		{
			Doroth.PlayAnim(3).Facial("Idle.Sad");

			pause(); pause(); Adv.FadeIn();

			Msg(2006027); // [Dorothea] We received our Red Whistles together, but I've been left pretty far behind...

			Doroth.PlayAnim(0).Facial("Idle.Normal");

			Msg(2006028); // [Dorothea] ...Ah, sorry! I'm a little frustrated, but I really am happy too!

			Doroth.PlayAnim(1).Facial("Idle.Happy");

			Msg(2006029); // [Dorothea] Congratulations,{NAME}!
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_40Report on the primeval creatures and Tiare
		//	MIA_2_007_41Report on the primeval creatures and Tiare (move)
		//	MIA_2_007_50Accept the promotion quest to Moon Whistle
		//	MIA_2_007_51Accept the Moon Whistle promotion quest (move)
		//	MIA_2_007_60Promote to Moon Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200780)
		{
			Doroth.PlayAnim(3).Facial("Idle.BitterSmile");

			pause(); pause(); Adv.FadeIn();

			Msg(2007001); // [Dorothea] The other day, I finally got the punishment of being strung up naked!

			Doroth.Facial("Idle.Sad");

			Msg_(2007002);// [Dorothea] ......
			Msg(2007003); // [Dorothea] ...I couldn't take it...
			Msg(2007004); // [Dorothea] Something like that is obviously impossible! Cave Raider or not, I'm a girl!
			Msg(2007005); // [Dorothea] As I thought, Senior Riko is a legend...

			Doroth.PlayAnim(1).PlayAnim(4, bLoop: false).Facial("Idle.Normal");

			Msg(2007006); // [Dorothea] She holds the record for both the number of times and the total time she was strung up naked!
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_80Nanachi's first appearance
		//---------------------------------------------------------------------
		else if(EvNo < 200781)
		{
			Doroth.Facial("Idle.Happy_EyeOpen");

			pause(); pause(); Adv.FadeIn();

			Msg(2007102); // [Dorothea] Amazing,{NAME}! Congratulations!

			Doroth.PlayAnim(1);

			Msg(2007103); // [Dorothea] A Moon Whistle at last! You've become a legend, just like Senior Riko!

			Doroth.PlayAnim(7).Facial("Idle.Happy");

			Msg(2007104); // [Dorothea]{NAME}to think we're classmates, I'm proud too!
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_81Nanachi's first appearance (move)
		//	MIA_2_008_10Accept the Black Whistle promotion quest
		//	MIA_2_008_11Accept the Black Whistle promotion quest (move)
		//	MIA_2_008_20Promote to Black Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200830)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2007128); // [Dorothea] Lately, I've finally been allowed to dive down to nearly 400 meters.

			Doroth.PlayAnim(7).Facial("Idle.Happy");

			Msg(2007129); // [Dorothea] I can't compare to you, but I'm growing too! I won't lose to my legendary classmate!
		}
		//---------------------------------------------------------------------
		//	MIA_2_008_30Reunion with best friend Tiare
		//	MIA_2_009_10Final battle with Tiare
		//	MIA_2_010_10Epilogue
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Doroth.PlayAnim(1);

			Msg(2008032); // [Dorothea] Hey,{NAME}! I have a favor to ask!

			Doroth.PlayAnim(4, bLoop: false);

			Msg(2008033); // [Dorothea] Now that you're a Black Whistle, you might get to meet Senior Riko in the Abyss, right?

			Doroth.StopAnim().PlayAnim(0);

			Msg(2008034); // [Dorothea] Could you deliver the letter I wrote to Senior Riko?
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

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 60, TalkKiyui.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Kiyui);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_2_001_30Listen to the explanation of the town facilities (system)
		//	MIA_2_002_10Spot a dangerous primeval creature
		//	MIA_2_002_20"Companion Raul nearly falls off a cliff"
		//---------------------------------------------------------------------
		if(EvNo < 200310)
		{

			Kiyui.Facial("Idle.Sad").PlayAnim(30,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(2001078); // [Kiyui] Must be nice {NAME}\nFirst cave raiding~

			Msg(2001079); // [Kiyui] I wonder when I'll become a Red Whistle

			SetEvVal(EEventValue::NEXT_TALK_KIYUI, 200310);
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_10Report the fall accident to Jiruo
		//	MIA_2_003_20"Encounter with a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200380)
		{
			Kiyui.PlayAnim(30,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(2002059); // [Kiyui] What's wrong? You don't look well.

			SetEvVal(EEventValue::NEXT_TALK_KIYUI, 200380);
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_80Return to the orphanage
		//	MIA_2_003_81"Return to the orphanage" (Move)
		//---------------------------------------------------------------------
		else if(EvNo < 200410)
		{
			Kiyui.Facial("Idle.Happy_EyeOpen").PlayAnim(31,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(2003135); // [Kiyui] Welcome back! I was worried.

			SetEvVal(EEventValue::NEXT_TALK_KIYUI, 200410);
		}
		//---------------------------------------------------------------------
		//	MIA_2_004_10Search for materials together with Tiare
		//	MIA_2_004_20"Get materials together with Tiare"
		//	MIA_2_004_30"Clear the request together with Tiare"
		//	MIA_2_004_31"Clear the request together with Tiare" (Move)
		//	MIA_2_005_10Tiare is missing
		//---------------------------------------------------------------------
		else if(EvNo < 200520)
		{
			Kiyui.Facial("Idle.Happy").PlayAnim(31,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(2004009); // [Kiyui] Lately I can even run errands by myself.
			Msg(2004010); // [Kiyui] Not too far, though.

			SetEvVal(EEventValue::NEXT_TALK_KIYUI, 200520);
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_20"Discover Tiare's Red Whistle"
		//	MIA_2_005_30Return to the orphanage and talk to Jiruo
		//	MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
		//	MIA_2_006_10Accept the promotion quest to Blue Whistle
		//	MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
		//	MIA_2_006_20Complete the promotion quest to Blue Whistle
		//	MIA_2_006_30Promote to Blue Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200640)
		{
			Kiyui.PlayAnim(36,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(2005021); // [Kiyui] Tiare is gone?
			Msg(2005022); // [Kiyui] I'm worried! Hurry and find her for me!

			SetEvVal(EEventValue::NEXT_TALK_KIYUI, 200710);
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_10Dangerous primeval creature investigation request
		//	MIA_2_007_11Decide to search for Tiare
		//	MIA_2_007_20"Discover a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200720)
		{
			Kiyui.PlayAnim(31,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(2006035); // [Kiyui] Wow! The Blue Whistle is so cool!

			SetEvVal(EEventValue::NEXT_TALK_KIYUI, 200740);
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_40Report on the primeval creatures and Tiare
		//	MIA_2_007_41Report on the primeval creatures and Tiare (move)
		//	MIA_2_007_50Accept the promotion quest to Moon Whistle
		//	MIA_2_007_51Accept the Moon Whistle promotion quest (move)
		//	MIA_2_007_60Promote to Moon Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200780)
		{
			Kiyui.Facial("Idle.Happy").PlayAnim(31,0.f);

			pause(); pause(); Adv.FadeIn();

			Msg(2007013); // [Kiyui] Hey, you know, I've been working hard lately!

			Kiyui.PlayAnim(31).Facial("Idle.Normal");

			Msg(2007014); // [Kiyui] I can do more errands by myself now

			SetEvVal(EEventValue::NEXT_TALK_KIYUI, 200780);
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_80Nanachi's first appearance
		//---------------------------------------------------------------------
		else if(EvNo < 200781)
		{
			Kiyui.PlayAnim(31,0.f).Facial("Idle.Happy");

			pause(); pause(); Adv.FadeIn();

			Msg(2007110); // [Kiyui] Wow! Amazing! Moon Whistle! Amazing!

			Kiyui.PlayAnim(30).Facial("Idle.Normal");

			Msg(2007111); // [Kiyui] When can I get a Red Whistle?

			SetEvVal(EEventValue::NEXT_TALK_KIYUI, 200781);
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_81Nanachi's first appearance (move)
		//	MIA_2_008_10Accept the Black Whistle promotion quest
		//	MIA_2_008_11Accept the Black Whistle promotion quest (move)
		//	MIA_2_008_20Promote to Black Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200830)
		{
			Kiyui.PlayAnim(33,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(2007135); // [Kiyui] Lately {NAME}\nhaven't been at the orphanage much, huh
			Msg(2007136); // [Kiyui] Are you busy cave raiding? Dorothea plays with me, but I'm lonely.

			SetEvVal(EEventValue::NEXT_TALK_KIYUI, 200830);
		}
		//---------------------------------------------------------------------
		//	MIA_2_008_30Reunion with best friend Tiare
		//	MIA_2_009_10Final battle with Tiare
		//	MIA_2_010_10Epilogue
		//---------------------------------------------------------------------
		else
		{
			Kiyui.PlayAnim(32,0.f);
			pause(); pause(); Adv.FadeIn();

			Msg(2008040); // [Kiyui] Huh? Black Whistle?

			Kiyui.PlayAnim(31).Facial("Idle.Happy");

			Msg(2008041); // [Kiyui] Wow! Amazing!

			Kiyui.PlayAnim(32).Facial("Idle.Normal");

			Msg(2008042); // [Kiyui] I want a Red Whistle soon

			SetEvVal(EEventValue::NEXT_TALK_KIYUI, 999999);
		}

		// Encyclopedia Kiyui
		ReleaseCharacter(170, 0);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Update event state
		UpdateEvent();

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
		Belchero.PlayAnimNo = EvNo >= 200520 && EvNo < 200530 ? 23 : 20;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomNightScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkBelchero.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Belchero);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_2_001_30Listen to the explanation of the town facilities (system)
		//	MIA_2_002_10Spot a dangerous primeval creature
		//	MIA_2_002_20"Companion Raul nearly falls off a cliff"
		//---------------------------------------------------------------------
		if(EvNo < 200310)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2001080); // [Belchero] ...Listen. From today, you're a Red Whistle.

			Belchero.Facial("Idle.Amazed");

			Msg(2001081); // [Belchero] Now that you carry a whistle, drop the Apprentice spirit and earn properly.
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_10Report the fall accident to Jiruo
		//	MIA_2_003_20"Encounter with a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200380)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2002060); // [Belchero] ...Are you listening? Earning money is certainly important.

			Belchero.PlayAnim(25, bLoop: false);

			Msg(2002061); // [Belchero] But if you die, it's a huge loss.
			Msg(2002062); // [Belchero] Even if you put the Relics aside, you must come back alive.

			Belchero.PlayAnim(25, bLoop: false).Facial("Idle.Angry");

			Msg(2002063); // [Belchero] Do you have any idea how much it costs to raise one of you to be full-fledged?
		}
		//---------------------------------------------------------------------
		//	MIA_2_003_80Return to the orphanage
		//	MIA_2_003_81"Return to the orphanage" (Move)
		//---------------------------------------------------------------------
		else if(EvNo < 200410)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2003136); // [Belchero] ...Listen. To search for you and Tiare, we even called out a Black Whistle.
			Msg(2003137); // [Belchero] You can imagine what became of the search costs, can't you?
			Msg(2003138); // [Belchero] From now on you have to earn plenty, or we'll be deep in the red. Remember that well.

			Belchero.Facial("Idle.Happy_EyeOpen");

			Msg_(2003139); // [Belchero] (Well, Habo refused the reward, so it turned out rather cheap.)
		}
		//---------------------------------------------------------------------
		//	MIA_2_004_10Search for materials together with Tiare
		//	MIA_2_004_20"Get materials together with Tiare"
		//	MIA_2_004_30"Clear the request together with Tiare"
		//	MIA_2_004_31"Clear the request together with Tiare" (Move)
		//	MIA_2_005_10Tiare is missing
		//---------------------------------------------------------------------
		else if(EvNo < 200520)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2004011); // [Belchero] ...Listen. Swiping Relics is strictly forbidden.

			Belchero.Facial("Idle.Amazed");

			Msg(2004012); // [Belchero] If I catch you in the act...

			Belchero.Facial("Idle.Normal");

			Msg(2004013); // [Belchero] At the very least, I’ll string you up naked!
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_20"Discover Tiare's Red Whistle"
		//---------------------------------------------------------------------
		else if(EvNo < 200530)
		{
			Belchero.Facial("Idle.Amazed");

			pause(); pause(); Adv.FadeIn();

			Belchero.PlayAnim(25, bLoop: false);

			Msg(2005023); // [Belchero] ...Sounds like they're forming a search party again.

			Belchero.StopAnim().PlayAnim(20).Facial("Idle.Angry_Close");

			Msg_(2005024);// [Belchero] ......

			Belchero.Facial("Idle.Normal");

			Msg(2005025); // [Belchero] Well, no use worrying about money now.
			Msg(2005026); // [Belchero] If they're found safe, we can just have them earn it later. Coming back alive matters most.
		}
		//---------------------------------------------------------------------
		//	MIA_2_005_30Return to the orphanage and talk to Jiruo
		//	MIA_2_005_31Return to the orphanage and talk to Jiruo (move)
		//	MIA_2_006_10Accept the promotion quest to Blue Whistle
		//	MIA_2_006_11Accept the promotion quest to Blue Whistle (move)
		//	MIA_2_006_20Complete the promotion quest to Blue Whistle
		//	MIA_2_006_30Promote to Blue Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200640)
		{
			pause(); pause(); Adv.FadeIn();

			Msg_(2005072);// [Belchero] ......

			Belchero.Facial("Idle.Amazed");

			Msg(2005073); // [Belchero] ...I always say it, don't I? If you die, it's a huge loss.

			Belchero.PlayAnim(24, bLoop: false).Facial("Idle.Angry_Close");

			Msg(2005074); // [Belchero] Why does this kind of thing keep happening only at our orphanage?
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_10Dangerous primeval creature investigation request
		//	MIA_2_007_11Decide to search for Tiare
		//	MIA_2_007_20"Discover a dangerous primeval creature"
		//---------------------------------------------------------------------
		else if(EvNo < 200710)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2006036); // [Belchero] ...Listen. From now on, I expect earnings befitting a Blue Whistle.
			Msg(2006037); // [Belchero] You're not allowed to put us in the red!
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_40Report on the primeval creatures and Tiare
		//	MIA_2_007_41Report on the primeval creatures and Tiare (move)
		//	MIA_2_007_50Accept the promotion quest to Moon Whistle
		//	MIA_2_007_51Accept the Moon Whistle promotion quest (move)
		//	MIA_2_007_60Promote to Moon Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200780)
		{
			pause(); pause(); Adv.FadeIn();

			// Note: If possible system-wise, the following lines, using the actual "sales level?" or
			//the "contribution?" parameter, I want to branch.
			// If a branch cannot be made, display only the (1) line.

			// (1) Branching line when sales are good
			if(true)
			{
				Msg(2007015); // [Belchero] Your earnings aren't bad. You haven't gone into the red, either...
				Msg(2007016); // [Belchero] You don't seem to be swiping any Relics, either.
				Msg(2007017); // [Belchero] Keep it up and make that money.
			}
			// (2) Branching line when sales are poor
			else
			{
//				Msg(2007018); // [Belchero] Your earnings are far too low for a Blue Whistle. Earn more.
//				Msg(2007019); // [Belchero] ...If this keeps up, you'll be strung up naked!
			}
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_80Nanachi's first appearance
		//---------------------------------------------------------------------
		else if(EvNo < 200781)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2007112); // [Belchero] It's been a while since a Moon Whistle appeared. But you...

			Belchero.Facial("Idle.Amazed");

			Msg(2007113); // [Belchero] You're not thinking of going independent and opening an orphanage, are you?

			Belchero.Facial("Idle.Normal");

			Msg(2007114); // [Belchero] If you want to focus on cave raiding, staying with us is the best.

			Belchero.Facial("Idle.Angry_Close");

			Msg_(2007115); // [Belchero] (I haven't even broken even yet. If you go independent, it'll be a huge loss...)
		}
		//---------------------------------------------------------------------
		//	MIA_2_007_81Nanachi's first appearance (move)
		//	MIA_2_008_10Accept the Black Whistle promotion quest
		//	MIA_2_008_11Accept the Black Whistle promotion quest (move)
		//	MIA_2_008_20Promote to Black Whistle
		//---------------------------------------------------------------------
		else if(EvNo < 200830)
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2007137); // [Belchero] ...Listen. If you get a recruitment offer from somewhere else...
			Msg(2007138); // [Belchero] Report it right away. Transfer fees and all the procedures are a hassle.
		}
		//---------------------------------------------------------------------
		//	MIA_2_008_30Reunion with best friend Tiare
		//	MIA_2_009_10Final battle with Tiare
		//	MIA_2_010_10Epilogue
		//---------------------------------------------------------------------
		else
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2008043); // [Belchero] Having a Black Whistle here brings all sorts of benefits to our orphanage too, you know.
			Msg(2008044); // [Belchero] I'll make your share of the rewards more generous, so don't say you're transferring. Understood?
		}

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Raul conversation
	//*************************************************************************
	void Common_TalkRaoul()
	{
		const int EvNo = GetEventNo();

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Raoul = Ctrl.SpawnActor(400, "0400Raoul");

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkRaoul.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Raoul);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		//---------------------------------------------------------------------
		//	MIA_2_001_30Listen to the explanation of the town facilities (system)
		//	MIA_2_002_10Spot a dangerous primeval creature
		//---------------------------------------------------------------------
		{
			pause(); pause(); Adv.FadeIn();

			Msg(2001069); // [Raul] In the end, the 4 of us had our first cave raid on the same day.

			Raoul.PlayAnim(1).Facial("Idle.Happy_EyeOpen");

			Msg(2001070); // [Raul] Feels like it took forever to get here.

			Raoul.PlayAnim(2).PlayAnim(5, bLoop: false).Facial("Idle.Painful");

			Msg(2001071); // [Raul] Man! I'm getting excited!

			Raoul.PlayAnim(1).Facial("Idle.Happy");

			Msg(2001072); // [Raul] I might suddenly find some incredible treasure and end up in the cave raiding history books!
		}

		Adv.OnEndEvent();
	}
//*****************************************************************************
//	MIA_3_014 Subquest arc: Forgotten Item 1
//	MIA_3_015 Subquest arc: Forgotten Item 2
//	MIA_3_016 Subquest arc: Forgotten Item 3
//*****************************************************************************
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	void Sub3014_TalkEvent()
	{
		switch(GetEvVal(EEventValue::SUB_LOST_AND_FOUND))
		{
			// MIA_3_014_10Forgotten-item retrieval request
			case 1:
				Sub301410_TalkKanoa();
				break;
			// MIA_3_014_20After lost item recovery
			case 2:
				Sub301411_TalkKanoa();
				break;
			// MIA_3_015_10Additional forgotten-item retrieval request
			case 3:
				Sub301510_TalkKanoa();
				break;
			// MIA_3_016_10Has not seen "Forgotten-item retrieval report"
			case 4:
				Sub301511_TalkKanoa();
				break;
			// MIA_3_016_10Forgotten-item retrieval report
			case 5:
				Sub301610_TalkKanoa();
				break;
			// MIA_3_016_11Hold in the classroom for a while
			case 6:
				Sub301611_TalkKanoa();
				break;
		}
	}
	//*************************************************************************
	//	MIA_3_014_10Forgotten-item retrieval request
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	Place: Belchero Orphanage
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: By accepting this quest on the quest board,
	//	 Kanoa inside the orphanage(A supporter) appears.
	//	 When you talk to that Kanoa, the next event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Kanoa conversation
	//-------------------------------------------------------------------------
	void Sub301410_TalkKanoa()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Kanoa = Ctrl.SpawnActor(490, "0491Kanoa");

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_S301410_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Kanoa);

		// C001 ---------------------------------------------------------------
		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(3014001); // [Kanoa] You... accepted my request?

		// C002 ---------------------------------------------------------------
		Kanoa.PlayAnim(1).Facial("Idle.Happy");

		Msg(3014002); // [Kanoa] Thank you for your help.

		// C003 ---------------------------------------------------------------
		Kanoa.PlayAnim(0).Facial("Idle.Normal");

		Msg(3014003); // [Kanoa] Right away, about the request...

		// C004 ---------------------------------------------------------------
		// Popup: Father's keepsake
		auto Pic2026 = Ctrl.SpawnPicture(2026, true).In();

		Msg(3014004); // [Kanoa] I want you to go find my father's keepsake.

		// C005 ---------------------------------------------------------------
		Pic2026.Out();

		Msg(3014005); // [Kanoa] It seems I dropped it the other day when I went cave raiding, and I can't find it no matter how I search.
		Msg(3014006); // [Kanoa] By the way, the sector where I went cave raiding is "***Undecided***". Could you search around there for me?

		// C007 ---------------------------------------------------------------
		Kanoa.PlayAnim(3).Facial("Idle.Painful");

		Msg(3014007); // [Kanoa] I sprained my foot on the cave raiding the other day... I can't go cave raiding now.

		// C008 ---------------------------------------------------------------
		Kanoa.PlayAnim(0).Facial("Idle.Normal");

		Msg(3014008); // [Kanoa] But I'm really glad you accepted the request. I can leave it to you without worry. I'm counting on you.

		// Accept quest: Kanoa's Forgotten Item
		Adv.QuestOrders(63);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_LOST_AND_FOUND, 2);

		// Encyclopedia Kanoa
		ReleaseCharacter(490, 0);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Kanoa conversation(Waiting for quest completion)
	//-------------------------------------------------------------------------
	void Sub301411_TalkKanoa()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Kanoa = Ctrl.SpawnActor(490, "0491Kanoa");

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_S301410_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Kanoa);

		// C001 ---------------------------------------------------------------

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(3014009); // [Kanoa] I want you to find my father's keepsake, which I dropped while cave raiding the other day.
		Msg(3014010); // [Kanoa] By the way, the sector I went cave raiding in is "***Undecided***". Could you search around there for me?

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_3_015_10Additional forgotten-item retrieval request
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	Place: Belchero Orphanage
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Find the specified item in the specified section, and
	//	 When you talk to Kanoa, the next event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Kanoa conversation
	//-------------------------------------------------------------------------
	void Sub301510_TalkKanoa()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Kanoa  = Ctrl.SpawnActor(490, "0491Kanoa");

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_S301410_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Kanoa);

		// C001 ---------------------------------------------------------------

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		Ctrl.SwitchCamera(1, false);
		Kanoa.Facial("Idle.Happy_EyeOpen");
		pause(); pause(); Adv.FadeIn();

		Msg(3015001); // [Kanoa] ...Thank you! You already found it for me?

		// C002 ---------------------------------------------------------------
		Kanoa.PlayAnim(1).Facial("Idle.Happy");

		Msg(3015002); // [Kanoa] As expected, a Moon Whistle isn't just for show!

		// C003 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Normal");

		Msg(3015003); // [Kanoa] Yes. I certainly received it...

		// Settle quest: Kanoa's Forgotten Item
		Adv.QuestClear(63);

		// C004 ---------------------------------------------------------------
		Kanoa.PlayAnim(2);

		Msg(3015004); // [Kanoa] ...Hmm?

		// C005 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Painful");

		Msg(3015005); // [Kanoa] Huh!? This isn't it!

		// C006 ---------------------------------------------------------------
		Kanoa.PlayAnim(0);

		Msg(3015006); // [Kanoa] It's the same kind I asked for, but it seems a little different.

		// C007 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Kanoa));
		Kanoa.SetPos(1.f);

		Player.Facial("Idle.Surprise_One");
		Ctrl.ExecSeq(SeqIn(Player, Kanoa), SeqIn(Kanoa, Player));
		Kanoa.PlayAnim(5, bLoop: false);

		Msg(3015007); // [Kanoa] The keepsake of my father I'm looking for has a small scratch, but this one doesn't...

		// C008 ---------------------------------------------------------------
		Player.Facial("Idle.Sad");

		Msg(3015008); // [Kanoa] Even though I had you go find it, it turned out to be something else...

		// C009 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Normal");

		Msg(3015009); // [Kanoa] I wonder where my father's keepsake has gone...

		// C010 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");

		Msg(3015010); // [Kanoa] Wait a minute...
		Msg(3015011); // [Kanoa] Back then, I heard the cry of a Crimson Splitjaw.

		// C011 ---------------------------------------------------------------
		Player.PlayAnim(15);

		Msg(3015012); // [Kanoa] That guy seems to eat Relics often, so maybe the Crimson Splitjaw ate it...

		// C012 ---------------------------------------------------------------
		Kanoa.StopAnim().PlayAnim(3).Facial("Idle.Painful").NoLook();

		Msg(3015013); // [Kanoa] Which would make retrieving it hard...

		// C013 ---------------------------------------------------------------
		Player.PlayAnim(0);
		Kanoa.PlayAnim(0).Facial("Idle.Normal").LookAt(Player);

		Msg(3015014); // [Kanoa] Ah, you're all set. The request is complete with this. Thank you.
		Msg(3015015); // [Kanoa] After this, I'll look for it when I go cave raiding.
		Msg(3015016); // [Kanoa] That is very precious to me, so I absolutely have to find it.
		Msg(3015017); // [Kanoa] But if a Crimson Splitjaw ate it, it's likely the 3rd Layer, where their nests are.
		Msg(3015018); // [Kanoa] It still looks like it'll be a long time before I can go to the 3rd Layer myself, but...
		Msg(3015019); // [Kanoa] I'll start by searching the 1st Layer.

		// C019 ---------------------------------------------------------------
		Kanoa.PlayAnim(3).Facial("Idle.Painful").NoLook();

		Msg(3015020); // [Kanoa] *sigh*

		// C020 ---------------------------------------------------------------
		Kanoa.PlayAnim(0).Facial("Idle.Normal").LookAt(Player);

		// Protagonist nod motion
		Adv.MsgClose();
		Player.PlayAnim(2).Facial("Idle.Talk");
		Adv.Wait(2.f);
		Player.PlayAnim(0).Facial("Idle.Normal");

		// C021 ---------------------------------------------------------------
		Msg(3015021); // [Kanoa] Eh!? Will you go look for it for me?

		// C022 ---------------------------------------------------------------
		Kanoa.PlayAnim(1).Facial("Idle.Happy");

		Msg(3015022); // [Kanoa] Really?! Thank you!

		// C023 ---------------------------------------------------------------
		Kanoa.PlayAnim(0).Facial("Idle.Normal");

		Msg(3015023); // [Kanoa] Ah, but are you sure? I hear the Crimson Splitjaw's nest is in an area called the Glass Layer...
		Msg(3015024); // [Kanoa] There's a high chance a Crimson Splitjaw is there, and Father's keepsake may not really be there.

		// C025 ---------------------------------------------------------------
		// Protagonist nod motion
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// Add item: music box
		MIAStatus::PlayerAddItem(4353, 1, false);
		// Accept quest: Kanoa's Forgotten Item 2
		Adv.QuestOrders(64);

		// C026 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Happy");

		Msg(3015025); // [Kanoa] I see. Thank you. You really are reliable.

		// C027 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Normal");

		Msg(3015026); // [Kanoa] I think it's dangerous, but be careful out there.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_LOST_AND_FOUND, 4);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Kanoa conversation(Waiting for quest completion)
	//-------------------------------------------------------------------------
	void Sub301511_TalkKanoa()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Kanoa = Ctrl.SpawnActor(490, "0491Kanoa");

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_S301410_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Kanoa);

		// C001 ---------------------------------------------------------------

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(3015027); // [Kanoa] Rumor says the Crimson Splitjaw's nest is in a sector called the Glass Layer.
		Msg(3015028); // [Kanoa] I want you to go there and look for my father's keepsake.

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_3_016_10Forgotten-item retrieval report
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	Place: Belchero Orphanage
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Find the specified item in the specified section, and
	//	 When you talk to Kanoa, the next event occurs.
	//*************************************************************************
	void Sub301610_TalkKanoa()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Kanoa  = Ctrl.SpawnActor(490, "0491Kanoa");

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_S301410_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Kanoa);

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(3016001); // [Kanoa] I'm glad you're safe! Were you all right?

		// C002 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Painful");

		Msg(3016002); // [Kanoa] As I thought, a Crimson Splitjaw...

		// C003 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Kanoa));
		Kanoa.SetPos(1.f);
		Kanoa.PlayAnim(2);
		Ctrl.ExecSeq(SeqIn(Player, Kanoa), SeqIn(Kanoa, Player));

		Msg(3016003); // [Kanoa] I'm sorry. Because of me, I put you in danger...

		// C004 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Normal");

		// Protagonist shakes head sideways.
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).WaitAnime();

		// C005 ---------------------------------------------------------------
		Kanoa.PlayAnim(0).Facial("Idle.Happy");

		Msg(3016004); // [Kanoa] Huh? Don't worry about it. Yeah. Thanks.

		// C006 ---------------------------------------------------------------
		Kanoa.PlayAnim(2).Facial("Idle.Painful");

		Msg(3016005); // [Kanoa] So... um...

		// C007 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Normal");

		Msg(3016006); // [Kanoa] Did you find my father's keepsake...?

		// C008 ---------------------------------------------------------------
		Kanoa.PlayAnim(0);

		// Protagonist, a motion like holding out a hand.
		Adv.MsgClose();
		Player.PlayAnim(9, bLoop: false).WaitAnime();

		// C009 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Happy");

		Msg(3016007); // [Kanoa] Yes! That's it!

		// C010 ---------------------------------------------------------------
		Kanoa.PlayAnim(1);

		Msg(3016008); // [Kanoa] No mistake. This scar really is Father's!

		// C010 ---------------------------------------------------------------
		Player.Facial("Idle.Happy");

		Msg(3016009); // [Kanoa] Thank you for finding it!

		// C011 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Kanoa.PlayAnim(0).Facial("Idle.Normal");

		Msg(3016010); // [Kanoa] This, you see. It's something my dad found while cave raiding.
		Msg(3016011); // [Kanoa] That day was my birthday, and he brought it back to give me as a present.
		Msg(3016012); // [Kanoa] So it's a very precious keepsake, and a protective charm as well.

		// C015 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Happy");

		Msg(3016013); // [Kanoa] That's why I just had to find it. Thank you so much!

		// C016 ---------------------------------------------------------------
		Kanoa.Facial("Idle.Normal");

		Msg(3016014); // [Kanoa] ...Yes. This is the reward. There isn't much, though.

		// Settle quest: Kanoa's Forgotten Item 2
		Adv.QuestClear(64);

		Msg(3016015); // [Kanoa] Also, once my leg injury heals, would you let me help you?
		Msg(3016016); // [Kanoa] It's not much of a thanks, but I want to repay you even a little.

		// C019 ---------------------------------------------------------------
		Player.Facial("Idle.Happy");
		Kanoa.Facial("Idle.Happy");

		Msg(3016017); // [Kanoa] Bye for now!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_LOST_AND_FOUND, 6);
/*
		// Delete the event Kanoa
		Adv.DestroyPreloadActor(TalkKanoa);
		TalkKanoa = nullptr;

		// Forgotten Item cleared
		EvCleared(EEventValue::SUB_LOST_AND_FOUND);
*/
		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_3_016_11Hold in the classroom for a while
	//*************************************************************************
	void Sub301611_TalkKanoa()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Kanoa  = Ctrl.SpawnActor(490, "0491Kanoa");

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_S301410_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Kanoa);

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		Ctrl.SwitchCamera(1, false);

		Kanoa.Facial("Idle.Happy");

		pause(); pause(); Adv.FadeIn();

		Msg(3016017); // [Kanoa] Bye for now!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_040In-progress generic conversation between Nat and Dorothea
	//*************************************************************************
	void Chr404010_TalkNatAndDoroth()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Nat    = Ctrl.SpawnActor(160, "0161Nat"     , true,  1.f);
		auto Doroth = Ctrl.SpawnActor(391, "0391Dorothea", true, -1.f);
		Doroth.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkNat.GetCameraName());

		// Bind to camera
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(1, Doroth);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		// MIA_4_040_10Excerpt of "Asked by Nat for help"

		Doroth.PlayAnim(1);

		Msg(4040016, 391); // [Dorothea] I'm all readied up!

		Doroth.PlayAnim(7).Facial("Idle.Happy");

		Msg(4040017, 391); // [Dorothea] Come on, let's go! Off to make a legend!

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Solitary Cave Raider's generic conversation
	//*************************************************************************
	void Sub300710_TalkRaider()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto SolitaryCaveRaider = Ctrl.SpawnActor(530, "0530SolitaryCaveRaider", true, 0.f);
		SolitaryCaveRaider.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvCam05_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, SolitaryCaveRaider);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		SolitaryCaveRaider.Facial("Idle.Happy_EyeOpen");
		pause(); pause(); Adv.FadeIn();

		Msg(3028021); // [Lone Cave Raider] If you need my help, call me anytime!

		Adv.OnEndEvent();
	}

}; // class DeepEvent80_COMMON
