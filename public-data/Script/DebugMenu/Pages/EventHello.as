//*****************************************************************************
//	event play(Hello)
//*****************************************************************************
import DebugMenu.Pages.EventBase;

class DebugMenuPageEventHello : DebugMenuPageEventBase
{
	/** Constructor */
	DebugMenuPageEventHello()
	{
		auto GI = GameInst();
		if(GI == nullptr) return;

		// Add to event list
		AddEventLit("Hello", "Hello");
	}

}; // class DebugMenuPageEventHello : DebugMenuPageEventBase
