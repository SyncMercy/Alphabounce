# Alphabounce Changelog

This changelog covers our changes across the four branches of Alphabounce: Main, Minerals, Enhanced-lite, and Enhanced. Entries without a tag apply to all four branches. Changes contributed by upstream merge requests are not included, except for our own work adapting them.

## Space & navigation

- Fixed crashes caused by hitting several types of sentinels and special blocks, and restored the original one-second delay between shots for Storm and Kill blocks.
- Fixed a crash that occurred when the last ball destroyed itself in a collision.
- Fixed special block colors, flying insect timing, spark effects, and leftover effects after blocks were destroyed.
- Fixed the Kamikaze ball circling repeatedly beside blocks.
- Restored the original animation speed of molecules and the Volt ball.
- Upgraded balls, including the Halo and Shade balls, and their trails now look sharper.
- Darkened bright backgrounds in levels played above planets for better gameplay readability.
- Restored the original positions of the shops in the Karbonis belt.
- The Retrofuser now teleports players back to [0][0] correctly and checks for newly available missions.
- Fixed errors that could occur when leaving the navigation map or using a special item.

## Landing & planets

- Fixed planet landings: the character can now leave the envelope, interact with the surface, and get back in to take off.
- Landing results are now saved, including collected minerals, rewards, items, passengers, and visited houses.
- Fixed crashes when landing on Earth, Chagarina, and Balmanch, and when minerals generated near a house. Planets without minerals or ground are also handled correctly.
- Restored missing ground on Douriv and Khorlan, and made surface minerals visibly stick out of the ground.
- Fixed a loop issue crashing the game when landing on certain tiles.
- Surface minerals now appear correctly on tiles where the space level has already been cleared.
- Restored the visible fuel gauge on the side of the screen during landings.
- Restored the original movement, thrust, and animation speeds for landing, walking, and collecting minerals.
- Fixed the oversized duplicate envelope that appeared during landings and the duplicate button for leaving the envelope.
- Fixed several collision issues with houses and terrain.
- Fixed the character jittering or appearing twice on high-refresh-rate displays, and made the character stand still immediately after stopping.
- The character now only appears wearing the Space Suit when it has been collected.
- Restored the Space Suit's jetpack flame. (Minerals, Enhanced-lite & Enhanced)
- Sharpened the character, drones, crystals, engine flames, and other landing graphics, and improved the engine flame effect.
- Entering a house now correctly reveals its interior, and residents stand visibly on the floor.
- Removed duplicate talking buttons inside houses.
- Restored planet scenery and the placement of houses and their residents to match the original game, including its randomly locked houses.
- Minerals spent on a planet are now correctly deducted from the saved balance, which cannot go below zero.
- Fixed a mineral collection error that repeatedly displayed reward popups, prevented the character from boarding, and stopped minerals from being saved.

## Shop, items & rewards

- Missions and planets now actually award the SHC offered as rewards. (Main only)
- Rewards that previously gave SHC now give minerals instead, at 20 minerals per SHC. Missions, freed prisoners, travelers, and planet minerals all use this conversion, and the related dialogue and mission texts have been updated. (Minerals, Enhanced-lite & Enhanced)
- The Syntrogenic Accelerator now produces 5 minerals each time a space level is completed successfully. (Minerals, Enhanced-lite & Enhanced)
- Fixed a shop purchase giving the player an item even when they could not afford it. The price is now checked and deducted before the item is granted.
- Fixed failed shop purchases not returning a response to the game.
- Fixed buying a radar upgrade increasing the radar level twice on the player's screen.
- Special items used during a space level now remain used after the level ends.
- Fixed incorrect names for collected items.
- The inventory now shows the envelope growing with each extension and displays a third notch when all three extensions are owned. (Enhanced & Enhanced-lite)

## Factions, progression & ranks

- Joining FURI now correctly starts the player at FURI rank 0, and becoming a fugitive resets the rank. Later missions no longer switch a player who escaped ESCorp back to ESCorp.
- FURI players, including those starting at rank 0, now receive their repeatable faction missions.
- Repeatable faction missions are now assigned when needed after loading the game, landing, warping, or returning from the ending.
- FURI missions that depend on rank now require the FURI badge before they begin.
- Added faction rank tooltips in English, French, German, and Spanish. Fugitives now see a Fugitive status instead of an incorrect rank badge.

## Missions & story

- Follow-up missions now start immediately when finishing one mission unlocks another.
- Fixed mission rewards that could reduce spare envelopes or radar levels below zero.
- Passengers picked up on planets are now recorded in the mission log, and their transport completes when they reach their destination.
- Fixed an error in traveler dialogue when a destination was missing.
- Fixed an error that could occur when talking to a FURI resident.
- Salmeen the mechanic step 2 now costs 400 minerals to buy landing pods from the merchant west of Soupaline, instead of sacrificing one of your spare envelopes, to compensate for the abscence of the extra spare envelope given by the Interstellar Bank. (Minerals, Enhanced-lite & Enhanced)
- Star dust now grants the third envelope extension instead of the editor tool, with updated completion text in all four languages. (Enhanced & Enhanced-lite)
- The Syntrogenic Accelerator mission now explains in all four languages that the device produces minerals. (Minerals, Enhanced-lite & Enhanced)
- The Space Suit mission now describes its mineral reward as a joining bonus. (Minerals, Enhanced-lite & Enhanced)

### Spy questline

- Added a spy questline for both factions. After completing their faction's main missions, ESCorp players receive "A test of loyalty" and FURI players receive "A proof of bravery", each requiring the player to reach rank 150 in that faction. (Enhanced only)
- The questline will then continue once the player complete their respective faction's new mission, allowing a player to switch sides (temporarily or not) in order to collect all of the items available in the game in a single playthrough. (Enhanced only)
- All spy missions are available in English, French, German, and Spanish. (Enhanced only)

## Endgame & Nightmare mode

- Fixed the Earth ending, which could crash instead of showing both choices, and added the captured view of Earth's surface to the ending's photograph.
- Removed placeholder text from the Earth ending choice panel.
- Both Earth ending choices now work and save their results. Returning to space sends the player back to the starting area, marks Earth as fully explored, and grants the first-time engine and radar upgrades.
- Choosing a peaceful life restarts the game in Nightmare mode while keeping the player's account details.
- Starting Nightmare mode preserves existing SHC and grants an additional 100 SHC. (Main only)
- Starting Nightmare mode preserves existing SHC and gives the player 2,000 minerals. (Minerals, Enhanced-lite & Enhanced)
- Earth is no longer present in the universe during Nightmare mode, and the map in the inventory keeps its original coordinates.

## Interface, graphics & translations

- The game window now scales to fit the browser window while preserving its proportions, up to 1.5 times its original size to keep graphics sharp.
- Made the mission success and game over banners sharper, centered the pause instructions, and restored the original speed of the pause banners.
- Sharpened the inventory and recreated its icons at higher resolution from the original game artwork.
- The player page, inventory, and planet exploration tooltips are now available in English, French, German, and Spanish.
- Fixed mission history entries that showed missing or incorrect names and descriptions, including the description of "Unknown prototype".
- Fixed FURI dialogue that failed to display the amount of the offered reward.
- Centered and aligned NPC dialogue buttons.
- Translated the Spanish NPC buttons to ACEPTAR, RECHAZAR, SALIR, and DENUNCIAR, and made long NPC button labels shrink to fit.

## Saves & accounts

- Visited houses on planets are now remembered between visits and saved with the player.
- Fixed account creation dates being saved incorrectly, which affected the detention time shown on the player page.
- Players who previously sacrificed a spare envelope for Salmeen the mechanic step 2 receive that envelope back once when their save is loaded. (Minerals, Enhanced-lite & Enhanced)
- Players who completed Star dust before it granted the third envelope extension automatically exchange the editor tool for that extension when their save is loaded. (Enhanced & Enhanced-lite)
- Older saves now load correctly with the new spy missions, which start as not yet available until the player meets their requirements. (Enhanced only)
