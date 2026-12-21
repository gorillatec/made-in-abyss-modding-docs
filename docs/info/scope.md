# SDK scope

This SDK is a reconstructed modding project based on the shipped game. The original developer project is unavailable.

| Resource | What it tells you | What it does not guarantee |
| --- | --- | --- |
| Native declaration | Names, parameter types, inheritance and reflected flags | The original native implementation |
| Reconstructed native method | A reviewed C++ representation of observed native behavior | Equivalence on untested inputs or live multiplayer |
| SDK adapter | An editor-friendly implementation with documented substitutions for unavailable runtime state | Complete retail behavior |
| Recovered Blueprint graph | Available editable nodes and connections | Complete original behavior or successful gameplay |
| Reference shell | Known parent, properties and signatures | A functional replacement for the shipped asset |
| AngelScript source | The script's readable logic | That every scenario has been tested with modified source |
| Data record | Stored fields and identifiers | Context-dependent runtime values |

Compile changes in the editor and test them in the game. A successful compile does not prove quest progression, saving, combat, or transitions behave correctly.

Do not distribute reference shells as replacements for working game assets unless that replacement is intentional and tested. This documentation does not grant redistribution rights to game assets, source, or third-party material.
