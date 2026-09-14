# Set up the SDK

1. Install **Unreal Engine 4.25.4** and a compatible Windows C++ build toolchain. Unreal's C++ tooling may also require the matching Windows SDK and .NET Framework developer components.
2. Extract the SDK release into a working folder. Keep a separate unmodified copy for comparison.
3. Open `MadeInAbyss_SDK.uproject`. If Unreal requests a module rebuild, build the project's Editor target for Win64 Development with the compatible toolchain.
4. If compilation fails, inspect the first build error. A missing dependency, incompatible engine version, and a C++ compile error require different fixes.
5. Open a supplied asset and inspect its parent class and dependencies before making changes.

## Project layout

| Folder | Purpose |
| --- | --- |
| `Content/` | Game-relative asset packages and mod examples |
| `Script/` | Editable AngelScript source, where included in the release |
| `Source/<Module>/Public/` | Native declarations available to other modules |
| `Source/<Module>/Private/` | Module implementation and reference stubs |
| `Plugins/` | Required plugin modules and their content |
| `Config/` | Unreal project settings |

Unreal's `/Game/` asset root corresponds to `Content/`. Preserve an existing asset's package path when deliberately replacing it. Place new mod assets in a distinct folder to avoid accidental collisions.

## Before editing

Use version control for your changes. Record the engine version and game version used for testing. Do not copy `Saved/`, `Intermediate/`, or generated build caches into a mod release.
