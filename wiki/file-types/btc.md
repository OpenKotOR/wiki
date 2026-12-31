# BTC and BTI (Old Templates)

BTC and BTI are older versions of the creature template ([UTC](utc.md)) and the item template ([UTI](uti.md)). A few were left in the archives of *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL).

**The games don't use them.** Neither game ever loads these file types, so use UTC and UTI files instead.

## Files

| File | Type | KotOR | TSL |
|------|------|-------|-----|
| `nw_drmark1` | BTC | Yes | Yes |
| `partymember` | BTC | Yes | Yes |
| `sw_krayt` | BTC | Yes | Yes |
| `nw_wblhvy001` | BTI | Yes | No |

The names that start with `nw_` come from *Neverwinter Nights*. KotOR also has a UTC file called `partymember`, which is a different resource.

## File Structure

Both are ordinary [GFF files](gff.md). The file type is `BTC ` or `BTI `, and the version is `V3.2`.

All of their fields also exist in the newer format and have the same names, so the [UTC](utc.md) and [UTI](uti.md) pages describe them. The old files lack many of the newer fields. For example, `nw_drmark1.btc` has no `SoundSetFile`, `PortraitId`, `PerceptionRange` or `ForcePoints`, and `nw_wblhvy001.bti` has no `StackSize`, `Plot` or `ModelVariation`.

## Other Old Types

The games also know old versions of other templates, but no files of these types exist:

| Old type | Newer type |
|----------|------------|
| BTD | [UTD](utd.md), door |
| BTE | [UTE](ute.md), encounter |
| BTM | [UTM](utm.md), merchant |
| BTP | [UTP](utp.md), placeable |
| BTS | [UTS](uts.md), sound |
| BTT | [UTT](utt.md), trigger |
