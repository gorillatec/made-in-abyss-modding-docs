# FMIAPlayerRopeInfo

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured player rope info data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerRopeInfo">Open this type in the interactive class reference</a>

```cpp
struct FMIAPlayerRopeInfo
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### StartTopMontage


<!-- auto-summary:fields:StartTopMontage -->

> **Summary.** Reference to the start top montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* StartTopMontage;
```

### StartBottomMontage


<!-- auto-summary:fields:StartBottomMontage -->

> **Summary.** Reference to the start bottom montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* StartBottomMontage;
```

### AirStartBottomMontage


<!-- auto-summary:fields:AirStartBottomMontage -->

> **Summary.** Reference to the air start bottom montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* AirStartBottomMontage;
```

### EndTopMontage


<!-- auto-summary:fields:EndTopMontage -->

> **Summary.** Reference to the end top montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* EndTopMontage;
```

### EndBottomMontage


<!-- auto-summary:fields:EndBottomMontage -->

> **Summary.** Reference to the end bottom montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* EndBottomMontage;
```

### AirEndBottomMontage


<!-- auto-summary:fields:AirEndBottomMontage -->

> **Summary.** Reference to the air end bottom montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* AirEndBottomMontage;
```

### SetRopeMontage


<!-- auto-summary:fields:SetRopeMontage -->

> **Summary.** Reference to the set rope montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* SetRopeMontage;
```

### RemoveRopeTopMontage


<!-- auto-summary:fields:RemoveRopeTopMontage -->

> **Summary.** Reference to the remove rope top montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* RemoveRopeTopMontage;
```

### RemoveRopeBottomMontage


<!-- auto-summary:fields:RemoveRopeBottomMontage -->

> **Summary.** Reference to the remove rope bottom montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* RemoveRopeBottomMontage;
```

### JumpFastDownWallMontage


<!-- auto-summary:fields:JumpFastDownWallMontage -->

> **Summary.** Reference to the jump fast down wall montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* JumpFastDownWallMontage;
```

### JumpFastDownAirMontage


<!-- auto-summary:fields:JumpFastDownAirMontage -->

> **Summary.** Reference to the jump fast down air montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* JumpFastDownAirMontage;
```

### JumpHopMontage


<!-- auto-summary:fields:JumpHopMontage -->

> **Summary.** Reference to the jump hop montage object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UAnimMontage* JumpHopMontage;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPlayerRopeInfoSet](MIAPlayerRopeInfoSet.md) | property | `Info` |
