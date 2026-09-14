# Events, interfaces, and object lifetime

[Docs home](../README.md) · [Dialogue and input](dialogue-and-input.md)

A function called `OnSomething` is not automatically an event you can subscribe to. First identify whether it is a function override, an interface method, or a multicast delegate property.

## A delegate connects a specific sender to your callback

[AMIAPlayerController](../reference/MadeInAbyss/MIAPlayerController.md) declares a `BlueprintAssignable` property named `OnPossessedDelegate`. Its [delegate type](../reference/MadeInAbyss/MIAOnPossessedDelegateDelegate.md) supplies one parameter: `APawn* newPawn`.

Example wiring in your mod actor:

```text
Acquire the live MIAPlayerController
  → Bind Event to OnPossessedDelegate
      Target = that controller
      Event  = your HandlePossession(newPawn) callback

HandlePossession(newPawn)
  → Cast newPawn to MIAPlayerBase
  → Refresh your stored player reference on success
```

Also read the current controlled pawn when you first bind; the player may already have been possessed before your mod started. A subscription does not replay past notifications.

Bind once per sender instance. When the sender changes or your mod ends, unbind your own callback from the old sender. Avoid clearing all listeners, because the game or another mod may use the same delegate.

## An override changes the receiving instance

`MIAPlayerBase.BP_OnUpdateLifeGauge` is a Blueprint implementation event. Overriding it in a new child Blueprint defines behavior for instances of that child. It does not intercept the event on the already spawned game player.

Similarly, naming an event in your ModActor `OnPressedOK` does not connect it to the controller. Matching the name is not a subscription. The runtime must call your object, or your object must bind to an exposed dispatcher.

## An interface is a contract

The backpack component implements [MIABagInterface](../reference/MadeInAbyss/MIABagInterface.md). This provides a useful chain:

```text
MIAPlayerBase instance
  → GetBackPackComponent()
  → valid backpack component
  → MIABagInterface.GetItems() on that component
  → TArray<FMIAItem>
```

Interface functions may expose return values, so an override can appear as a function implementation rather than a red event node. The method’s exact declaration remains the guide to its parameters.

## Asynchronous functions add a completion connection

[UMIAAsyncLoadModularCharacter](../reference/MadeInAbyss/MIAAsyncLoadModularCharacter.md) derives from `UBlueprintAsyncActionBase`. Its factories take a live modular-character component and return the async action object. The class exposes a `Completed` delegate with no parameters.

```mermaid
%%{init: {"themeVariables": {"fontSize": "18px"}, "flowchart": {"useMaxWidth": false, "htmlLabels": true, "nodeSpacing": 24, "rankSpacing": 38}}}%%
flowchart TD
    PLAYER[Live MIAPlayerBase] --> COMP[Inherited ModularCharacterComponent]
    COMP --> REQUEST[AsyncChangeCostumeById with costume part and parts ID]
    REQUEST --> ACTION[MIAAsyncLoadModularCharacter action]
    ACTION -. Completed notification .-> CONTINUE[Work that needs the changed mesh]
```

This diagram records the declared request/component/completion relationships. If Unreal presents the factory as an async graph node, connect dependent work to its completion execution output. If it is exposed as an ordinary factory in your graph, inspect the returned object’s delegate and activation path before wiring it as if it were synchronous. The header dump does not reveal its loading, failure, cancellation, or activation implementation.

Do not use a fixed delay as evidence that loading completed. A delay only proves that time passed. In the SDK editor stubs, a factory can return null and never signal completion.

## Lifetimes matter more than variable names

| Object / data | How to manage your reference |
| --- | --- |
| Player controller | Refresh after travel or controller replacement; check validity before use |
| Possessed pawn | Refresh after possession; a controller can outlive its pawn |
| Widget | Keep one reference while visible; clear it after removal and cleanup |
| Actor component | Obtain it from the current live owner; do not carry a stale component across pawn replacement |
| Struct returned from a query | Treat as a value snapshot; editing it does not automatically write back to its source object |
| Async action | Tie completion work to the correct action and ensure its owner is still relevant |
| UE4SS hook parameter wrappers | In the existing balloon bridge, copy needed values during the callback before scheduling later work |

Use events or a bounded timer for “try again after startup.” Avoid synchronous loops waiting for a pawn, widget, animation, or busy flag. Such a loop blocks the game thread that must update those conditions.
