# Package and test a mod

## Asset mods

Cook intended mod assets with the compatible Unreal version. Preserve package paths when replacing existing content; use a distinct namespace for newly added assets. Review dependencies before packaging so an example does not pull unrelated recovered assets into the release.

Do not package the entire SDK. Native reference stubs, editor helpers, temporary assets and reconstructed shells are not automatically suitable game replacements.

## Script mods

See [AngelScript packaging](../angelscript/packaging.md) for mount paths, source overlays and launch requirements.

## Release checklist

- Check the mod in a clean installation with the intended game version.
- Exercise the changed feature, transitions and repeat use; check saving where relevant.
- Test removal and document any save-state effects.
- List required loaders, launch options, installation steps and known conflicts.
- Include only files you intend to distribute and have permission to share.

Document what was tested. Distinguish editor compilation, successful loading and correct gameplay behavior.
