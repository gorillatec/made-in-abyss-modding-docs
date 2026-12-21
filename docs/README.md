# Build your next Abyss mod

Reference material and practical workflows for **Made in Abyss: Binary Star Falling into Darkness**, using the recovered **Unreal Engine 4.25.4** SDK.

<div class="grid cards" markdown>

- **Get started**

    Set up the SDK and understand what it provides.

    [Setup guide →](info/setup.md)

- **Blueprint resources**

    Find the right object, connect nodes, and add behavior.

    [Blueprint workflow →](blueprints/index.md)

- **AngelScript resources**

    Navigate scenario scripts, edit existing features, and package changes.

    [Script workflow →](angelscript/index.md)

- **Game data & API**

    Look up identifiers, types, parameters, and relationships.

    [Browse game data →](catalog/index.md) · [Search the API →](reference/README.md)

</div>

## Search the recovered SDK

Use <a href="Documentation/RecoveredBindings/classes.html">the interactive class reference</a> to follow inheritance, browse inherited members and open recovered native evidence. The <a href="Documentation/Native522/index.html">native method browser</a> includes recovered C++, decompiler output and implementation notes. Use the search box at the top of this site for the guides and existing reference pages.

The recovery browsers identify editor adapters and methods that remain unverified. Browse the <a href="Documentation/GameplayNative/index.html">gameplay recovery notes</a> for test coverage and limits.

## Choose a starting point

| Goal | Start here |
| --- | --- |
| Add behavior to a Blueprint | [Blueprint workflow](blueprints/index.md) |
| Change a map event or scenario | [AngelScript layout](angelscript/index.md) |
| Find an item or map identifier | [Game data](catalog/index.md) |
| Understand a function's inputs and target | [Reading nodes](guides/node-connections.md) |
| Build a distributable mod | [Packaging and testing](info/packaging.md) |

The SDK contains recovered assets and reference implementations. Some graphs and native bodies are incomplete. Use the [scope guide](info/scope.md) to distinguish editable content from behavior that must be tested in the game.
