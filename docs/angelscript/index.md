# AngelScript resources

The SDK's `Script/` tree contains editable `.as` source. Open files in a text editor; they are not Blueprint Event Graphs.

## Find the right file

| Location | Typical role |
| --- | --- |
| `Core/` | Shared event classes, utilities, widgets and support code |
| `Scenario/Map/` | Map-specific event setup and scenario connections |
| `Scenario/Deep/` | Deep in Abyss scenario logic |
| `Scenario/Hello/` | Hello Abyss scenario logic |
| `Scenario/EventBase.as` | Shared scenario support |
| `DebugMenu/` | Debug-menu declarations and behavior |
| `Examples/`, `Test/`, `Scenario/Sample/` | Examples and development code; not necessarily active in normal play |

Files with the same numeric suffix can serve different roles. Read a map script's imports to find the associated scenario. Then inspect its base class and the code that starts the event.

## Read before editing

Follow imports, inheritance, calls and persistent flags. Search both readers and writers of a variable. An empty event hook may be intended for a subclass, while an imported class may provide the actual behavior.

Keep identifiers, imports and reflected declarations intact unless changing them is part of the feature. Translated comments do not replace a review of the executable code.

[Edit a feature →](editing.md) · [Package script changes →](packaging.md)
