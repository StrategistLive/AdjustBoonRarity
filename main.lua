local ImGui = rom.ImGui
local BASE_RARITY_ORDER = { "Common", "Rare", "Epic", "Heroic" }
local PERFECT_RARITY_ORDER = { "Common", "Rare", "Epic", "Heroic", "Perfect" }
local show_debug_traits = false

local EXCLUDED_SLOTS = {
  Keepsake = true,
  Aspect = true,
  Spell = true,
  Familiar = true,
}

local EXCLUDED_RARITIES = {
  Legendary = true,
  Duo = true,
  Infusion = true,
}

local EXCLUDED_NPC_PREFIXES = {
  "Arachne",
  "Medea",
  "Narcissus",
  "Echo",
  "Circe",
  "Icarus",
  "Hades",
  "Heracles",
  "Nemesis",
  "Charon",
  "Selene",
  "Orpheus",
  "Eurydice",
  "Patroclus",
  "Sisyphus",
  "Bouldy",
  "Chronos",
  "Moros",
  "Skelly",
  "Dora",
  "Odysseus",
  "Hecate",
  "Eris",
  "Hypnos",
}

local EXCLUDED_EXACT_NAMES = {
  SubAspectTrait = true,
  TorchAutofire = true,
  BossProgression = true,
  StartingGold = true,
  HealthManaBonus = true,
  DuoRarityBoost = true,
  RarityBoost = true,
  DamageShare = true,
}

local EXCLUDED_SUBSTRINGS = {
  "Aspect",
  "Autofire",
  "Progression",
  "StartingGold",
  "HealthManaBonus",
  "RarityBoost",
  "DamageShare",
  "MetaUpgrade",
  "Keepsake",
  "Familiar",
  "Hex",
  "Duo",
  "Legendary",
  "Infusion",
  "Curse",
  "Enchantment",
  "Costume",
}

local EXPLICIT_ALLOWED_BOONS = {
  -- Zeus (including Arc Flash's internal ID EchoExpirationBoon)
  EchoExpirationBoon = true,
  DoubleBoltBoon = true,
  ElectricOverloadBoon = true,
  ZeusOnHitBoon = true,
  ArcFlashBoon = true,
  FocusLightningBoon = true,
  ToastingForkBoon = true,
  OmegaBoltBoon = true,
  LightningStormBoon = true,
  ZeusEchoBoon = true,
  StaticShockBoon = true,
  LightningLanceBoon = true,
  CastAnywhereBoon = true,
  -- Poseidon
  BuriedTreasureBoon = true,
  RoomRewardBonusBoon = true,
  HighSurfBoon = true,
  KnockbackAmplifyBoon = true,
  HydraulicMightBoon = true,
  EncounterStartOffenseBuffBoon = true,
  OceanSwellBoon = true,
  OmegaPoseidonProjectileBoon = true,
  SeaStarBoon = true,
  DoubleRewardBoon = true,
  -- Aphrodite
  SpiritualAffirmationBoon = true,
  HighHealthOffenseBoon = true,
  HealthyReboundBoon = true,
  HealthRewardBonusBoon = true,
  ShamelessAttitudeBoon = true,
  FocusRawDamageBoon = true,
  SweetSurrenderBoon = true,
  WeakPotencyBoon = true,
  SecretCrushBoon = true,
  AttackExResultBoon = true,
  BrokenResolveBoon = true,
  WeakDamageBoon = true,
  HeartBreakerBoon = true,
  ManaBurstBoon = true,
  -- Ares
  ProfuseBleedingBoon = true,
  RendBloodDropBoon = true,
  VisceralImpactBoon = true,
  AresExCastBoon = true,
  BloodSpreeBoon = true,
  LowHealthLifestealBoon = true,
  CutAboveBoon = true,
  OmegaDelayedDamageBoon = true,
  MutualDestructionBoon = true,
  MissingHealthCritBoon = true,
  -- Apollo
  PerfectImageBoon = true,
  HitShieldBoon = true,
  DazzlingDisplayBoon = true,
  BlindChanceBoon = true,
  ExtraDoseBoon = true,
  DoubleStrikeChanceBoon = true,
  -- Demeter
  LocalClimateBoon = true,
  CastAttachBoon = true,
  ColdStorageBoon = true,
  RootDurationBoon = true,
  WeedKillerBoon = true,
  HeavyCastBoon = true,
  -- Hephaestus
  MoltenTouchBoon = true,
  ArmorBoon = true,
  HeavyMetalBoon = true,
  EncounterStartDefenseBuffBoon = true,
  GrandCalderaBoon = true,
  MassiveDamageBoon = true,
  TrustyShieldBoon = true,
  StartRoomArmorBoon = true,
  UncannyFortitudeBoon = true,
  ManaToHealthConversionBoon = true,
  SecuritySystemBoon = true,
  AntiArmorBoon = true,
  FurnaceBlastBoon = true,
  MassiveKnockupBoon = true,
  -- Hestia
  GlowingCoalBoon = true,
  FireballManaSpecialBoon = true,
  CastProjectileBoon = true,
  ControlledBurnBoon = true,
  OmegaZeroBurnBoon = true,
  HighlyFlammableBoon = true,
  BurnStackBoon = true,
  PyroTechniqueBoon = true,
  BurnDamageBoon = true,
  FlashFryBoon = true,
  BurnExplodeBoon = true,
  HotPotBoon = true,
  AloneDamageBoon = true,
  SnuffedCandleBoon = true,
  -- Artemis
  SupportFireBoon = true,
  SupportingFireBoon = true,
  ShadowPounceBoon = true,
  DashOmegaBuffBoon = true,
  WhisperedPrayerBoon = true,
  InsideCastCritBoon = true,
  PressurePointsBoon = true,
  CritBoon = true,
  VitalSignsBoon = true,
  HighHealthCritBoon = true,
  EasyShotBoon = true,
  FocusCritBoon = true,
  KillingStrokeBoon = true,
  TimedCritVulnerabilityBoon = true,
  DeathWarrantBoon = true,
  LethalSnareBoon = true,
  -- Hermes
  StutterStepBoon = true,
  DodgeChanceBoon = true,
  HardTargetBoon = true,
  SlowProjectileBoon = true,
  QuickBuckBoon = true,
  MoneyMultiplierBoon = true,
  HastyRetreatBoon = true,
  SprintShieldBoon = true,
  NitroBoostBoon = true,
  SorcerySpeedBoon = true,
  SuccessRateBoon = true,
  LuckBoon = true,
  TravelDealBoon = true,
  RestockBoon = true,
  -- Hera
  BridalGlowBoon = true,
  BoonDecayBoon = true,
  ExtendedFamilyBoon = true,
  DamageSharePotencyBoon = true,
  HereditaryBaneBoon = true,
  LinkedDeathDamageBoon = true,
  UncommonGraceBoon = true,
  FullManaExBoostBoon = true,
  RousingReceptionBoon = true,
  SpawnCastDamageBoon = true,
  FineLineBoon = true,
  OmegaHeraProjectileBoon = true,
  -- Chaos
  ChaosCreationBoon = true,
  ChaosCommonItemBoon = true,
  ChaosRareItemBoon = true,
  ChaosEpicItemBoon = true,
  ChaosHeroicItemBoon = true,
  CreationBoon = true,
}

local ALLOWED_PREFIXES = {
  "Zeus", "Hera", "Poseidon", "Demeter", "Apollo",
  "Aphrodite", "Hephaestus", "Hestia", "Ares", "Hermes",
  "Chaos", "Artemis", "Athena", "Dionysus",
}

local function is_perfect_rarity_enabled(game, trait)
  if trait and trait.Name and game and game.TraitData then
    local data = game.TraitData[tostring(trait.Name)]
    if data and data.RarityLevels and data.RarityLevels.Perfect ~= nil then
      return true
    end
  end
  if rom and rom.mods then
    for mod_guid, mod_obj in pairs(rom.mods) do
      if mod_obj and string.find(string.lower(tostring(mod_guid)), "perfect", 1, true) then
        return true
      end
    end
  end
  return false
end

local function get_rarity_order(game, trait)
  if is_perfect_rarity_enabled(game, trait) then
    return PERFECT_RARITY_ORDER
  end
  return BASE_RARITY_ORDER
end

local function step_rarity_down(current, rarity_order)
  for i, rarity in ipairs(rarity_order) do
    if rarity == current and i > 1 then
      return rarity_order[i - 1]
    end
  end
  return current
end

local function step_rarity_up(current, rarity_order)
  for i, rarity in ipairs(rarity_order) do
    if rarity == current and i < #rarity_order then
      return rarity_order[i + 1]
    end
  end
  return current
end

local function matches_prefix(name, prefixes)
  for _, prefix in ipairs(prefixes) do
    if string.sub(name, 1, #prefix) == prefix then
      return true
    end
  end
  return false
end

local function contains_substring(name, substrings)
  for _, sub in ipairs(substrings) do
    if string.find(name, sub, 1, true) then
      return true
    end
  end
  return false
end

local function get_boon_display_name(game, trait)
  local internal_name = tostring(trait.Name)
  if trait.CustomName then
    return tostring(trait.CustomName)
  end
  if game.GetDisplayName then
    local ok, localized = pcall(game.GetDisplayName, { Text = internal_name })
    if ok and localized and localized ~= "" and localized ~= internal_name then
      return tostring(localized)
    end
  end
  return internal_name
end

local function is_adjustable_boon(game, trait)
  if not trait or not trait.Name or not trait.Rarity then
    return false
  end

  local name = tostring(trait.Name)
  local rarity = tostring(trait.Rarity)
  local data = (game.TraitData and game.TraitData[name]) or {}
  local slot = trait.Slot or data.Slot

  -- 1. Exclude Legendaries, Duos, and Infusion boons
  if EXCLUDED_RARITIES[rarity] then return false end
  if trait.IsDuoBoon or data.IsDuoBoon then return false end
  if trait.IsElementalTrait or data.IsElementalTrait then return false end

  -- 2. Check explicit allowed boons BEFORE NPC prefix exclusions (so EchoExpirationBoon isn't blocked by "Echo")
  if EXPLICIT_ALLOWED_BOONS[name] then
    return true
  end

  -- 3. Exclude non-boon slots, excluded NPCs, weapon enhancements, Arcana, and system traits
  if EXCLUDED_EXACT_NAMES[name] then return false end
  if matches_prefix(name, EXCLUDED_NPC_PREFIXES) then return false end
  if slot and EXCLUDED_SLOTS[slot] then return false end
  if trait.IsWeaponEnchantment or data.IsWeaponEnchantment then return false end
  if trait.IsMetaUpgrade or data.IsMetaUpgrade then return false end
  if trait.HideInHUD or data.HideInHUD then return false end
  if contains_substring(name, EXCLUDED_SUBSTRINGS) then return false end

  -- 4. Allow Olympian/Chaos/Artemis/Athena/Dionysus prefixes, God-tagged traits, or standard *Boon traits
  if trait.God or data.God then return true end
  if matches_prefix(name, ALLOWED_PREFIXES) then return true end
  if string.sub(name, -4) == "Boon" then return true end

  return false
end

local function execute_rarity_update_on_game_thread(game, trait_name, new_rarity)
  local hero = game.CurrentRun and game.CurrentRun.Hero
  if not hero or not hero.Traits then return end

  local target_trait = nil
  for _, t in pairs(hero.Traits) do
    if t.Name == trait_name then
      target_trait = t
      break
    end
  end
  if not target_trait then return end

  local saved_stacks = target_trait.StackNum or 1

  local tray_was_open = false
  if game.ActiveScreens and game.ActiveScreens.TraitTrayScreen and game.CloseTraitTrayScreen then
    tray_was_open = true
    pcall(game.CloseTraitTrayScreen, game.ActiveScreens.TraitTrayScreen, { SkipSound = true })
  end

  if game.RemoveTrait and game.AddTraitToHero then
    pcall(game.RemoveTrait, hero, trait_name, { SkipActivatedTraitUpdate = true })
    pcall(game.AddTraitToHero, {
      TraitName = trait_name,
      Rarity = new_rarity,
      StackNum = saved_stacks,
      SkipNewTraitHighlight = true,
      SkipQuestStatusCheck = true,
      SkipActivatedTraitUpdate = true,
    })
  else
    target_trait.Rarity = new_rarity
  end
if game.UpdateHeroTraitDictionary then
pcall(game.UpdateHeroTraitDictionary)
end
if game.TraitUIUpdate then
pcall(game.TraitUIUpdate)
end
if tray_was_open and game.ShowTraitTrayScreen then
pcall(game.ShowTraitTrayScreen, { SkipSound = true })
end
end
local function queue_rarity_change(game, trait_name, new_rarity)
if game and game.thread then
game.thread(function()
pcall(execute_rarity_update_on_game_thread, game, trait_name, new_rarity)
end)
else
execute_rarity_update_on_game_thread(game, trait_name, new_rarity)
end
end
local function draw_boon_menu()
local game = rom.game
if not game or not game.CurrentRun or not game.CurrentRun.Hero or not game.CurrentRun.Hero.Traits then
ImGui.Text("Start a run and pick up a boon first.")
return
end
local adjustable_traits = {}
local hidden_traits = {}
for _, trait in pairs(game.CurrentRun.Hero.Traits) do
if is_adjustable_boon(game, trait) then
table.insert(adjustable_traits, trait)
elseif trait and trait.Name and trait.Rarity then
table.insert(hidden_traits, trait)
end
end
if #adjustable_traits == 0 then
ImGui.Text("No adjustable boons equipped yet.")
else
for _, trait in ipairs(adjustable_traits) do
local internal_name = tostring(trait.Name)
local display_name = get_boon_display_name(game, trait)
local current_rarity = tostring(trait.Rarity)
local rarity_order = get_rarity_order(game, trait)
local max_rarity = rarity_order[#rarity_order]
ImGui.Text(display_name .. " (" .. current_rarity .. ")")
if current_rarity ~= "Common" then
ImGui.SameLine()
if ImGui.Button("Lower##" .. internal_name) then
queue_rarity_change(game, trait.Name, step_rarity_down(current_rarity, rarity_order))
end
end
if current_rarity ~= max_rarity then
ImGui.SameLine()
if ImGui.Button("Raise##" .. internal_name) then
queue_rarity_change(game, trait.Name, step_rarity_up(current_rarity, rarity_order))
end
end
end
end
ImGui.Separator()
local new_val, changed = ImGui.Checkbox("Show filtered-out traits (Debug)", show_debug_traits)
if changed then
show_debug_traits = new_val
end
if show_debug_traits then
for _, trait in ipairs(hidden_traits) do
local internal_name = tostring(trait.Name)
local display_name = get_boon_display_name(game, trait)
ImGui.Text(display_name .. " [" .. internal_name .. "] (" .. tostring(trait.Rarity) .. ")")
ImGui.SameLine()
if ImGui.Button("Allow##" .. internal_name) then
EXPLICIT_ALLOWED_BOONS[internal_name] = true
end
end
end
end
rom.gui.add_imgui(function()
if not ImGui then return end
if ImGui.Begin("Adjust Boon Rarity") then
local ok, err = pcall(draw_boon_menu)
if not ok then
ImGui.Text("Error: " .. tostring(err))
end
end
ImGui.End()
end)