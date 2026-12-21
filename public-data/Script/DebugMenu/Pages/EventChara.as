//*****************************************************************************
//	event play(Chara)
//*****************************************************************************
import DebugMenu.Pages.EventBase;

class DebugMenuPageEventChara : DebugMenuPageEventBase
{
	/** Constructor */
	DebugMenuPageEventChara()
	{
		auto GI = GameInst();
		if(GI == nullptr) return;

		// Add to event list
		AddEventLit("Chara", "Character quest");
	}

}; // class DebugMenuPageEventChara : DebugMenuPageEventBase
