//*****************************************************************************
//	Map60 city of Orth
//
//	MIA_3_014 Subquest arc: Forgotten Item 1
//	MIA_4_051 Character Quest arc: Caravan Fleet 3
//*****************************************************************************
import Scenario.Map.MapEventBase;
import Scenario.Hello.HelloEvent60;
import Scenario.Deep.DeepEvent60;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEvent60 : MapEventBase
{
	//*************************************************************************
	//	variable
	//*************************************************************************
	private		UASEventActor	ShopStaff = nullptr;	// Shop clerk
	//*************************************************************************
	//	Process after component initialization
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OnPostInitializeComponents() override
	{
		PlayMapNo = 60;

		// Call parent function(required)
		Super::OnPostInitializeComponents();
	}
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup() override
	{
		// Helloarc
		if(IsHelloMode())
		{
			EventScript = HelloEvent60();
		}
		// Deeparc
		else
		{
			EventScript = DeepEvent60();
		}

		// Call parent function(required)
		Super::OnLevelSetup();
	}
	//*************************************************************************
	//	Orth town event
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void OrthEvent(const int Point, const int Floor) override
	{
		// Check if an event exists
		if(EventScript != nullptr)
		{
			if(EventScript.OrthEvent(GI.PlayEventNo, Point)) return;
		}

		switch(Point)
		{
			// 0: Belchero Orphanage
			case 0:
				ChangeMap(80, IsHelloMode() ? 2 : 3);
				break;
			// 1: Cave Raider Guild Headquarters
			case 1:
				OnExecEvent(n"ExecCaveUnion");
				break;
			// 2: Cave raiding tool shop
			case 2:
				OnExecEvent(n"ExecToolShop");
				break;
			// 3: Relic appraisal shop
			case 3:
				OnExecEvent(n"ExecAppraisalShop");
				break;
			// 4: Laffi's shop
			case 4:
				OnExecEvent(n"ExecLaffyShop");
				break;
			// 5: Caravan Fleet
			case 5:
				OnExecEvent(n"ExecCaravanShop");
				break;
			// 6: Abyss Gate
			case 6:
			{
				// Fast travel cost from Orth
				SetEvVal(EEventValue::FAST_TRAVEL_SATIETY, MIADatabase::GetFastTravelCost(Floor + 1).Satiety);

				ChangeFloor(Floor + 1);
				break;
			}
		}
	}
	//*************************************************************************
	//	Shop clerk reaction event
	//*************************************************************************
	UFUNCTION(BlueprintOverride)
	void ShopReactionEvent(const bool bIsBuy, const int ItemID) override
	{
		if(ShopStaff != nullptr)
		{
			ShopStaff.PlayAnim(bIsBuy ? 21 : 22, 0.25f, false);

			int VoiceNo = 0;

			// Laffi
			if(ShopStaff.ID == 110 && bIsBuy && (false
				|| ItemID == 4204 // Spices
				|| ItemID == 6040 // Mustard Steamed Bun
				|| ItemID == 6230 // Smoked fish
				|| ItemID == 6346 // Steamed Bird
				|| ItemID == 6612 // Adult rice ball
			)) VoiceNo = 1;

			ShopStaff.Human.ActionVoiceComponent.PlayVoice2D(VoiceNo);
		}
	}
	//*************************************************************************
	//	Cave Raider Guild Headquarters
	//*************************************************************************
	protected void ExecCaveUnion()
	{
		auto Ctrl = OnBeginEvent(false, true);

		// shop staff
		ShopStaff = Ctrl.SpawnActor(300, "0300UnionMember", true,  0.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		ShopStaff.SetLightScale(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 62, n"EvPos99");
		Ctrl.BindSwitcher(1, ShopStaff);
		Ctrl.SwitchCamera(1, false);

		// Shop background
		auto ShopBg = Ctrl.SpawnPicture(1003).Show();

		// Encyclopedia Cave Raider Guild member
		ReleaseCharacter(300, 0);

		// Cave Raider Guild headquarters initialization
		Widget.InitCaveUnionHeadquarters();

		Widget.ShowPushIcon(false);
		FadeIn();

		// "How may I help you?"
		PlaySystemSe(4);
		switch(FMath::RandRange(0, 2))
		{
			case 0:
				ShopMsg(300, MIAUI::GetSystemText("MSG_CAVE_UNION_00"), 13016, true);
				break;
			case 1:
				ShopMsg(300, MIAUI::GetSystemText("MSG_CAVE_UNION_01"), 13010, true);
				break;
			case 2:
				ShopMsg(300, MIAUI::GetSystemText("MSG_CAVE_UNION_02"), 13015, true);
				break;
		}
		MsgCloseUI();
		PlaySystemSe(0);

		Widget.SetCUHChoice(ECUHChoiceType::CCT_RequestOrder);

		// UIwait for process
		bIsPlayEvent = false;
		ShopStaff.SetMove(-1.2f).PlayAnim(2);;
		Widget.CloseMessage();
		while(Widget.IsScreenBusy()) pause();
		ShopStaff.SetMove(0.f).PlayAnim(1);;
		bIsPlayEvent = true;

		UASEventActorBase TalkActor;
		switch(FMath::RandRange(0, 2))
		{
			case 0:
				TalkActor = ShopMsg(300, MIAUI::GetSystemText("MSG_CAVE_UNION_10"), 13017);
				break;
			case 1:
				TalkActor = ShopMsg(300, MIAUI::GetSystemText("MSG_CAVE_UNION_11"), 13011);
				break;
			case 2:
				TalkActor = ShopMsg(300, MIAUI::GetSystemText("MSG_CAVE_UNION_12"), 13014);
				break;
		}
		WaitByeBye(TalkActor);

		Widget.CloseMessage();
		Widget.EndCaveUnionHeadquarters();

		// Completion check for quest "Town Request 1"
		if(EventScript != nullptr && !IsHelloMode() && CanClearQuest(40))
		{
			Ctrl.BlackOut(true);
			Widget.QuestWindow(40, true, IsMapOfAbyss(PlayMapNo), true);
			while(Widget.IsScreenBusy()) pause();
		}

		OnEndEvent();
		ShopStaff = nullptr;
		RecallPanel();
	}
	//*************************************************************************
	//	Cave raiding tool shop
	//*************************************************************************
	protected void ExecToolShop()
	{
		int Type = FMath::RandRange(0, 1);

		// Encyclopedia tool shop clerk
		ReleaseCharacter(310, 0);

		ExecShop(
			EShopKind::SK_ToolShop,
			// shop staff
			310, "0310Shopkeeper",
			// Shop background
			1006,
			// Shopkeeper greeting when entering
			Type == 0 ? "MSG_TOOL_SHOP_00" : "MSG_TOOL_SHOP_01",
			Type == 0 ? 13020 : 13025,
			// Clerk greeting for leaving after cancel
			"MSG_TOOL_SHOP_10", 13021,
			// Shopkeeper greeting when leaving after purchase
			"MSG_TOOL_SHOP_11", 13024,
			// shopBGM
			8
		);
	}
	//*************************************************************************
	//	Relic appraisal shop
	//*************************************************************************
	protected void ExecAppraisalShop()
	{
		int Type = FMath::RandRange(0, 1);

		// Encyclopedia Relic exchange staff
		ReleaseCharacter(350, 0);

		ExecShop(
			EShopKind::SK_RelicAppraisalOffice,
			// shop staff
			350, "0350ExchangeStaff",
			// Shop background
			1004,
			// Shopkeeper greeting when entering
			Type == 0 ? "MSG_APPRAISAL_SHOP_00" : "MSG_APPRAISAL_SHOP_01",
			Type == 0 ? 13030 : 13035,
			// Clerk greeting for leaving after cancel
			"MSG_APPRAISAL_SHOP_10", 13031,
			// Shopkeeper greeting when leaving after purchase
			"MSG_APPRAISAL_SHOP_11", 13034,
			// shopBGM
			8
		);
	}
	//*************************************************************************
	//	Laffi's shop
	//*************************************************************************
	protected void ExecLaffyShop()
	{
		// Encyclopedia Laffi
		ReleaseCharacter(110, 0);

		ExecShop(
			EShopKind::SK_LaffyShop,
			// shop staff
			110, "0110Laffy",
			// Shop background
			1014,
			// Shopkeeper greeting when entering
			"MSG_LAFFY_SHOP_00", 13040,
			// Clerk greeting for leaving after cancel
			"MSG_LAFFY_SHOP_10", 13043,
			// Shopkeeper greeting when leaving after purchase
			"MSG_LAFFY_SHOP_10", 13043,
			// shopBGM
			8
		);
	}
	//*************************************************************************
	//	Caravan Fleet
	//*************************************************************************
	protected void ExecCaravanShop()
	{
		// Notebook "Mio"
		ReleaseCharacter(220, 0);

		ExecShop(
			EShopKind::SK_FleetCaravan,
			// shop staff
			220, "0220Mio",
			// Shop background
			1007,
			// Shopkeeper greeting when entering
			"MSG_CARAVAN_SHOP_00", 4000,
			// Clerk greeting for leaving after cancel
			"MSG_CARAVAN_SHOP_10", 12102,
			// Shopkeeper greeting when leaving after purchase
			"MSG_CARAVAN_SHOP_10", 12102
		);
	}
	//*************************************************************************
	//	common shop process
	//
	//	@param	Kind		Shop type
	//	@param	StaffID		Shop staff characterID
	//	@param	StaffName	Clerk asset name
	//	@param	ShopBgNo	shop background number
	//	@param	InStaffMsg	Shopkeeper greeting when entering
	//	@param	InVoiceID	Voice number of the shopkeeper greeting when entering
	//	@param	OutStaffMsg	Clerk greeting for leaving after cancel
	//	@param	OutVoiceID	Voice number of the clerk greeting for leaving after cancel
	//	@param	BuyStaffMsg	Shopkeeper greeting when leaving after purchase
	//	@param	BuyVoiceID	Voice number of the shopkeeper greeting when leaving after purchase
	//	@param	BgmNo		BGMnumber
	//*************************************************************************
	protected void ExecShop(
		const EShopKind Kind,
		const int StaffID,
		const FString& StaffName,
		const int ShopBgNo,
		const FString& InStaffMsg,
		const int InVoiceID,
		const FString& OutStaffMsg,
		const int OutVoiceID,
		const FString& BuyStaffMsg,
		const int BuyVoiceID,
		const int BgmNo = -1
	) {
		auto Ctrl = OnBeginEvent(false, true);
		if(BgmNo != -1) StopBgm();

		// shop staff
		ShopStaff = Ctrl.SpawnActor(StaffID, StaffName, true, 0.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		if(Kind != EShopKind::SK_RelicAppraisalOffice) ShopStaff.SetLightScale(0.7f);
		else ShopStaff.SetLightScale(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, Kind == EShopKind::SK_RelicAppraisalOffice ? 63 : 62, n"EvPos99");
		Ctrl.BindSwitcher(1, ShopStaff);
		Ctrl.SwitchCamera(1, false);

		// Shop background
		auto ShopBg = Ctrl.SpawnPicture(ShopBgNo).Show();

		// shop initialization
		Widget.InitShop(Kind);

		// Visit the shop
		if(Kind == EShopKind::SK_LaffyShop) PlaySe(EEventSE::Store_Visit);

		if(BgmNo != -1) PlayBgm(BgmNo);
		Widget.ShowPushIcon(false);
		FadeIn();

		// Cave raiding tool shop
		// Laffi's shop
		// Caravan Fleet
		if(Kind != EShopKind::SK_RelicAppraisalOffice)
		{
			int Csr = 0;
			TArray<FText> Texts;
			Texts.Add(MIAUI::GetSystemText("SHOP_BUY"));
			Texts.Add(MIAUI::GetSystemText("SHOP_SELL"));

			// Welcome
			PlaySystemSe(4);
			ShopIn(Kind, ShopStaff, StaffID, InStaffMsg, InVoiceID);
			MsgCloseUI();

			while(true)
			{
				Csr = Choice(Texts, Csr, true);
				// Cancel
				if(Csr == -1)
				{
					break;
				}
				// Purchase
				else if(Csr == 0)
				{
					Widget.SetShopAction(EShopActionKind::SAK_Buy);
					// Laffi's shop
					if(Kind == EShopKind::SK_LaffyShop) ShopStaff.PlayAnim(24);
					// Caravan Fleet
					else if(Kind == EShopKind::SK_FleetCaravan) ShopStaff.PlayAnim(24);
				}
				// sell
				else if(Csr == 1)
				{
					Widget.SetShopAction(EShopActionKind::SAK_Sell);
					// Laffi's shop
					if(Kind == EShopKind::SK_LaffyShop) ShopStaff.PlayAnim(25);
					// Caravan Fleet
					else if(Kind == EShopKind::SK_FleetCaravan) ShopStaff.PlayAnim(24);
				}

				// Cave raiding tool shop
				if(Kind == EShopKind::SK_ToolShop) ShopStaff.PlayAnim(1);

				// UIwait for process
				bIsPlayEvent = false;
				ShopStaff.SetMove(-1.2f);
				Widget.CloseMessage();
				while(Widget.IsScreenBusy()) pause();
				ShopStaff.SetMove(0.f).PlayAnim(Kind== EShopKind::SK_ToolShop ? 0 : 23);
				bIsPlayEvent = true;

				ShopMsg(StaffID, MIAUI::GetSystemText(InStaffMsg), 0);
			}
		}
		// Relic appraisal shop
		else
		{
			// Welcome
			PlaySystemSe(4);
			ShopMsg(StaffID, MIAUI::GetSystemText(InStaffMsg), InVoiceID, true);
			MsgCloseUI();

			PlaySystemSe(0);
			ShopStaff.SetMove(-1.f);
			Widget.ShowPushIcon(false);
			Widget.CloseMessage();
			PlaySystemSe(5);

			// sell
			bIsPlayEvent = false;
			Widget.SetShopAction(EShopActionKind::SAK_Sell);
			ShopStaff.PlayAnim(1);
			// UIwait for process
			while(Widget.IsScreenBusy()) pause();
			ShopStaff.Show().SetMove(0.f);
			bIsPlayEvent = true;
		}

		if(Kind != EShopKind::SK_LaffyShop)
		{
			// Cave raiding tool shop
			if(Kind == EShopKind::SK_ToolShop) ShopStaff.PlayAnim(20);
			// Relic appraisal shop
			else if(Kind == EShopKind::SK_RelicAppraisalOffice) ShopStaff.PlayAnim(4);
			// Caravan Fleet
			else if(Kind == EShopKind::SK_FleetCaravan) ShopStaff.PlayAnim(7);

			// If not purchased
			if(!Widget.IsShopBought())
			{
				ShopOut(Kind, StaffID, OutStaffMsg, OutVoiceID);
			}
			// In the case of a purchase
			else
			{
				ShopOut(Kind, StaffID, BuyStaffMsg, BuyVoiceID);
			}
		}
		else
		{
			// Laffi's shop is common for unpurchased and purchased
			ShopStaff.PlayAnim(7);
			ShopOut(Kind, StaffID, OutStaffMsg, OutVoiceID);
		}

		Widget.CloseMessage();
		Widget.EndShop();

		OnEndEvent();
		ShopStaff = nullptr;
		RecallPanel();
	}
	//*************************************************************************
	//	Shop start
	//
	//	@param	Kind		Shop type
	//	@param	StaffID		Shop staff characterID
	//	@param	StaffMsg	Shopkeeper greeting text
	//	@param	VoiceID		Shopkeeper greeting voice number
	//*************************************************************************
	protected void ShopIn(
		const EShopKind Kind,
		UASEventActor Staff,
		const int StaffID,
		const FString& StaffMsg,
		const int VoiceID
	) {
		// MIA_4_051_10 Buy overseas items from Mio
		if(true
			&& Kind == EShopKind::SK_FleetCaravan
			&& !GetEvFlag(EEventFlag::LOOK_FLEET_CARAVAN)
		) {
			Chr405110_ShopIn(Staff);
		}
		else ShopMsg(StaffID, MIAUI::GetSystemText(StaffMsg), VoiceID);
	}
	//*************************************************************************
	//	Shop end
	//
	//	@param	Kind		Shop type
	//	@param	StaffID		Shop staff characterID
	//	@param	StaffMsg	Shopkeeper greeting text
	//	@param	VoiceID		Shopkeeper greeting voice number
	//*************************************************************************
	protected void ShopOut(
		const EShopKind Kind,
		const int StaffID,
		const FString& StaffMsg,
		const int VoiceID
	) {
		// MIA_4_051_10 Buy overseas items from Mio
		if(true
			&& Kind == EShopKind::SK_FleetCaravan
			&& !GetEvFlag(EEventFlag::LOOK_FLEET_CARAVAN)
		) {
			Chr405110_ShopOut();
		}
		else
		{
			auto TalkActor = ShopMsg(StaffID, MIAUI::GetSystemText(StaffMsg), VoiceID);
			WaitByeBye(TalkActor);
		}
	}
	//*************************************************************************
	//	Wait for voice at shop end
	//*************************************************************************
	protected void WaitByeBye(UASEventActorBase TalkActor)
	{
		// If there is no voice
		if(TalkActor == nullptr)
		{
			Wait(1.5f);
			return;
		}
		// If there is voice
		while(true)
		{
			pause();
			if(false
				// Voice ended
				|| !TalkActor.IsPlayingVoice()
				// Cancel was pressed
				|| PC.IsRegdButtonPressed(EKeyStateAssign::PAD_CANCEL)
			) break;
		}
		TalkActor.StopVoice();
		Wait(0.5f);
	}
//*****************************************************************************
//	MIA_4_051 Character Quest arc: Caravan Fleet 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_051_10 Buy overseas items from Mio
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Caravan Fleet
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Caravan Fleet, or the Caravan Fleet's
	//	 Talk to Mio and this event occurs.
	//
	//	* For this event, overseas item purchases
	//	 Assumed to always occur when the conditions allow it.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Shop start
	//-------------------------------------------------------------------------
	void Chr405110_ShopIn(UASEventActor Staff)
	{
		FMIAEventMessage MsgInfo;

		// [Mio] Are you interested in goods from overseas?
		Staff.PlayAnim(1);
		MsgInfo = MIADatabase::GetEventMessage(4051001);
		ShopMsg(MsgInfo.CharaID, MsgInfo.Message, MsgInfo.Voice, true);

		// [Mio] If our fleet's cargo will do, I don't mind selling it.
		Staff.PlayAnim(0);
		MsgInfo = MIADatabase::GetEventMessage(4051002);
		ShopMsg(MsgInfo.CharaID, MsgInfo.Message, MsgInfo.Voice);
	}
	//-------------------------------------------------------------------------
	//	Shop end
	//-------------------------------------------------------------------------
	void Chr405110_ShopOut()
	{
		FMIAEventMessage MsgInfo;

		// [Mio] If you're interested in foreign goods, come by again.
		MsgInfo = MIADatabase::GetEventMessage(4051003);
		auto TalkActor = ShopMsg(MsgInfo.CharaID, MsgInfo.Message, MsgInfo.Voice);
		WaitByeBye(TalkActor);

		SetEvFlag(EEventFlag::LOOK_FLEET_CARAVAN);
	}

}; // class MapEvent60
