# Dialogue, gamepad input, and closing cleanly

[Docs home](../README.md) · [Events and lifecycle](events-and-lifecycle.md)

A one-message note has two independent responsibilities: displaying text and owning a temporary input state. Drawing a widget alone does not stop the player from moving.

## Existing game dialogue

The headers explicitly expose this reference chain:

```text
Live MIAPlayerController
  → EventPartsWidget (MIAEventWidget instance)
  → OpenMessage(InName, InMessage, InOption)
```

[OpenMessage](../reference/MadeInAbyss/MIAEventWidget.md#fn-openmessage), `IsMessageBusy`, `HideMessageWindow`, and `ShowPushIcon` are Blueprint-implemented functions on [MIAEventWidget](../reference/MadeInAbyss/MIAEventWidget.md). The rendered widget tree and behavior live in the shipped Blueprint subclass. Creating the bare native `MIAEventWidget` does not supply the game’s bubble background or accent.

| Connection | What is known | What still needs observing in the game |
| --- | --- | --- |
| Controller → EventPartsWidget | The typed property is declared | When the game constructs/replaces it |
| Widget → OpenMessage | Shipped `Msg` uses option `0` normally and `2` for fast/forward/skip; `ShopMsg` uses `2` | The complete widget implementation and setup required by a standalone mod |
| Widget → IsMessageBusy | A callable Blueprint event returning bool exists | Whether it means animation, unread text, waiting for input, or another phase |
| Widget → HideMessageWindow | A callable Blueprint event exists | How it participates in the game’s normal close sequence |
| Widget → OnCheckClosedMenu | A multicast delegate is declared | Whether and when a particular dialogue path broadcasts it |

Do not assume `OnCheckClosedMenu` is a universal message-dismissed callback. The native dump does not contain the Blueprint graphs needed to establish that contract. Likewise, a returned bool from `SetWidgetPause` does not document every side effect of that game override.

The recovered shipped dialogue script now establishes a concrete sequence: clear/open the message, manage voice and backlog, wait for mapped input while yielding, then call `EventHelpOut` and `CloseMessage`. The controller/event setup required to invoke that sequence independently from a mod still needs testing. A native declaration alone does not provide the widget implementation.

## A widget you own

For a custom one-page note, give your working-copy widget a text field, a Next button, and one shared close event. In this design, `ShowNote` and `CloseNote` are **names you create**, not SDK functions.

```mermaid
%%{init: {"themeVariables": {"fontSize": "18px"}, "flowchart": {"useMaxWidth": false, "htmlLabels": true, "nodeSpacing": 24, "rankSpacing": 38}}}%%
flowchart TD
    REQUEST[Confirmed note request] --> CREATE[Create and show your widget]
    CREATE --> READY{Widget valid and in viewport?}
    READY -->|Yes| ACQUIRE[Acquire this note's input ownership once]
    ACQUIRE --> DISPLAY[Read one message]
    DISPLAY --> BUTTON[Next button clicked]
    DISPLAY --> CONFIRM[Mapped confirm released after opening, then pressed]
    BUTTON --> CLOSE[CloseNote once]
    CONFIRM --> CLOSE
    CLOSE --> RELEASE[Release this note's input changes]
    RELEASE --> REMOVE[Remove widget and clear its reference]
    READY -->|No| ABORT[Abort without acquiring a lock]
```

Waiting for the opening confirm press to be released prevents the pickup button from immediately dismissing the new note. A short time delay by itself does not establish that release.

## Mapped gamepad input

The live [MIAPlayerController](../reference/MadeInAbyss/MIAPlayerController.md) exposes `IsButtonPressed`, `IsButtonReleased`, `IsButtonRepeated`, `IsRegdButtonPressed`, and related queries. The first group accepts [EKeyStateAssign](../reference/MadeInAbyss/EKeyStateAssign.md), which includes `PAD_OK` and `PAD_CANCEL`.

For a note-only polling route, once per input update while the note is open:

1. If the opening action is still held, query `IsButtonReleased(PAD_OK)` to arm dismissal when it ends. If your verified input route already knows that action ended before the note opened, arm immediately instead of waiting for a release event that already happened.
2. Once armed, query `IsButtonPressed(PAD_OK)` and route it to the same `CloseNote` event as the visible Next button.
3. Stop reading for that note after closing; do not keep a hidden widget reacting to input.

This uses the controller’s semantic assignment instead of assuming a physical A/Cross/Enter mapping. It is **example wiring**: polling queries does not consume input, and the game’s input state must still be updated before you read it. A custom widget or lock can change which input paths continue to run. Confirm the order in your game integration.

`PauseUserWidget` uses a different enum, [EButtonAssign](../reference/MadeInAbyss/EButtonAssign.md), for many of its methods. Do not pass an integer cast of `EKeyStateAssign` in its place. [PauseUserWidget](../reference/MadeInAbyss/PauseUserWidget.md) also exposes key-state and analog helpers, but its class name alone does not mean a widget pauses the game.

## Lock ownership and release

These engine methods do not promise to block every game-specific action, such as attacks, menu shortcuts, or custom movement code. Full modal control needs a verified input route and focus policy. `Disable Input`, `Set Input Mode UI Only`, and global game pause are not interchangeable operations; each can also stop the confirm route you expected to close the note.

The existing BalloonLetters mod uses a separate controller/pawn input integration. Reproducing only a visual widget from that mod will not reproduce its control lock. See its adjacent control implementation for that project’s actual handling; it has not been inserted into the bare SDK.

Use a single cleanup route for Next, cancellation, widget loss, and the mod actor’s EndPlay. Release only state acquired by the note, remove its widget, and clear its reference. During travel or possession changes, use the stored controller reference only while valid and cancel the old note. Do not run a blocking `while IsMessageBusy` loop: it prevents the frame updates needed to change that value.
