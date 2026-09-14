# Blueprint resources

Start with the object that owns the behavior. Inventory changes, UI messages, world pickups, and database queries often involve different objects.

For a complete first build, follow [a visible startup message](first-mod.md), then [cook and package it](../info/packaging.md). To change existing content, use [replace one asset](replacement-mod.md).

## Editing workflow

1. Locate the Blueprint and inspect its parent class, implemented interfaces, components and defaults.
2. Find the event or function that owns the behavior. Inspect its callers and execution wires.
3. Make a small change. Preserve required parent calls and existing outputs.
4. Compile, resolve warnings, and save. Reopen the asset to check that connections persist.
5. Package only the intended assets and test the feature in the shipping game.

A sparse graph can represent inherited behavior, a data-only asset, or incomplete recovery. Check the parent and source evidence before assuming nodes are missing. Native function bodies are not reconstructed by adding Blueprint nodes.

## Learn the connections

- [Read and connect nodes](../guides/node-connections.md)
- [Find live game objects](../guides/object-map.md)
- [Events, interfaces and lifecycle](../guides/events-and-lifecycle.md)
- [Function recipes](../guides/function-recipes.md)
- [Items and world data](../guides/items-and-depth.md)
- [Dialogue and input](../guides/dialogue-and-input.md)

## Find a signature

The [API reference](../reference/README.md) lists reflected declarations. Use [function search](../reference/functions/README.md) to locate a function and follow its declaring type to find the correct target.
