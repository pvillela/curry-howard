import CurryHoward
import Lean

/-!
Checks the modules of the chapters: no definition uses an axiom, and none depends on anything that
belongs to `Prop`. Examples are left out, because Lean keeps no record of them. To run it, use these
commands in the folder `lean`: `lake build`, and then `lake env lean audit/CheckBook.lean`

It does not show that Lean uses only those equalities by computation that 𝐓 has.
-/
open Lean Meta

/-- All constants on which `n` depends -/
partial def deps (env : Environment) (n : Name) (seen : NameSet) : NameSet := Id.run do
  if seen.contains n then return seen
  let mut s := seen.insert n
  if let some i := env.find? n then
    for m in i.getUsedConstantsAsSet do s := deps env m s
  return s

/-- `n` is a name that Lean adds to an inductive type, such as `N.noConfusion`. -/
partial def underInductive (env : Environment) : Name → Bool
  | .str p _ => env.find? p matches some (.inductInfo _) || underInductive env p
  | .num p _ => underInductive env p
  | .anonymous => false

run_meta do
  let env ← getEnv
  let mut count := 0
  let mut names : Array Name := #[]
  for (n, i) in env.constants.toList do
    let some k := env.getModuleIdxFor? n | continue
    unless (`CurryHoward).isPrefixOf env.header.moduleNames[k.toNat]! do continue
    -- only what the author wrote: definitions and theorems, and not what Lean adds to a type
    unless i.isDefinition || i.isTheorem do continue
    if n.isInternalDetail || underInductive env n then continue
    count := count + 1
    for m in (deps env n {}).toList do
      let some j := env.find? m | continue
      if j matches .axiomInfo _ then logError m!"{n} uses the axiom {m}"
      let ty := j.type
      if ← isProp ty then logError m!"{n} depends on the proof {m}"
      if ← forallTelescopeReducing ty (fun _ b => return b.isProp) then
        logError m!"{n} depends on {m}, whose values are propositions"
    names := names.push n
  logInfo m!"{count} definitions checked: {names}"
