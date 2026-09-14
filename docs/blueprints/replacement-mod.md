# Replace one existing asset

A replacement occupies the same virtual package path as an original asset. Start with one texture or another small asset before replacing a large Blueprint or map.

## Find the exact original

Inspect the effective package in FModel, including official patches. Record its package path, object name, asset type and relevant properties. The [PalDocs replacement workflow](https://github.com/Dytser/PalDocs/blob/master/docs/asset-swapping/PackagingInUE5.md) likewise depends on matching original folders and names.

These paths are **illustrative**, not a claim that this texture exists in the game:

| Location | Example |
| --- | --- |
| Package | `/Game/Environment/Trees/Textures/T_Bark` |
| Object | `Texture2D'/Game/Environment/Trees/Textures/T_Bark.T_Bark'` |
| SDK file | `Content/Environment/Trees/Textures/T_Bark.uasset` |
| Pak destination | `../../../MadeInAbyss-BSFD/Content/Environment/Trees/Textures/T_Bark.uasset` |

Substitute the actual path you inspected. Do not add another `Content/` folder inside the Content Browser root or move a replacement under `Content/Mods/`.

## Make the change

Edit or reimport the recovered editable asset in place if available. Otherwise recreate the appropriate asset type at the original location. For an edited image, import it through the Content Browser, retain its exact asset name, and review its texture settings.

Compare **sRGB**, **Compression Settings**, **Texture Group**, alpha usage and mip settings with available original metadata. Color, normal and packed mask textures have different requirements. Preserve a material's original blend mode and channel meanings unless changing them is your purpose; do not apply a generic transparency recipe to every material.

A texture-only change generally does not require shipping its unchanged material or mesh. A new material reference, however, requires that new material and its new dependencies to be available in the game.

## Cook, select and install

1. Follow the UE4.25.4 settings in [the packaging guide](../info/packaging.md).
2. Cook the directory containing your replacement and check the result.
3. Copy only the intended cooked package and its companions into a separate staging folder at the original game path.
4. List those files explicitly in the UnrealPak response file. Exclude other files that happened to be cooked.
5. Build `BarkChange_P.pak`, inspect its listing, and install it in the game's `Content/Paks/` directory.
6. Restart and visit where that exact asset is used. Check close-up and distant views if you changed mip behavior.

The `_P` patch-pak convention does not merge conflicting assets or guarantee priority over every other mod. Test against the official patch and any mods you intend to support. Remove your pak to check that the original appearance returns.

## Replacing behavior is a larger change

A DataTable replacement typically replaces the whole table package, not a single row. A Blueprint or world replacement can also displace more behavior than the edit you intended. Two paks targeting the same package need a compatibility solution; changing their order only chooses a winner.

Before shipping a recovered Blueprint, review its limitations and test the original behaviors you expect it to retain. For a small addition, consider a [separate loaded mod actor](first-mod.md) or an appropriate UE4SS hook.
