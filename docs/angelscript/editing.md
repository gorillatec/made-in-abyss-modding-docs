# Edit or extend a script

## Change existing behavior

1. Locate the responsible class and function, then inspect its caller and parent implementation.
2. Identify the state it reads or writes: event progress, quest flags, inventory, actor references, or UI state.
3. Make one focused change. Preserve `Super::` calls when the parent performs required setup or cleanup.
4. Compare against an unmodified source copy and check imports and signatures.
5. Package the change, restart the game, and exercise the relevant map or scenario with a separate test save.

Implementing an empty hook is valid when you understand when it runs. Adding a function alone does not make the game call it.

## Add new behavior

Place a new `.as` file under `Script/`, following the existing folder and import conventions. Connect it to code that actually runs. An import makes a declaration available; it does not by itself execute arbitrary behavior.

Use exposed game APIs for engine interactions. A new script cannot supply a missing native implementation merely by declaring its name.

## State and cleanup

Pair UI or input changes with cleanup on every exit path. Consider interrupted events, player death, map transitions, and repeated entry. Test both the first invocation and subsequent invocations, especially when changing saved flags.
