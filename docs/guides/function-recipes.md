# Function connection recipes

[Docs home](../README.md) · [Search every function](../reference/functions/README.md)

These are small connection patterns assembled from the current headers. Exact inputs and native names are linked. They show the data flow you can build; they do not assert undocumented internal call order or game-side side effects.

## Read player health

```text
Get Player Pawn(0)
  → Cast to MIAPlayerBase
  → inherited MIACharacterBase.GetHealth()
  → your health text

The same player reference
  → inherited MIACharacterBase.GetMaxHealth()
  → your maximum-health text
```

Both getters are on [MIACharacterBase](../reference/MadeInAbyss/MIACharacterBase.md). For a normalized gauge, [MIAStatusFunctionLibrary.CalcHealthRate](../reference/MadeInAbyss/MIAStatusFunctionLibrary.md#fn-calchealthrate) accepts `Health` and `MaxHealth`. Its game-side edge-case handling is not reconstructed; handle unavailable or zero maximum health in your UI.

## List backpack items and their names

```text
Player.GetBackPackComponent()
  → MIABagInterface.GetItems() on that component
  → ForEach FMIAItem
      → Break FMIAItem: ID, Num, Work
      → MIADatabaseFunctionLibrary.GetItemName(ID)
      → a row in your inventory display
```

Follow [FMIAItem](../reference/MadeInAbyss/MIAItem.md) to see its other producers and consumers. Keep the distinction between item ID and bag-slot index. `MIABagInterface.GetItemByIndex` expects an index; `GetHaveItemNum` expects an ID. Editing a returned array does not automatically modify the live bag.

## Get a map label

```text
LibLevel.GetMapIdByName(WorldContext)
  → current map ID
  → MIADatabaseFunctionLibrary.GetMIAMapName(ID, SubId)
  → label text
```

The `SubId` must come from a known valid map context. [GetMIAMapInfomation](../reference/MadeInAbyss/MIADatabaseFunctionLibrary.md#fn-getmiamapinfomation) returns more fields when you need them. The signatures do not establish that `SubId = 0` works for every map.

## Use map markers

```text
World context + map ID
  → MIAMappingFunctionLibrary.GetMarkingPointsForMiniMap(...)
  → TArray<FMIAMarkingPointInfo>
  → process each point in your own display
```

[MIAMappingFunctionLibrary](../reference/MadeInAbyss/MIAMappingFunctionLibrary.md) also declares `IsVisibleMarkingPoint`, `GetMarkingPointType`, and detail-map queries that take those records. Read [FMIAMarkingPointInfo](../reference/MadeInAbyss/MIAMarkingPointInfo.md) for the declared fields and accepting functions. Querying or displaying a marker is separate from adding/removing saved stamps.

## Follow a combat calculation

```text
Attacker + target + collision component
  → MIABattleFunctionLibrary.CalcAttackResultFromMeleeWeapon
  → FAttackResult output
  → GetDamageTypeFromAttackResult with ExtraDamageTypeClass
  → FMIADamageType output
```

[MIABattleFunctionLibrary](../reference/MadeInAbyss/MIABattleFunctionLibrary.md) declares that type flow. Calculating an attack result does not establish that damage was applied. The recovered editor adapters leave some combat modifiers incomplete, so check the method's evidence and the surrounding ability pipeline.

For an already valid gameplay effect container, [MIABlueprintLibrary.AddTargetsToEffectContainerSpec](../reference/MadeInAbyss/MIABlueprintLibrary.md#fn-addtargetstoeffectcontainerspec) returns a container value that can feed [ApplyExternalEffectContainerSpec](../reference/MadeInAbyss/MIABlueprintLibrary.md#fn-applyexternaleffectcontainerspec). Constructing the underlying valid effect specs still requires the relevant game assets and ability context; an empty struct is not a complete combat effect.

## Play and stop the same sound

```text
LibSound.PlayBgm(BgmNo, Volume, FadeSpeed)
  → returned int32 handle
  → store as ThisPlaybackHandle
  → later LibSound.StopBgm(FadeSpeed, ThisPlaybackHandle)
```

[LibSound](../reference/MadeInAbyss/LibSound.md) exposes game-level sound helpers. The returned handle and input BGM number serve different purposes. The same pattern appears in [USoundObject](../reference/USoundPlugin/USoundObject.md), where `PlayMusic` returns an integer and `StopMusic` accepts a music handle.

Valid sound IDs, failure sentinels, and fade units are not documented by these headers. Do not assume an ID is a playback handle, assume zero is always valid/invalid, or call `StopAll` to stop only your own sound.

## Loading screen start and stop

[LibLoadingScreen](../reference/LoadingScreen/LibLoadingScreen.md) declares:

```text
PlayLoadingScreen(bPlayUntilStopped, PlayTime)
StopLoadingScreen()
```

The SDK includes an editor preview implementation of these calls. Use the game’s established loading sequence to determine when they are appropriate, and test changes in context. This API does not replace a regular UMG note widget.

## Find adjacent function families

| Area | Entry points to inspect |
| --- | --- |
| Text, icons, platform button hints | [MIAUIFunctionLibrary](../reference/MadeInAbyss/MIAUIFunctionLibrary.md), [ButtonIconWidget](../reference/MadeInAbyss/ButtonIconWidget.md) |
| Creature data and picture-book information | [MIADatabaseFunctionLibrary](../reference/MadeInAbyss/MIADatabaseFunctionLibrary.md), [MIAMonsterInfomation](../reference/MadeInAbyss/MIAMonsterInfomation.md) |
| Player appearance and outfits | [MIAStatusFunctionLibrary](../reference/MadeInAbyss/MIAStatusFunctionLibrary.md), [MIAAsyncLoadModularCharacter](../reference/MadeInAbyss/MIAAsyncLoadModularCharacter.md) |
| Held items and equipment behavior | [MIAHoldingItemManagerComponent](../reference/MadeInAbyss/MIAHoldingItemManagerComponent.md), [MIAHoldingItemInterface](../reference/MadeInAbyss/MIAHoldingItemInterface.md) |
| Character abilities and gameplay tags | [MIACharacterBase](../reference/MadeInAbyss/MIACharacterBase.md), [MIAAbilitySystemComponent](../reference/MadeInAbyss/MIAAbilitySystemComponent.md) |
| Party membership | [MIAGameModeBase](../reference/MadeInAbyss/MIAGameModeBase.md), [MIAGameModePartyInOutDelegate](../reference/MadeInAbyss/MIAGameModePartyInOutDelegateDelegate.md) |
| Quest and event state | [MIAGameInstance](../reference/MadeInAbyss/MIAGameInstance.md), [MIAQuestManager](../reference/MadeInAbyss/MIAQuestManager.md), [MIAFlagManagerSubsystem](../reference/MadeInAbyss/MIAFlagManagerSubsystem.md) |
| Movement, collision, math | [LibMovement](../reference/MadeInAbyss/LibMovement.md), [LibCollision](../reference/MadeInAbyss/LibCollision.md), [MIAMathLibrary](../reference/MadeInAbyss/MIAMathLibrary.md) |
| Custom particles | [CascadeExtensionPlugin index](../reference/CascadeExtensionPlugin/README.md) |

For any family, open its type page, find a returned SDK type, and follow **Where this type connects**. Primitive values such as `int32` need additional context: a type-only index cannot establish whether two integers represent the same ID namespace.
