# Game Summary
*FATHOM* is a dark narrative fishing and detective game about a disillusioned police investigator whose last case drags them into the depths of delusion, betrayal and eldritch horror.    
This project began as a simple prototype for the GDAC Fall 2026 Game Jam.  Our ideal was to combined the normally cozy mechanics of a retro fishing sim with a darker, eerie setting.   
We like what we came up with so much, we decided iterate on it for this class project.   
Our plan was to polish the existing fishing system, add detective fill-in-the-blank puzzles and a shop with upgrades to provide some longer term goals for the player.  

# Project Resources
[Itch.io Page Link](https://aceofblades101.itch.io/fathom)   
[Trailer Link](https://drive.google.com/file/d/1dOgsx78SYf5cPeLNJbnNAZS8v6uEtS3T/view?usp=drive_link)   
[Press Kit Link](https://github.com/nwong7/GameJam2026_FATHOM/tree/e1a6bf17ffc48e54f3a7b7e17ff69351603fac9d/PressKit)   

# Gameplay Explanation
(The tutorial in the beginning should provide a full enough explanation to get started.)   
Periodically, tiny sparkles will appear in the water below you.  Clicking on one will start a quick time event with a sliding bar.  Clicking while the sliding bar is in the green region will let you move on to reeling in your catch.  This is quite similar to the system in Stardew Valley.  You click to boost the small bar in the middle.  You want to keep the item icon within this bar until the green progress meter fills up completely.   

The items you've caught can be viewed in your inventory by pressing E.  Right clicking an item will eat that item (if it is edible), which will restore some of your mood.  Double clicking an item will equip it at bait, which will help you catch certain fish based on the flavor tags your bait has.   

Certain sparkles will be red.  This is evidence, and catching it gives you Clue to progress through the story, but also fills your mood bar.  You can see the evidence you've caught in the detective window by pressing R.  Clicking each evidence icon will show a description of that piece and will give you clues you can use to fill in the puzzle.   
   
At the end of each night, you will be greeted with a shop menu where you can sell items in your inventory for coins, and spend those coins on upgrades.   
   
Starting at Night 2, enemy monsters will spawn.  Clicking on them will start a quick time event just like with standard fishing.  Failing this event or leaving them along for too long will cause a jumpscare and drain your mood.   
   
We've left in two debugging features so you can see the later half of the game faster.  You can press 'N' to automatically skip to the next night instead of waiting.  You can also press 'M' to gain the next piece of evidence.  Pressing it 4 times will get you all the pieces and you can then solve the puzzle.   
   
There are three endings you can reach.  One triggers after 6 days, the second when you reach 100 on the mood bar, and the third when you fully solve the detective puzzle.  The third ending is the best, but the first has a very cool 3D cutscene that you might want to check out.   

# Team Member Contributions
## Josh Tompkins-Nutt
### Main Role: Detective Puzzle System
Since I crafted the inventory system for our Game Jam version of *FATHOM*, I chose to tackle something related but more complex for this project. The Detective Puzzle System is heavily inspired by the core mechanic of [*The Case of the Golden Idol*](https://store.steampowered.com/app/1677770/The_Case_of_the_Golden_Idol/). The player is given cryptic sentences about the central mystery. Several key words are missing, usually the name of who has done the most important actions and the title of the location where these things happened.  As the player catches Evidence in the core fishing gameplay, buttons will appear in the detective window. Clicking these buttons will pull up more details about the piece of Evidence, and will provide Clue Tiles.  The player can then drag-and-drop these Clue Tiles to complete the Detective Puzzle and solve the next step of the case.    
   
#### [The Detective Window](https://github.com/nwong7/GameJam2026_FATHOM/blob/30b9667ac159397ba4eb04c4efcc423f73e638f9/Game/Fathom_Game/deduction/detective_window.gd) 
The Detective Puzzle System is accessed through The Detective Window.  It is divided into three sections.  The top-left space holds the incomplete sentences the player needs to fill in. The top-right space is called the Corkboard, and it holds the Evidence buttons, arranged sporadically across it like a red-string conspiracy board. The space along the bottom is a grid holding the Clue Tiles the player will collect. There is also a separate pop-up panel that will display when an evidence button is clicked. In the upper left corner, there is a convenient cancel button leading back to the main game screen and a button to switch to the inventory screen.    
   
#### The Resources
I began by making two Godot resources: one to represent [Clues](https://github.com/nwong7/GameJam2026_FATHOM/blob/6c36e5866a9556d2322cc16c7d790c9a27b33f03/Game/Fathom_Game/deduction/clues/resources/clue.gd) and the other to represent [Evidence](https://github.com/nwong7/GameJam2026_FATHOM/blob/6c36e5866a9556d2322cc16c7d790c9a27b33f03/Game/Fathom_Game/deduction/evidence/resources/evidence.gd).
Clues have a single word and a ClueType that states what kind of word they represent (either a Name, an Action or a Basic word).   
Each Evidence has a name, description, icon, background and array of Clues that it will give the player when it is interacted with.   
Both of these resources were also given a global file I called their 'databases'.  The [Clue Database](https://github.com/nwong7/GameJam2026_FATHOM/blob/6c36e5866a9556d2322cc16c7d790c9a27b33f03/Game/Fathom_Game/deduction/clues/resources/clue_database.gd) has two global variables related to the Clue Tile dragging logic and a global function to assign a unique color to each Clue type.
The [EvidenceDatabase](https://github.com/nwong7/GameJam2026_FATHOM/blob/6c36e5866a9556d2322cc16c7d790c9a27b33f03/Game/Fathom_Game/deduction/evidence/resources/evidence_database.gd) stores specific Evidence objects in an array.  These will be duplicated and placed into buttons that were added to the Corkboard.   

#### [Evidence Buttons](https://github.com/nwong7/GameJam2026_FATHOM/blob/30b9667ac159397ba4eb04c4efcc423f73e638f9/Game/Fathom_Game/deduction/evidence/evidence_btn.gd)
Whenever a piece of Evidence was caught during the fishing segment, an Evidence button will be placed on the Corkboard section of the Detective Window. I wanted these buttons to be scattered evenly along the Corkboard area.  I originally tried to do this using random coordinates, but it ended up being easier to use invisible Control Nodes I called Pins. When an Evidence Button is added, the first available Pin is deleted and the button is placed at the position that Pin had.  The buttons also react to hovering and pressing with audio effects and a change in visuals.  

#### [Description Panel](https://github.com/nwong7/GameJam2026_FATHOM/blob/6c36e5866a9556d2322cc16c7d790c9a27b33f03/Game/Fathom_Game/deduction/detective_window.gd#L38)
When a Evidence Button is pressed, an additional panel is displayed with the information associated with that button's Evidence resource. It shows that Evidence's name, description and unique background image.  Important words in the description are highlighted in a different color. When the button is pressed, the Clues associated with this evidence are added to the bottom grid as Clue Tiles. There is a cancel button in the upper right corner of this panel so it can be closed.   

#### [Clue Tiles](https://github.com/nwong7/GameJam2026_FATHOM/blob/30b9667ac159397ba4eb04c4efcc423f73e638f9/Game/Fathom_Game/deduction/clues/tile.gd)
Each Clue Tile can be dragged out of the grid onto another part of the Detective Window.  It will follow the player's mouse as long as the left mouse button is held down. If the Clue Tile is dropped while hovering over a Clue Slot in the incomplete message, it will then check if that Clue Slot is empty and if it has the same Clue type as the Tile. If the type is a match and the Clue Slot is free, the Clue Tile will be placed there. If the Clue Tile is dropped onto anything else, it will return to the end of the Tile grid.   

#### [Clue Slots](https://github.com/nwong7/GameJam2026_FATHOM/blob/30b9667ac159397ba4eb04c4efcc423f73e638f9/Game/Fathom_Game/deduction/clues/clue_slot.gd)
The Clue Slots are placed uniquely within each incomplete message.  If the player's mouse hovers over then, that specific Slot will be saved in the globe ClueDatabase. If the player hovers off a Slot, the entry in the ClueDatabase will be restored to null   

#### [Puzzle](https://github.com/nwong7/GameJam2026_FATHOM/blob/30b9667ac159397ba4eb04c4efcc423f73e638f9/Game/Fathom_Game/deduction/puzzles/puzzle.gd)
Since the Corkboard and broken message will change depending on how many Clues and Evidence items are needed for a puzzle, those two aspects are grouped together in a separate scene. To easily create additional puzzles, any of the other puzzle scene can be duplicated and then the placement of their Pins and Clue Slots can be modified. More of both these can be added or the existing ones can be removed, as long as they are kept under their respective parent nodes.  

#### Expansion
Originally, I had envisioned a set of 6 puzzles that would all build in length and complexity. All we had time to implement in the end was a single puzzle, but I still began the process of supporting multiple. I created [right](https://github.com/nwong7/GameJam2026_FATHOM/blob/6c36e5866a9556d2322cc16c7d790c9a27b33f03/Game/Fathom_Game/deduction/detective_window.gd#L83) and [left](https://github.com/nwong7/GameJam2026_FATHOM/blob/6c36e5866a9556d2322cc16c7d790c9a27b33f03/Game/Fathom_Game/deduction/detective_window.gd#L87) arrow buttons to swap which puzzle was displayed on the window.  These arrows will [automatically hide](https://github.com/nwong7/GameJam2026_FATHOM/blob/6c36e5866a9556d2322cc16c7d790c9a27b33f03/Game/Fathom_Game/deduction/detective_window.gd#L123) if there is not a next or previous puzzle to swap to. When the current puzzle was solved, [the next would unlock](https://github.com/nwong7/GameJam2026_FATHOM/blob/6c36e5866a9556d2322cc16c7d790c9a27b33f03/Game/Fathom_Game/deduction/detective_window.gd#L64).  When the final puzzle was complete, [the best ending would be triggered](https://github.com/nwong7/GameJam2026_FATHOM/blob/6c36e5866a9556d2322cc16c7d790c9a27b33f03/Game/Fathom_Game/deduction/detective_window.gd#L62) from the main scene.   

### Sub-Role: Narrative Design
Most of *FATHOM's* story did not make it into the final game.   

I began by writing a [detailed backstory](https://docs.google.com/document/d/1zOA_Ju_UvB_IyPi1vOelraIs94Ext83p0l15O0Il1BI/edit?tab=t.hueibgrb08eq) for the player character, setting up the mystery the player would be uncovering. I planned several twists and turns to keep things suspenseful but not overly confusing.      

I also wrote up specific [character profiles](https://docs.google.com/document/d/1zOA_Ju_UvB_IyPi1vOelraIs94Ext83p0l15O0Il1BI/edit?tab=t.z2uqq3l7big) for the main NPCs the player would interact with. The plan was for each of these to serve a mechanical purpose as a vendor or shop of sorts. They would also have branching dialog tree that would react to what the player had bought and sold.   

I had also planned for many more puzzles to fully explore the narrative I had composed. I began developing a [flowchart](https://docs.google.com/document/d/1zOA_Ju_UvB_IyPi1vOelraIs94Ext83p0l15O0Il1BI/edit?tab=t.a5vknvetdhll) to track the clues and evidence collected at each stage. I had even planned for some clues from very early puzzles to be used again towards the end, so everything felt like it had a sort of full circle closure. In the end though, this all had to be abandoned half-way through development as we quickly ran low on time and motivation.   

Instead, I modified my most fleshed out puzzle into a fuller story, weaving in hints at the larger tale I had originally hoped for. Though it wasn't as grand as I had envisioned, we were still able to keep the core vibe and major themes of the story, which I am quite proud of.   

### Contributions outside of roles.
I also sourced and integrated all of the audio effects for this project.   
I polished the inventory and detective window ui, adding smooth transitions and clickable buttons on the main game screen so they could be easily accessed.   
I also added most of the signals connecting all the various scenes to one another so they would trigger at the proper times.   
I created the logo scene and intro scene you first see when launching the game.   

### Joint contributions.
I made some changes to the ui of both the casting and reeling minigames, but the code that runs them was written by Hardik and Eleni respectively.   

### Competency Claims
#### Claim 1 - Code Standards and Review - Developed
#### Claim 2 - Versioning and Team Development - Developed
#### Claim 3 - Evaluation and Iteration - Mastered
#### Claim 4 - Design Context - Mastered


## Noah Wong
### Main Role: AI and Behavior Design
It was my job to focus on implementing the enemy encounter system, while focusing on creating an unexpected and high-stakes experience that challenges the player in ways that are distinct from yet reminiscent to the normal fishing loop. My goal was to create enemy encounters that feel like natural but unsettling extensions of the game's recognizable fishing mechanics. These challenges would gradually pop up as the player progressed through the newly built night system, so this manifested in ways similar to horror games that use a similar structure like [*Five Nights at Freddy's*](https://store.steampowered.com/app/319510/?snr=1_5_9__205) and [*Until Dawn*](https://store.steampowered.com/app/2172010/?snr=1_5_9__205). Five Nights at Freddy's provided a reference for how a horror game using a Night based system would progressively increase the challenge posed by the enemies as the player continues through the game. Until Dawn gave an example of how a horror game can use the same Quick Time Event gameplay mechanics in low-stakes and high-stakes contexts so the player can naturally engage witht he challenge presented without experiencing a conflict or divergence from the established gameplay flow. I created all of the enemy animations trying to use a distinct rotoscoped like style inspired by [*FAITH*](https://store.steampowered.com/app/1179080/?snr=1_5_9__205) that would appear uncanny when seen in-game but would still match the established visual style. This was accomplished by expanding off the existing systems to introduce surprise moments of tension that provide opportunities for balancing gameplay choices with skill expression.

#### [Water Enemy Encounter System](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/GameJam2026_FATHOM/Fathom_Game/enemy)
Designed and implemented the enemy encounter system, inclulding the [EnemyDirector](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/enemy/enemy_director.gd), enemy behavior, spawning, and encounter management. The system coordinates when enemies appear, how they interact with the player, and how encounters resolve. I also implemented encounter cleanup and cancellation to prevent enemies from interfering with later game states.

#### [Enemy Behavior and QTE Integration](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/GameJam2026_FATHOM/Fathom_Game/enemy)
Created the enemy's interaction and behavior logic, integrating a dedicated enemy QTE into the existing reeling minigame. Rather than introducing an entirely separate gameplay interface that players would need to learn on the fly, this approach reuses an established mechanic in an unfamiliar context. Players must react to the threat while retaining the familiar interaction patterns of fishing.

#### [Jumpscare and Encounter Presentation](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/GameJam2026_FATHOM/Fathom_Game/enemy)
Implemented the jumpscare overlay and supporting visual and audio effects to give failed encounters a more immediate consequence. The encounter system coordinates these effects with enemy behavior and the game's existing sanity-related mechanics.

#### [Rapid-Casting Warning](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/areas/main.gd)
Added a rapid-casting detection system that monitors repeated player input and triggers a flashing background warning. This gives the game another way to respond to player behavior and reinforces the sense that the environment is actively reacting to player's actions. This required observations of playtester behavior, the creation of new warning assets, and integration into existing gameplay systems. The code can be seen on lines 33, 46-47, and 239-257.

#### [Fishing Rod Interaction](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/player/rod/rod.gd)
Modified the rod's interaction logic to detect when the cursor is hovering over an enemy, preventing the normal fishing cast from activating when the player is attempting to interact with a threat. The code can be seen from line 30.

### Sub-Role: Music Design
My initial contribution to the project included creating variations of an original musical track for the 48-hour prototype. These variations were intended to support different points in the game such as the fishing gameplay, game-over sequence, and enemy attack sequences. While the new track I created for enemy sequences was not included in the final version of the game, the other two track variations for general gameplay and the game-over sequence are still present. 

My longer-term goal for the music direction was to explore dyanmic sound design that responded to changes in gameplay state. However, adjusting the custom tracks for swelling and layering based on gameplay states grew outside of the scope of the project, so I pivoted to playing sound effects present throughout the game in a distorted manner in order to signal that enemy encounters were about to begin (see [Sound effect Code](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/enemy/enemy_director.gd) from lines 42-54). The hope was to tie this system in with the existing sanity/madness meter we had; however, the actual execution resulted in sound queues that informed the player that a sanity-related sequence was about to start.

### Contributions outside of roles.
#### Fishing Minigame QTE Integration 
Contributed to the integration of the intial casting QTE and the reeling minigame, helping establish the transition between the two stages of the fishing loop. This provided the foundation for later extending the existing QTE framework to accomodate enemy encounters.

#### [Enemy QTE Extension](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/GameJam2026_FATHOM/Fathom_Game/fishing/minigames/reeling/scripts/moving_bar.gd) 
Extended the existing moving-bar minigame with a separate enemy QTE pathway. This allowed enemy encounters to reuse familiar gameplay infrastructure while maintaining their own success, failure, and cancellation behavior.

#### [Sprite Overhaul](https://drive.google.com/drive/folders/1nRLHyjLx-MYC3NxazAI4mZGXZYa5i1eN?usp=sharing)
Created new sprites for the player, the boat, the NPC's as specified by Josh's narrative documentation, the store vendor animation, and all of the enemy sprite animations. These slotted into multiple different aspects of the final game, and had to use a consistent art style that still met the needs of the gameplay systems they were being integrated into.

#### [Playtest Feedback Survey](https://drive.google.com/file/d/1_tOepnR89UGNEFgIRMDfwyCJO2MXZ-sr/view?usp=sharing)
Wrote and dispersed the feedback survey used for the GDAC 2026 playtesting night. This survey was created with the express focus of figuring out what specific aspects of the game needed refining before the final ECS 179 'Gameplay Programming' Game Festival. The feedback collected helped us to nail down the specific parts of the game that needed attention including the tutorial system, the fishing minigame difficulty, and menu navigation.  

### Joint contributions.
#### Narrative Asset Integration
Regularly used and updated a Narrative Elements document with Josh where we discussed the plans for the game's story and clearly communicated the details needed for how these elements would appear in game. The details of NPC character portraits, the vendor screen, and the intended tone were all placed on a document that was shared and regularly checked by the team.

#### Fishing and Enemy System Integration
Coordinated the enemy encounter system with the existing fishing mechanics, ensuring that enemy interactions could temporarily take priority without permanently disrupting normal fishing behavior.

#### Game-State Integration
Connected enemy encounter behavior to the broader game flow, including night progression and ending transitions. This helped ensure that encounters would stop appropriately when the game moved into a different state.

#### Collaborative Development:
Connected enemy encounter behavior to the broader game flow, including night progression and ending transitions. This helped ensure that encounters would stop appropriately when the game moved into a different state. Worked within the team's existing Godot project structure to integrate new scripts, scenes, assets, and gameplay logic without overwriting unrelated contributions. Particular care was taken to preserve the latest Shop, puzzle, and fishing changes while integrating the enemy system.


### Claim 1 [System Interrelations] [Mastery]
### Claim 2 [Evaluation and Iteration] [Mastery]
### Claim 3 [Design Context] [Mastery]
    
## Lucas Gobaco
### GitHub username: lcgobaco
### Main Role: Vendor System Game Logic
I designed and built the vendor system, which gives FATHOM a sense of progression across nights. It includes the coin economy (sell prices by item rarity, player coins and the coin label), selling items that you fish, and a shop that opens between nights. The shop includes things like permanent rod upgrades (Wider Hook, Steady Hands, Better Reel), an upgrade that gives you extra casts in a night, and lures that attract specific fish. The rod upgrades tie the vendor system into the fishing minigames and the vendor system only showing up after nights ties it into the night cycle.

### Sub-Role: Gameplay Testing
I was responsible for finding bugs within the game, trying to emulate what players new to the game would do and edge cases they might encounter. I was looking for bugs specifically in the main fishing system, the vendor system I created, and some other main systems like the detective and inventory system. For example, I found a bug that made every click while the inventory was open count as a cast, which got fixed shortly after I found it by Josh. I did some bug testing myself when I removed a bug that caused removing an item before your equipped bait in the list changing what item was equipped. 

### Contributions outside of roles.
- Added a debug key (`N`) that skips to the end of the night, so the shop and night transitions could be tested without playing a full night 

### Joint contributions.
- Integrated the vendor system with teammates' systems: the night system and fishing (Eleni), the inventory and item database (Josh), and the tutorial (Eleni). The shop's upgrades and lures change how those systems behave, so they had to be designed with them in mind.
- [Anything else that was genuinely built as a group.]

### Claim 1 [Code Standards and Review] [Developed]
### Claim 2 [Versioning and Team Development] [Developed]

## Eleni Chatzigeorgiou
### Main Role: Fishing System and Night System Game Logic
During the game jam, when we started making this game, I tackle mostly the fishing mechanic and modeled it after Stardew's fishing game. We combined the Stardew fishing mechanic with another fishing mini-game to make the fishing more challenging, especially since fishing was the main focus of our game. I crafted the main night system logic and it was inspired by both [*Stardew Valley*](https://store.steampowered.com/app/413150/Stardew_Valley/) and [*Five Nights at Freddy's (FNAF)*](https://store.steampowered.com/app/319510/Five_Nights_at_Freddys/). I was also inspired by [PUMKIN PANIC](https://store.steampowered.com/app/3177920/PUMPKIN_PANIC/) because it takes a similar spin on a horror and cozy farming game. I loved Stardew's day system where the player can wander freely during the day and they automatically pass out (if they haven't already gone to sleep) once the clock reaches 2am. Furthermore, any time the user is fishing or has any UI open, the clock also pauses. On the other hand, FNAF's mechanic of nights, is much more ominous because the player loses more control over the night time and the time keeps ticking no matter what the player is doing. To combine these two feelings, I incorporated a clock that runs from 10pm to 5am. At first, I tested out how the game feels if the clock does pause when the player is fishing. However, this made the game feel too slow and wasn't as fitting to the horror-side of our game. This is where I added in more of a FNAF implementation where the clock never stops ticking. At the end of the night, the player is also presented with a black screen that says "Night Two", so that it is obvious that the previous night ended.

### Sub-Role: Tutorial and Onboarding
While I originally planned to do sound effects as my sub role, after playtesting, it was clear that having a tutorial was higher priority for our game. So, I took up on this role and investigated how to make an effective tutorial. Our game includes many mechanics that work together, which is why it can be difficult for the player to know how to use each mechanic. So the goal of the tutorial for our game is to make each mechanic seem less overwhelming for the player and to quickly give the player a run-down of how the game works.

### Joint contributions.
While I developed the core mechanics of the clock system and fishing system, Nicky made the UI of these systems look much smoother and helped blend them in to the game's style. Furthermore, the character sprite that I used for the tutorial character was handled by Noah.
    
### Claim 1 [Engine Usage] [Mastered]
### Claim 2 [Design Patterns] [Developed]
### Claim 3 [Debugging and Testing] [Developed]
### Claim 4 [Versioning and Team Development] [Developed]
### Claim 5 [Game Systems] [Mastered]
### Claim 6 [System Interrelations] [Mastered]
### Claim 7 [Design Context] [Developed]
### Claim 8 [Evaluation and Iteration] [Developed]
    
## Hardik Sharma
### Main Role: Technical Art
I handled *FATHOM*'s environment visuals, custom 2D and 3D water shaders, and the in-engine 3D cutscene.
- **[3D Cutscene & Hand-Modeled Assets](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/3d_cutscene_files):** Modeled and animated custom 3D assets by hand in Blender to match *FATHOM*'s dark aesthetic, then imported them into Godot with custom materials for the in-engine cutscene.
- **[3D Water Shader (Cutscene)](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/3d_cutscene_files/shaders):** Wrote a custom 3D water shader in Godot to drive surface motion and lighting response in the cutscene, grounding the 3D assets in an ominous deep-water setting (aided by this [tutorial](https://youtu.be/XjCh2cN3Mfg)).
- **[2D Water Shaders](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/shaders):** Created custom 2D water shaders for the main gameplay area, adding dynamic surface motion while keeping the palette dark and readable behind fishing cues and UI.
- **[Environment Art](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/areas/sprites):** Designed the main environment art to contrast a quiet retro fishing spot with an eerie eldritch tone, keeping foreground elements like the cast, sparkles, and UI clear.
### Sub-Role: Technical Producer
During the GDAC Fall 2026 Game Jam, I ran regular end-to-end playtests to ensure systems built in parallel—fishing, UI, inventory, and visuals—integrated cleanly. Catching broken transitions and edge cases early kept the prototype stable as features merged.
### Contributions outside of roles
- **[Fishing Minigame QTE (First Stage)](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/fishing/minigames/casting/hardik_fishing.tscn):** Implemented the initial fishing QTE, bridging the waiting phase and the reeling minigame with a timed reaction check to hook a catch (aided by this [tutorial](https://youtu.be/9V7BCPwcD3A)).
### Joint contributions
- **Fishing Loop Integration:** Coordinated the handoff between my opening casting QTE and the reeling minigame so the two-stage fishing loop functioned as one continuous sequence.
- **Game Jam Prototype Assembly:** Collaborated across the team during the GDAC Fall 2026 Game Jam to align art, UI, and gameplay mechanics into a cohesive, playable build.
    
### Claim 1 [Engine Usage] [Mastery]
### Claim 2 [Interaction Design] [Mastery]

## Nicky Li
### Main Role: User Interface and Game Feel
I focused on making the game's interface and presentation clearer, smoother, and more readable. Most of my work connects existing systems(the night timer, the fishing minigame, and the inventory and main HUD) to what the player sees on screen.

#### [Analog Clock](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/night/scripts/analog_clock.gd)
I added an analog clock to the night HUD, driven by the night system's time_changed signal. The hands glide to each new time instead of jumping, and the clock resets to 10PM at the start of every night rather than spinning backwards from 5AM. It's hidden whenever the inventory or detective window is open.

#### [Moving Moon](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd)
Orriginally the moon sits at the top of the screen without moving. I made the moon travel down the sky as the night passes. Rather than reacting to each 10min click, it reads a continuous time value from the night timer, so it moves smoothly every frame and pauses automatically when the game does. It resets to the top of the sky when a new night begins.

#### [Help Popup](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/menu_screens/scripts/help_pop_up.gd)
I replaced the always visible controls text with a small "?" button that opens a popup listing the controls, which clears clutter from the main screen. I also stopped the rod from casting when the player clicks the popup. The rod checks whether the mouse is over any UI in a blocks_cast group, which can be reused for other windows.

#### [Inventory Selection Highlight](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/inventory/inventory.gd)
I added a white outlined hightlight arounf the selected item in the inventory list, using the same border style as the other panels so it matches the rest of the UI. I also fixed the hover states so the default grey highlight no longer covers the outline.

#### [Reel Bar Bounce](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/fishing/minigames/reeling/scripts/inside_bar.gd)
I worked on how the bar moves. When it falls to the bottom of the track it bounces instead of coming to a dead stop. I exposed the bounciness as an exported value so it can be tuned in the inspector without touching code. Getting this to work meant checking how the bar interacts with the rest of the minigame, inclusing its colossion chape, the floor it lands on, and damping, so the bounce is visible but the bar remains controllable.

### Sub-Role: Press Kit
I put together the trailer for Fathom. My goal was to show the aspects of the game that made it stand out—a calm, familiar fishing game that slowly turns into something darker.

#### [Trailer](https://drive.google.com/file/d/1dOgsx78SYf5cPeLNJbnNAZS8v6uEtS3T/view?usp=drive_link)
I edited the trailer around three beats. It opens with Roy, the first character you meet, hinting at a danger. Then you see gameplay of the fishing mini-game, the mystery aspect, and the store. It then proposes a question for the audience, before leading into a jumpscare, which pays off the tension the trailer builds at the end. I used Premiere Pro for the trailer, got the footage myself, and found free audios on Freesound.

### Contributions outside of roles.

### Joint contributions.
Eleni built the core night and clock logic, and I built the visual layer on top of it, so the system looks consistent with the rest of the game's style. The inventory and detective window were mostly developed by Josh, whose UI work I built on when adding the highlight and the HUD hiding.
    
### Claim 1 [System Interrelations] [Mastery]
### Claim 2 [Debugging and Testing] [Mastery]
### Claim 2 [Versioning and Team Development] [Mastery]
### Claim 2 [Design Context] [Mastery]

# Competency Claims
## Josh Tompkins-Nutt

**GitHub Username:** Life-Trekker
**Relevant Game System(s):** Detective System, Inventory System, Fishing Minigames, Main Game Screen UI, Secondary Menu UI

#### Code Standards and Review - Developed
Before the final submission, I reviewed all my code and reorganized it to better fit the standard GDScript Style Guide.   
Instead of following it one to one, I made a few subtle changes to better suit my own needs.  
Since a lot of my scripts had several tiny functions with only a few lines, I added only one line to separate functions instead of two.  This made scrolling through my code a lot more efficient.  
I [clearly noted](https://github.com/nwong7/GameJam2026_FATHOM/blob/30b9667ac159397ba4eb04c4efcc423f73e638f9/Game/Fathom_Game/areas/main.gd#L145) which commented out sections could be uncommented to allow for quick debugging cheats.  
I also used doc comments (with two hashtags) [in front of vital functions](https://github.com/nwong7/GameJam2026_FATHOM/blob/30b9667ac159397ba4eb04c4efcc423f73e638f9/Game/Fathom_Game/fishing/items/resources/item.gd#L48) and variables to summarize their purpose.  This helped to differentiate these summaries from the standard comments since doc comments are in a slightly brighter shade.   
While these stylistic changes were small, I feel they still made a significant impact in my code's readability.  This was especially useful when working with a medium sized development team who all had different coding experience and styles.   

#### Versioning and Team Development - Developed
While our GitHub repo didn't end up as clean as I would have liked, all the complications actually taught me a lot about version control.   
When my code wasn't pushing from my local machine to the repo, I ended up doing a force push to fix it.
I didn't really understand what the difference between that and a standard push was, but after looking through the commits, I realized I had made a pretty big mistake.   
Later, while trying to hastily merge a new feature into main, I accidentally [committed the wrong changes](https://github.com/nwong7/GameJam2026_FATHOM/pull/7).  I selected only the incoming additions, instead of keeping both.   [Undoing](https://github.com/nwong7/GameJam2026_FATHOM/pull/8) that pull request, then [redoing](https://github.com/nwong7/GameJam2026_FATHOM/pull/10) it in a very short time frame was stressful, but it did reinforce the importance of reading change carefully and taught me saving subbranches for different versions of a small feature can be quite handy.   
Towards the very end of the project, I had another Git hiccup with [another pull request](https://github.com/nwong7/GameJam2026_FATHOM/pull/21).  Thanks to some rather careless folder renaming, I had to handle the request through my terminal instead of the web.  Though the interface was newer to me, it was an interesting exercise to step outside my comfort zone, and it taught me some new, very useful commands like `diff` and `status`.   
I've always found Github to be a pretty slippery fish to catch, but this project helped me get a much better wrangle on it.  

#### Evaluation and Iteration - Mastered
During the last GDAC meeting of the quarter, we got the chance to playtest our game with a larger audience.  
Noah created a handy [feedback form](https://docs.google.com/forms/d/e/1FAIpQLSfYbdfGYgdONPkQ0FkasJUX5fdt4NMj-bgFuU7-M-SmD6b3cQ/viewform) for our testers to give their thoughts.   
After I looked it over, the biggest gripe players had with our game was the vagueness of the tutorial and the secondary ui screens.    
Eleni decided to handle revamping the tutorial, and meanwhile I redid the ui.   
   
The biggest complaint was how difficult they were to access.  Previously, the only way to bring them up was to press the E and R keys.  
Since this was a bit clunky for new players to remember on top over everything else, I chose to make clickable buttons that would be easy to select right from the main game screen.   
The issue I ran into with that was the fact that the hud was already quite cluttered, especially along the top of the screen where placing these buttons would be the most intuitive.   
The first solution I can up was for the buttons to slide in from beyond the bounds of the screen once the player's mouse was near that edge.   
   
I showed it to some other friends for more feedback, and while that change certainly helped with the decluttering, it also made it challenging to remember the buttons were there at all.   
Since this was aimed to help brand new players specifically, I decided I needed an option that could keep the buttons visible at all times, but so they would take up less focus until they were needed.   
The final idea I stuck with was buttons which remained partially transparent unless they were actively being hovered over.   
This allow the buttons to still be present, but not overwhelming.  I used this similar style on most of the other ui options to keep things subtler and consistent.   
It was a simple change to implement, but it ended up refining the look of the game a lot.  The faded elements helped establish a clearer visual hierarchy, make important features more accessible and gave *FATHOM's* interface a more distinct identity.   

#### Design Context - Mastered
In an effort to improve our core gameplay, I researched the history of fishing mechanics in games.  I consulted many online sources, but I found [A Tier-List of Fishing Mini-games](https://www.youtube.com/watch?v=P6HFKYrqjWs&t=1476s), [Why the Hell are There So Many Fishing Minigames?](https://www.youtube.com/watch?v=xoL5hSt9IyQ) and [Taxonomy of Fishing Mini-games](https://www.gamedeveloper.com/game-platforms/taxonomy-of-fishing-mini-games) to be the most informative.  I also did some more hands-on research with Hardik, when we played the first 3 hours of [Dredge](https://store.steampowered.com/app/1562430/DREDGE/), an indie fishing sim with a similarly creepy and eldritch vibe to what FATHOM was going for.    
   
From this research, I came up with several core principles I wanted to follow for our project's own fishing mechanics.   
The two main points were:   
- The player should always have an indication of what they are actively catching, and the opportunity to exit out/purposely fail of a catching attempt.
- The minigames involved in fishing should guide the player through a quick, three stage emotional journey.  Waiting for a chance to cast should feel relaxing, giving way to surprise when the opportunity comes, and then excitement when they have to overcome a bit of a struggle to secure their catch.
   
Armed with these insights, I made several tweaks to polish the fishing process.
- The icon that moves randomly in the reeling game changes to match the fish being caught, allowing the player quick assess what they are catching and if they truly want it.
- The [moving bar](https://github.com/nwong7/GameJam2026_FATHOM/blob/30b9667ac159397ba4eb04c4efcc423f73e638f9/Game/Fathom_Game/fishing/minigames/reeling/scripts/fish_main.gd#L41) in the reeling game fades slightly when the player is not actively catching a fish.  This makes it easier for them to abandon an attempt if the fish is not something they want by dodging the central icon.  It also highlights when they are succeeding in an attempt they actively want to pursue.
- I changed the sparkle icon to be larger and the animation so that it grows to its full size faster, giving the player more surprise when it appears and allowing the player a larger space to interact with it.  

The feedback from our playtest seems to indicate all these changes produced the effects I wanted.    
Our fishing felt engaging, a little on the difficult side, but ultimately rewarding. 

## Noah Wong
**GitHub Username:** nwong7
**Relevant Game System(s):** Enemy encounter system, fishing and reeling minigame, player input, night progression, audio, visual effects, and sanity-related mechanics.
### Claim 1 [System Interrelations] [Mastery]
#### Claim
I am claiming mastery in System Interrelations because a major part of my work involved understanding how independently developed systems interacted with one another. The enemy encounter system needed to communicate with the fishing minigame, player input, game progression, audio, visual effects, and sanity-related mechanics.
Rather than treating the enemy as an isolated feature, I designed its behavior around the existing gameplay architecture. For example, the [enemy QTE](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/fishing/minigames/reeling/scripts/moving_bar.gd) reuses the moving-bar minigame but has its own success and failure signals. The [EnemyDirector](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/enemy/enemy_director.gd) coordinates encounter progression, while the [rod's](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/player/rod/rod.gd) input detection prevents conflicting interactions between fishing and enemy clicks
This required considering not only how each individual feature should function, but also how it should behave when another system interrupts it. Encounter cancellation, cleanup, and ending-state handling were particularly interesting and important aspects of making these interactions reliable.

#### Technical Approach:
- **Fishing Minigame Integration**: Extended the existing moving-bar minigame with a separate enemy QTE pathway. This allowed the enemy system to reuse established gameplay functionality without interfering with normal fishing.
- **Enemy Encounter Management**: Developed the EnemyDirector to coordinate enemy spawning, encounter progression, QTE outcomes, and cleanup.
- **Player Input**: Modified fishing rod's interaction logic to detect when the cursor was hovering over an enemy, preventing the normal casting action from activating during an enemy interaction.
- **Game-State Integration**: Connected the enemy system to the broader game flow so that encounters could be stopped when the game transitioned into an ending state.

#### Development and Iteration
One of the more interesting challenges was making the enemy encounter system coexist with the fishing mechanics without requiring an entirely separate gameplay mode. I wanted the player to recognize the existing reeling interaction while having to apply it in a completely different context.

This required separating the enemy QTE from the normal fishing QTE while still reusing the same moving-bar functionality. I also had to account for situations where one system could interrupt another, such as an encounter ending while an enemy was active or the player attempting to cast while interacting with an enemy.

I developed these features on a separate Git branch and integrated them into the latest version of the team's project. This required being mindful of existing changes to the fishing, Shop, and puzzle systems so that my additions would not overwrite other team members' work.

#### Testing and Evaluation
During integration, I paid particular attention to edge cases involving interactions between systems. These included whether an enemy could interrupt normal fishing, whether a failed encounter would properly resolve, whether active encounters would stop when the game ended, and whether normal fishing could resume afterward.

I also considered how the enemy QTE should handle both success and failure independently of the normal fishing sequence. These considerations helped me to better understand the value of managing system states, signals, and cleanup when multiple gameplay systems operate within the same scene.

#### Your Contribution
The enemy encounter implementation and its associated integration work were completed by me. The most relevant implementation files include:
* [EnemyDirector](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/enemy/enemy_director.gd) — Coordinates enemy encounters and their progression.
* [Enemy QTE](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/GameJam2026_FATHOM/Fathom_Game/fishing/minigames/reeling/scripts/moving_bar.gd) — Extends the existing reeling minigame with enemy-specific behavior.
* [Fishing Rod Interaction](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/player/rod/rod.gd) — Handles cursor detection and prevents conflicting fishing interactions.


### Claim 2 [Evaluation and Iteration] [Mastery]
#### Claim
I am claiming mastery in Evaluation and Iteration because I consistently approached development as a process of observing how players interacted with the game, identifying opportunities for improvement, developing potential solutions, and integrating those solutions into the existing project.
I approached the enemy system as an extension of the game's core gameplay loop rather than an entirely separate mode. After sharing the game with friends and playtesters, collecting feedback on the minigames, and exploring possible additions to the established gameplay, I developed ideas through research, concept art, and experimentation. The majority of these supporting assets and design explorations can be found in this separate [Google Drive folder](https://drive.google.com/drive/folders/1nRLHyjLx-MYC3NxazAI4mZGXZYa5i1eN?usp=sharing).
The intention was to create a moment where the player recognizes a familiar mechanic but must apply it under unfamiliar circumstances. 

#### Technical Approach
- **Enemy Encounter Design**: Developed the enemy QTE by repurposing the existing reeling interaction for a different kind of threat. This introduced a new form of pressure without requiring the player to learn an entirely new minigame.
- **Player Decision-Making**: Intended the encounters to present urgent gameplay decisions that required players to consider their sanity levels, confidence with the fishing minigame, and limited resources such as remaining casts and time in the night.
- **Rapid-Casting Warning**:  Added a system that monitors repeated player casting and triggers a flashing background warning. This was directly informed by observing playtesters who repeatedly cast while attempting to explore different endings.
- **Visual and Audio Feedback**:Incorporated warning backgrounds, distorted audio, and encounter presentation effects to communicate changes in the game's state and reinforce the atmosphere surrounding enemy encounters.

#### Development and Iteration
The enemy QTE was designed to introduce a new form of pressure by repurposing the reeling interaction for a different kind of threat. The hope was to encourage players to assess their sanity, familiarity with the fishing mechanics, and remaining resources before choosing how to respond.

Similarly, the rapid-casting warning came from observing how playtesters interacted with the game. Rather than treating repeated casting as an isolated input issue, I used it as an opportunity to make the environment respond to the player's behavior.

I also explored several visual and behavioral directions for the enemy before settling on the implementation used in the final project. This involved researching how other horror games presented threats, developing concept art, and considering how the enemy could fit into the existing gameplay without disrupting the core fishing loop.

Throughout development, I communicated my progress with affected members of the team, separated my work into Git branches for integration, and adjusted my implementation to accommodate the evolving state of the project.

#### Testing and Evaluation
My evaluation process involved observing the current state of the game, gathering feedback from playtesters, and identifying specific areas where new mechanics or refinements could improve the experience.

The rapid-casting warning was one direct example of translating an observed player behavior into a gameplay feature. The enemy system was another, as I wanted to introduce a new challenge that built upon the mechanics players had already learned rather than asking them to abandon the established fishing loop.

During implementation, I also evaluated technical edge cases involving interrupted encounters, QTE outcomes, player input, and ending transitions. This helped ensure that the new mechanics were designed with the broader project in mind.

#### Your Contribution
I independently developed the enemy encounter system, enemy QTE extension, rapid-casting warning, and associated integration work. I also created and explored supporting concept art and design materials.

Supporting documentation and artifacts include:
* [Enemy Concept Art and Development Materials](https://drive.google.com/drive/folders/1nRLHyjLx-MYC3NxazAI4mZGXZYa5i1eN?usp=sharing) - Visual explorations and supporting design work.
* [Enemy Encounter Implementation](https://github.com/nwong7/GameJam2026_FATHOM/tree/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/enemy) - Enemy scripts, scenes, and supporting assets.
* [Enemy QTE](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/GameJam2026_FATHOM/Fathom_Game/fishing/minigames/reeling/scripts/moving_bar.gd) - Implementation of the enemy-specific reeling interaction.
* [Rapid-Casting Warning](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/areas/main.gd) - Rapid-casting detection and warning presentation.

### Claim 3 [Design Context] [Mastery]
#### Claim
I am claiming mastery in Design Context because I researched and drew inspiration from a variety of games and design approaches when developing FATHOM. I wanted to understand how existing games created memorable horror experiences, communicated threats, and balanced unfamiliar challenges with established gameplay systems.

When the project was first hitting its stride in October 2026, I conducted extensive research into horror games that explored eldritch and Lovecraftian themes. Games such as Bloodborne, with its unique Insight system, and Slay the Princess, with its narrative approach to balancing horrific scenarios with overarching mystery, helped shape my approach to the atmosphere and flavor of the experience we wanted to provide.

Meanwhile, the gameplay elements were primarily inspired by my experiences with Alien: Isolation, with its intelligent Xenomorph, and Destiny 2, with its layered raid encounters. These games helped shape my interest in challenges that reward player awareness and understanding of game systems.

#### Technical Approach
- **Horror and Atmosphere**: Researched games that use uncertainty, psychological tension, and eldritch themes to create memorable experiences. I wanted to incorporate these ideas into FATHOM without losing the recognizable presentation of a fishing simulator.
- **Enemy Behavior**: Drew inspiration from Alien: Isolation and its approach to enemy behavior, particularly the idea of a threat that makes the player reconsider their normal actions and surroundings.
- **Gameplay Complexity**: Looked at games such as Destiny 2 for examples of encounters that reward players for understanding mechanics, managing resources, and responding to changing situations.
- **Familiar Mechanics in Unfamiliar Contexts**: Used the existing fishing QTE as the foundation for enemy interactions, allowing the player to encounter a familiar mechanic with different consequences.

#### Development and Iteration
For FATHOM, I wanted to explore how a familiar fishing-simulator presentation could be used to create an unexpected horror experience. Fishing is normally a relatively calm activity built around patience and anticipation. However, in a manner similar to Dredge, introducing an enemy into that environment creates an opportunity to turn those same expectations against the player.

I wanted encounters to feel like disruptions of the player's established routine rather than ordinary combat encounters. Reusing the fishing QTE for enemy interactions was one way to achieve this: the player is given something familiar, but the context and consequences are altered to provide an escalation in gameplay.

These ideas also influenced my approach to the visual and audio presentation of the enemy. I explored different concepts and supporting assets to determine how the creature could feel distinct from the ordinary fishing environment while still fitting within the project's existing visual identity.

#### Testing and Evaluation
When evaluating the design, I considered whether the enemy encounters felt like a natural extension of FATHOM's existing mechanics rather than a disconnected gameplay feature.

I also considered how the game's atmosphere and presentation could establish tension without making its core interactions unnecessarily confusing. Reusing the reeling minigame was one way to maintain familiarity while changing the stakes of the interaction.

Ultimately, my goal was to contribute a system that makes the player question the safety of an activity they had previously learned to trust.

#### Your Contribution
The research, design direction, and implementation decisions surrounding my enemy encounter work were developed by me. My research drew upon the various games and design approaches. [Here](https://docs.google.com/document/d/1CZwhxAY_EiM5pDgVku8OeVcDQNE06hpDDzFj9myC_9E/edit?usp=drive_link) is the documentation. Games I drew inspiration from included:
* Bloodborne - Its Insight system and use of eldritch themes
* Slay the Princess - Its approach to narrative uncertainty and interleaved horror scenarios
* Alien: Isolation - Its enemy behavior and use of player uncertainty
* Destiny 2 - Its layered encounters and emphasis on understanding gameplay mechanics
* Dredge - Its combination of recognizable fishing-simulator mechanics and unsettling horror atmosphere
This research helped inform the design direction for the enemy encounter system and its integration into *FATHOM*.

## Lucas Gobaco

### Claim 1 [Code Standards and Review] [Developed]

### Competency Claim: Code Standards and Review [Developed]

**Relevant Game System(s):** Vendor/shop system; enemy encounter system (code review)

#### Claim

I wrote readable, consistent GDScript in my vendor system, and I can give technically specific review feedback on a teammate's code. The evidence is my code review of PR #20, the enemy encounter system: I requested changes with three inline comments. It also includes the standards I followed in my own shop code: static typing, unique-name node references, and price rules kept in one place.

#### Technical Approach

Reviewing PR #20: The PR added 1,393 lines connecting a new enemy system to the fishing minigame, the rod and the shared `main` scene. My vendor system depends on all of those, so a careless integration could break fishing for everyone. I reviewed for three kinds of problems:

- **Behavior.** After playtesting I found out that if an enemy pops up while fishing you couldn't click on the enemy.
- **Robustness.** The director finds the QTE through a hard-coded path, `"CanvasLayer/HardikFishing/QTE/MovingBar"`
- **Maintainability.** I suggested a single `_release_rod()` helper so a later change in the same rod and state reset only happens in one place 

I kept the review to three points that each name a line, explain what goes wrong, and propose a fix.

Standards in my own code:
- [`shop.gd`] It finds UI nodes by unique name (`%BuyList`, `%SellList`)
- [`shop_item.gd`] Shop entries are a typed `ShopItem` resource with an `Effect` enum instead of strings. 
- Price and sold-out rules each live in one function [`get_price()` / `is_sold_out()`], so the UI and purchase logic can't disagree.

#### Development and Iteration

- **Inventory refactor.** Selling started as a button in the inventory . When I built the shop, I pulled the selling logic into a reusable `sell_item(index) -> bool` that returns success, so the shop and the inventory could share it. I later removed the inventory's sell button because making selling and the shop system only at night made the vendor system easier to understand and more accessible for new players if it showed up by itself after each night.
- **Typing fix.** In [479f905](https://github.com/nwong7/GameJam2026_FATHOM/commit/479f905) I fixed a variable declared without a type, alongside the equipped-item bug fix.

#### Testing and Evaluation

- I confirmed the timeout bug when playtesting
- **Remaining shortcomings in my own code.** `shop.gd` still gets the rod with `owner.get_node("Rod")` and casts `owner as Main`. 
- **Review limitation.** The comments were short. Being more verbose could help them integrate the fixes.

### Your Contribution

The review and the shop code are mine. PR #20 was written by Noah (nwong7).

#### Supporting Evidence

- [PR #20 review]: the full review in context.
- [shop.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/8f3263bd8cf88d195f09144af900a327abdcde6d/Game/Fathom_Game/shop/shop.gd): typed, data-driven shop code.
- [479f905](https://github.com/nwong7/GameJam2026_FATHOM/commit/479f905): typing fix and bug fix.

### Claim 2 [Versioning and Team Development] [Developed]

### Competency Claim: Versioning and Team Development [Developed]

**Relevant Game System(s):** Vendor/shop system, and its integration with the night, inventory, fishing, and tutorial systems

#### Claim

I'm claiming Versioning and Team Development at Developed. I used Git and our team's workflow to build the vendor system alongside other people's systems, and integrated it safely. I built the vendor system on its own branch, merged `main` and the newly integrated tutorial branch into it, and resolved conflicts by hand. I tested the combined build before merging it into `main` through a pull request.

#### Technical Approach

The vendor system changes files that teammates were editing at the same time: `main.gd`, `world.tscn`, `player.gd`, `inventory.gd`, and `inventory.tscn`. While I worked, `main` was also reorganized, and the tutorial was being.

- **A separate branch.** I worked on `vendor-system` so `main` stayed playable for the team while the shop was unfinished.
- **Merging `main` into my branch, not the reverse.** Before merging, I merged `main` into `vendor-system`. That let me resolve conflicts and test on my branch without risking `main`. The other option, merging straight into `main` and fixing it afterward, would have left the team with a broken `main`.
- **Testing with the tutorial before it reached `main`.** The tutorial and the shop both change `main.gd` and `world.tscn`, so I merged the tutorial branch into mine to test them together first.
- **Merging through a PR.** The final merge went in through [PR #16].

**Team process:** Each team member was responsible with their own system and before merging, resolved conflicts on their own before sending a pull request so other team members could review and approve.

#### Development and Iteration

- **[PR #5], "simple coins system": my first PR, coins only. 
- **Branch work:** item prices and player coins [023a811], the coin label [94096f3], selling (20f64eb], the shop between nights [8d64640] the debug skip-night key [c4cc6f5], and removing inventory selling [57124ba] were all commits that I implemented.
- **[PR #15]** "vendor system
- **The merge with `main`** [ad6245f] I resolved conflicts in `main.gd`, `world.tscn`, `player.gd`, `inventory.gd`, and `inventory.tscn`. 
- **[PR #16]**: the final merge of the vendor system into `main`.

#### Testing and Evaluation

- After each merge I playtested to check that nothing from either side was lost. The debug key made it quick to reach the shop repeatedly.

### Your Contribution

The branch, the merges, the conflict resolutions, and the PRs are mine. The code I merged with came from teammates: (ex: tutorial by Eleni)

**Generative AI:** Claude helped draft the wording of this claim

#### Supporting Evidence

- [ad6245f]: merge of `main` into `vendor-system` with hand-resolved conflicts in 5 files.
- [e339975]: merge of the tutorial into `vendor-system`, so they were tested together before reaching `main`.
- [PR #16]: the final integration PR.

## Eleni Chatzigeorgiou
### Competency Claim: Engine Usage [Mastered]

**GitHub Username:** courageousstrawberry

**Relevant Game System(s):** Night and clock system, fishing minigames, tutorial

#### Claim
I am claiming mastery of Engine Usage because, during my time working with FATHOM, I utilized a lot of the various features of Godot to design and the fishing system, the tutorial, and night system.

#### Technical Approach
Since FATHOM is played in timed nights, the game has to stay consistent when the clock overlaps with other systems. Furthermore, since the night system was added after a lot of the already-existing game features, it was important to make it feel purposeful and to make it obvious when the player is transitioning into a new night.
The tutorial was challenging because I wanted to turn it into an effective tutorial, which waits for the player to do the action and shows visually how to do the action. For the fishing system, I had to put together a large variety of nodes and work with their collision boxes, which was challenging to get synched up.
- Technical Considerations
    - Night System: Incorporate it into the already existing game features
    - Fishing System: Balance the difficulty, but make it unique so that it doesn't get boring
    - Tutorial: Balance effectiveness and interractivity
- Godot Structures used: Among many of the features of Godot, to make the fishing game, I utilized Node2D, Sprite2D, GrooveJoint2D, StaticBody2D, Collision Shape2D, Area 2D, and a TextureProgressBar (you can see this in [fishing_mechanic.tscn](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/fishing/minigames/reeling/fishing_mechanic.tscn). For the tutorial, I worked with TextureRect, AnimationPlayer, and RichTextLabel Nodes. For the night system, I also worked with Labels and set up signals so that there is an overlay when the night ends (you can find the scene structure in [NightOverlay.tscn](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/night/NightOverlay.tscn). So, I have used a wide range of features in Godot and have become comfortable using them.

#### Development and Iteration
The first thing that I developed for this project was one of the minigames in Godot. I began without having any idea of how to implement a fishing game similar to Stardew's. So, I actually found this [tutorial](https://youtu.be/eHBPw8Z3l0w?si=j2Q9zJmQkdEPqOLV) and followed it step by step to get an idea of how all the nodes work together. 

As I became more familiar with using Godot through the exercises and some experimentation that I did on my own, I moved on to implement a more challenging night system. While I was mostly dealing with nodes for the fishing system, the night system posed a different challenge of synching it up with the rest of the game in a way that made it purposeful. This involved a lot of signaling between my night system scripts and main. Furthermore, at first, the night system was just a digital clock at the top of the screen. However, that made it not as relevant to the game and it was not clear when one night ended and a new night began. So I brainstormed ways to make the night system more of a core system in the game and I decided to include a ColorRect. This ColorRect is usually invisible during the duration of the game, but it does fade to black once the night ends and then displays the number of the new night before fading out again. Despite being a simple choice, it made a big difference in the gameplay because the player now registers each night as starting over in a new night. One last challenge of the night system was synching it up to the fishing game. If the clock reaches 5am and the player is still fishing, the night system will actually wait for the player to finish fishing before transitioning to a new night. Furthermore, when the ColorRect fades in and out, the players actions completely freeze, so the player cant cast or open the inventory while the new night count is being displayed. The night system is really where I was able to use my knowledge of Godot to independently make something new that adds to our game. You can see all of the changes that I made to create the night system [here](https://github.com/nwong7/GameJam2026_FATHOM/commit/c58448cff0ecc392888b43382eefeee1469b4a4b) and [here](https://github.com/nwong7/GameJam2026_FATHOM/compare/main...d8f79ec42d961d761529f7dc209314badd1e8592).

Lastly, the tutorial system was simpler because I learned so much from working on the fishing and night system. I got the idea to add a simple walkthrough tutorial because we had our game play tested during the GDAC Prototype and Playtesting night. A lot of time, we had to explain the controls of our game and a lot of play testers wished there were a simple tutorial that they could follow. So, Noah made an animated sprite character and I added this character into Godot to use them as a character that helps explain the core game mechanics to the player. I utilized dialogue boxes and signaling so that the tutorial pauses between player actions.

#### Testing and Evaluation
I tested the night system multiple times and that's where I got the idea to use a fade-in black screen to signal when a new night has started, similar to FNAF's mechanic. We also had multiple people playtest our game during GDAC's prototype and playtesting night and these people were struggling to remember all the key binds. So I got the idea to add in an interractive tutorial at the beginning.

Although the tutorial was effective during the game festival at the end of the quarter, I believe I could make it even better and more fun for the user. I watched [this video](https://www.youtube.com/watch?v=-GV814cWiAw) by GMTK and they go over how to improve tutorials and to make them fun, interactive, to split up the tutorial and use affordances.

Instead of spawning an evidence piece, if I had time, I would let the player experiment with the game first. Then, once they catch a piece of evidence, it would trigger the tutorial for the detective and evidence system.

#### Your Contribution
- [Night System](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/night) - This folder encompasses the entirety of the night system that I worked on. I created all of the mechanics for it, except for the UI of the analog clock, which was completed by Nicky. I had to set up some signaling, which I referenced [this guide](https://docs.godotengine.org/en/4.7/getting_started/step_by_step/signals.html) to do so.
- [Fishing Minigame](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/fishing/minigames/reeling/scripts) - These are all the scripts that I created and worked with to create the core logic of the fishing minigame and it demonstrates how I coordinated the inner rectangle bar to show the progress of the user when catching the fish. I utilized this [tutorial](https://youtu.be/eHBPw8Z3l0w?si=j2Q9zJmQkdEPqOLV) to help me set it up and also had some issues with the nodes falling outside of the collision box so I used AI to help troubleshoot that.
- [Tutorial](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/tutorial) - I created the entirety of the tutorial system. The core dialogue system that I used was actually created by Noah and I copied it over to use it for the tutorial as well.

### Competency Claim: Design Patterns[Developed]

**GitHub Username:** courageousstrawberry
**Relevant Game System(s):** Fishing system (state machine), night system (signals and autoload), and how both connect to main.gd

#### Claim
I am claiming Developed in Design Patterns. On FATHOM I applied three patterns to real problems in the game: a state machine for the fishing minigames and the observer pattern (Godot signals) for the night system.

#### Technical Approach
State Machine: fishing
In the game jam version, nothing tracked whether a minigame was running. During a minigame the player could still cast, open the inventory, or click sparkles. The reeling animation could also play while another minigame was open.
- [fishing_manager.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/fishing/minigames/reeling/scripts/fishing_manager.gd) holds one state (`IDLE`, `QTE` or `REELING`), changes it through `set_state()`, and emits a `state_changed` signal.

Observer: signals
The night system was added after most of the game already existed, so it had to affect existing systems (spawning, casting, the HUD, the endings) without rewriting each one.
- `NightManager` (in the [night folder](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/night)) emits `night_start`, `time_changed`, `night_end` and `max_nights`.
- The night overlay ([NightOverlay.tscn](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/night/NightOverlay.tscn)) listens to update its labels and run the fade, the analog clock listens to `time_changed`, and `main.gd` connects `night_end` to `_stop_activity()` and `max_nights` to `_trigger_ending()`.
- Changed problem: When the final-night ending was added, it needed one more signal and one connection, with no change to the clock logic. The Godot [signals guide](https://docs.godotengine.org/en/4.7/getting_started/step_by_step/signals.html) was my reference.

#### Testing and Evaluation
- Fishing: I tried every action during each minigame (casting, opening the inventory, clicking sparkles) and confirmed only the minigame responded.
- Night: confirmed that when the clock reset, the black rectangle would fade in and redirect player to the shop

#### Your Contribution
I implemented this changes myself with some help from AI to debug and [this page](https://www.geeksforgeeks.org/system-design/observer-pattern-set-1-introduction/) to learn about the observer design pattern.

- [Fishing state machine commit](https://github.com/nwong7/GameJam2026_FATHOM/commit/c5b1e194ece8528758c992e8d119825c50d015cb) - Shows the move from the jam version to a state machine.
- [night-system branch](https://github.com/nwong7/GameJam2026_FATHOM/tree/night-system) - Shows the signal-based night system being built.
- [fishing-fix branch](https://github.com/nwong7/GameJam2026_FATHOM/tree/fishing-fix) - Shows the fishing work in isolation.
- [main.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd) - Shows how the managers connect to the rest of the game.

### Competency Claim: Debugging and Testing [Developed]
**GitHub Username:** courageousstrawberry
**Relevant Game System(s):** Fishing system

#### Claim
When the fishing system was first developed for the game jam, it had a few bugs. One of these bugs was that, once the fishing game triggered, the player would still be able to open their inventory or accidentally click on the screen and the reeling animation would play while the fishing minigame was still open. I cleaned up these bugs to make for cleaner gameplay.

#### Technical Approach
My goal was to fix all the fishing game bugs, to make the fishing state cleaner.
You can see all the changes I made through [this commit](https://github.com/nwong7/GameJam2026_FATHOM/commit/c5b1e194ece8528758c992e8d119825c50d015cb).

First, I slightly restructured the fishing system by adding a state machine for the fishing mechanic in [fishing_manager.gd](https://github.com/nwong7/GameJam2026_FATHOM/commit/c5b1e194ece8528758c992e8d119825c50d015cb#diff-8ad5e214dd1684102492a23430814168178d976ec6be654e4b0f568280665051) This manages three states:
- IDLE    = free to cast / click sparkles / open inventory
- QTE     = moving-bar timing minigame (includes the short result delay)
- REELING = reeling minigame
I chose to incorporate a state machine because I saw from [this youtube video](https://www.youtube.com/watch?v=ow_Lum-Agbs) that it would be a really clean way to handle state transitions.

I then linked this up to [fish_main.gd](https://github.com/nwong7/GameJam2026_FATHOM/commit/c5b1e194ece8528758c992e8d119825c50d015cb#diff-033da24ab7333e39adafbff8cd3d228dbe501f63e48a9d867fed867a3e89f0c2). I added a new function called [_on_fishing_state_changed()](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd#L283) in main.gd to handle the state changes

#### Development and Iteration
When our game was played by a GDAC officer at the end of the game jam, they became confused because they were still able to cast even when they had a fishing minigame already running. Not only did this distract from the difficult fishing minigame, but it also confused the player. So, I made it the first priority to try and figure out a good way to fix this issue and I found out about state machines in Godot through the youtube video that I linked above. I incorporated the strategy used in the youtube video and applied it to our game so that the QTE and REELING games block the player from casting, opening inventory, and clicking any sparkles.

#### Testing and Evaluation
I tested my implementation by trying to perform various actions while I was playing a fishing minigame and made sure that I couldn't do any other actions, except for playing the minigame.

### Your Contribution
While I learned about the implementation of state machines from [this youtube video](https://www.youtube.com/watch?v=ow_Lum-Agbs), I implemented it all myself in to our game within the context of our fishing minigame. 

You can see all the changes I added from [this commit](https://github.com/nwong7/GameJam2026_FATHOM/commit/c5b1e194ece8528758c992e8d119825c50d015cb), which was also linked above.

### Competency Claim: Versioning and Team Development [Developed]

**GitHub Username:** courageousstrawberry
**Relevant Game System(s):** Tutorial, night system

#### Claim
For each of the game systems that I developed, I used git to update the repository. I used branches to make changes to each system independently, without breaking the main branch and merged the branches back into main when everything was complete and functioning.

#### Technical Approach
I utilized the following git commands:
- git add
- git merch
- git push
- git fetch
- git branch
- git checkout

To create branches and update my work on git, in order to coordinate reliable development. Our team also organized meetings throughout the quarter where we each shared specific, quantifiable goals and systems that we will work on for FATHOM and we set deadlines for each other. We also set up a discord server for the team in order to have one place to access all of our sprites and links, and as an easy way to communicate. I made sure to contribute and communicate with the team, as well as to jump in and help whenever it was needed. We chose discord because all of the members had discord and it was the easiest way for everyone to communicate with each other.

These are the branches that I worked on:
- [night-system](https://github.com/nwong7/GameJam2026_FATHOM/tree/night-system)
- [fishing-fix](https://github.com/nwong7/GameJam2026_FATHOM/tree/fishing-fix)

#### Development and Iteration
We first made the game for a game jam this quarter, so I didn't worry about branching and versioning too much. However, we faced an issue during the game jam with a merge conflict and our main scene file became corrupted. So, for the game jam I was more careful with using branches to make edits and pushing those to main in order to prevent the main branch from breaking.

#### Testing and Evaluation
Using a git and discord combination worked really well for the team because there was no confusion with what our tasks were and it was clear on github what systems were in progress of being implemented.

#### Your Contribution
I made sure to communicate regularly to the team and mostly used the two branches above to make any fixes and update my work on those systems.
  
### Competency Claim: Game Systems [Mastered]

**GitHub Username:** courageousstrawberry
**Relevant Game System(s):** Fishing system, night system, tutorial system.

#### Claim
I am claiming a mastery because I worked on debugging the fishing system, I built up my own fishing minigame, I built up a night system from scratch, and I also developed the tutorial system for our game.

#### Technical Approach
- Fishing system: wanted an interactive minigame
    - See all relevant scripts in [this folder](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/fishing/minigames/reeling)
    - Technical considerations: balance difficulty and giving the player a challenge
    - [fishing_manager.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/fishing/minigames/reeling/scripts/fishing_manager.gd) handles the states
    - Connected fishing manager to main.gd through [_on_fishing_state_changed() function](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd#L283)
- Night system: created a clock system that ends
    - See all relevant scripts in the [night folder](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/night)
    - Technical considerations: at the end of the night, the game pauses and the player is transferred to a vendor system, game gets more difficult as nights go on
    - Linked up the last night with the bad ending
    - Developed the bad ending and insane ending in the original version of our game, which was then transferred over to this version, you can find that work [here](https://github.com/nwong7/GameJam2026_FATHOM/commit/c2db5494f011a75ba382848cf74f325f8947c558)
    - Connected endings to main through [_trigger_ending() function](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd#L267)
 - Tutorial system: walk the player step by step through core game mechanics
    - Technical considerations: had to link up the tutorial system with the actual gameplay, removed random spawning to teach player core game controls
    - Functions to spawn fish and spawn evidence, [here](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/tutorial/tutorial_manager.gd)
    - Connected tutorial to main at [line 122](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd#L122)

#### Development and Iteration
I further developed the fishing system from our game jam version and changed it to use a state machine. I made this choice after watching [this youtube video](https://www.youtube.com/watch?v=ow_Lum-Agbs) because it seemed like a logical and clean way to transition from the main game into the fishing minigame.

For the night system, I experimented on different clock systems, but decided to use the analog clock + fade-in screen in order to give the player the feeling of a time crunch, but to also be able to incorporate the vendor system at the end of each night.

We didn't have a tutorial when we first developed the game during the game jam, but I decided to add it in because a key issue between play testers was that they were unfamiliar with the game controls.

#### Testing and Evaluation

I believe my implementation of these systems allowed me to grow on my Game Systems knowledge and I'm very happy with how they turned out. The night system, tutorial, and fishing system are all three really well integrated into the final game. Of course, I can think of so many ways in which I could expand on these systems to make them more interesting and fun if only I had more time. One of my ideas is to have about 3 or 4 different fishing minigames and, each time the player catches a fish, two random games spawn in. This random generation of minigames would only happen after night 4 in order to get the user more familiar with the mechanics before they have to worry about new minigames, but it would also break out of the core loop which could make the game more interesting.

#### Your Contribution
All the work I linked above was done by me and I utilized the youtube videos already mentioned as help for the fishing game and the state machines. Nicky helped with the UI of the night system and Noah made the original dialogue system and sprites that I incorporated into the tutorial system.

### Competency Claim: System Interrelations [Mastered]

**GitHub Username:** courageousstrawberry
**Relevant Game System(s):** Fishing system, night system, tutorial system and their integration with main.gd, the vendor system, the ending system, and the dialogue system.

#### Claim
I'm claiming mastery in System Interrelations. I debugged and built the fishing system, built the night system from scratch, and developed the tutorial system. I connected all three to the main game loop and worked through the dependencies and consequences of each connection.

#### Technical Approach
- Fishing system: wanted an interactive minigame
    - See all relevant scripts in [this folder](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/fishing/minigames/reeling)
    - [fishing_manager.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/fishing/minigames/reeling/scripts/fishing_manager.gd) owns the fishing states. It communicates with the rest of the game through [_on_fishing_state_changed() in main.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd#L283). Because of this, the minigame doesn't need to know how the world, the player, or the clock behave. Main reacts to its state changes.
    - The main design consequence was difficulty. Fishing is the core loop, so its challenge affects how much the player earns, how much time they spend, and how they feel about the time crunch from the night system.
- Night system: created a clock system that ends
    - See all relevant scripts in the [night folder](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/night)
    - When the clock runs out, the game pauses and hands the player to the vendor system. This means the night timer controls how long the fishing loop runs, and it also controls when the economy and vendor phase start.
    - Difficulty scales as nights progress, so the night count determines the fishing difficulty.
    - The final night is linked to the bad ending. I developed [_trigger_ending()](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd#L267), which connects the endings to main. The night progression helps decide the narrative outcome.
    - Developed the bad ending and insane ending in the original version of our game, which was then transferred over to this version, you can find that work [here](https://github.com/nwong7/GameJam2026_FATHOM/commit/c2db5494f011a75ba382848cf74f325f8947c558)
 - Tutorial system: walk the player step by step through core game mechanics
    - The tutorial walks the player through the core mechanics step by step. Its manager is [tutorial_manager.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/tutorial/tutorial_manager.gd), and it connects to main at [line 122](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd#L122).
    - The tutorial had to take control of systems that normally run on their own. I removed random spawning and added functions that spawn fish and evidence on demand. That way the player sees each mechanic in a controlled order.

#### Development and Iteration
Fishing: I moved the jam-version fishing to a state machine, after watching [this youtube video](https://www.youtube.com/watch?v=ow_Lum-Agbs). This gave a clean, predictable transition between the main game and the minigame. Only one system is active at a time, so the two don't interfere with each other.

Night: I tried several clock designs. I chose an analog clock with a fade-in screen because it creates time pressure and also gives a natural point to hand off to the vendor system at the end of each night.

Tutorial: The jam version had no tutorial. Playtesters kept struggling with the controls, so I added one. The goal was to improve the player's experience of every other system.

#### Testing and Evaluation
The night, tutorial, and fishing systems are well integrated into the final game. I learned a lot about how changing one system affects the others. Examples are how night length and difficulty affect fishing, how the clock triggers the vendor and ending systems, and how the tutorial needs control over spawning.

With more time I would expand the fishing system. My idea is 3 or 4 different fishing minigames, with two random ones spawning each time a fish is caught. This would only start after night 4. By then players would know the core mechanics, and the variety would break up the core loop. This would change difficulty pacing, the tutorial (which would need to introduce the new minigames), and the time pressure of the night clock.

#### Your Contribution
All the work I linked above was done by me and I utilized the youtube videos already mentioned as help for the fishing game and the state machines. Nicky helped with the UI of the night system and Noah made the original dialogue system and sprites that I incorporated into the tutorial system.

### Competency Claim: Design Context [Developed]

## Hardik Sharma

**GitHub Username:** HS-Notes  
**Relevant Game System(s):** 3D Cutscene, 2D & 3D Water Shaders, Fishing Casting QTE, Environment Art & 2D Water Visual Hierarchy

#### Claim - Engine Usage (Mastered)
I am claiming mastery of Engine Usage for building across both Godot's 2D and 3D pipelines—integrating hand-modeled Blender assets and animations, writing custom 2D and 3D GDShaders, and implementing the initial fishing QTE scene.

#### Technical Approach
- **3D Cutscene & Import Pipeline:** Modeled and animated custom assets in Blender, imported them into Godot ([3d_cutscene_files](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/3d_cutscene_files)), configured custom materials, and set up `AnimationPlayer` autoplay behavior while managing Godot's imported-scene settings so animation and material overrides persisted cleanly.
- **Custom GDShaders (2D & 3D):** Built a custom 3D water shader ([3d_cutscene_files/shaders](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/3d_cutscene_files/shaders)) for surface motion and lighting in the cutscene, and custom 2D water shaders ([shaders](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/shaders)) for the main gameplay scene.
- **Fishing QTE Scene:** Constructed the first-stage casting QTE ([hardik_fishing.tscn](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/fishing/minigames/casting/hardik_fishing.tscn)) to detect timed player input and hand off state directly into the reeling minigame.

#### Development and Iteration
- Started the 3D water shader and casting QTE from base tutorials, then adapted their uniforms, lighting response, and scene structure to match *FATHOM*'s dark palette and game loop.
- Debugged discrepancies between how the 2D water shader rendered in the Godot Camera Preview versus at runtime in the night scene, tuning shader uniforms so the surface stayed consistent in-game.
- Resolved imported-scene warnings in the 3D cutscene so material edits and autoplay animation tracks saved properly without being overwritten on re-import.

#### Testing and Evaluation
Verified each system in-engine and during Game Jam end-to-end playtests to confirm the cutscene played reliably on load, shaders rendered consistently across scenes without obscuring UI, and the QTE transitioned cleanly into the reeling phase.

#### Your Contribution
- [3D Cutscene Assets](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/3d_cutscene_files) – Hand-modeled and animated in Blender, then configured with custom materials and autoplay in Godot.
- [3D Water Shader](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/3d_cutscene_files/shaders) – Custom Godot 3D water shader adapted from this [tutorial](https://youtu.be/XjCh2cN3Mfg) for *FATHOM*'s dark cutscene lighting.
- [2D Water Shaders](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/shaders) – Custom 2D water shaders written for the main gameplay area.
- [Fishing Casting QTE](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/fishing/minigames/casting/hardik_fishing.tscn) – First-stage QTE adapted from this [tutorial](https://youtu.be/9V7BCPwcD3A) and integrated with the team's reeling minigame.

#### Claim - Interaction Design (Developed)
I am claiming Developed proficiency in Interaction Design for designing the opening fishing QTE interaction and shaping the main environment's visual hierarchy so gameplay cues and UI stay immediately readable against animated water.

#### Technical Approach
- **Timed Reaction Mechanic:** Designed the casting QTE ([hardik_fishing.tscn](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/fishing/minigames/casting/hardik_fishing.tscn)) to bridge the calm waiting phase and the high-tension reeling phase with a clear, responsive input window.
- **Visual Clarity & Affordances:** Paired the environment art ([areas/sprites](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/areas/sprites)) and 2D water shaders ([shaders](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/shaders)) using controlled contrast and a dark palette so active foreground elements—the cast, sparkles, and UI overlays—stand out without breaking the eldritch tone.

#### Development and Iteration
- Iterated on the 2D water motion and color values so the surface felt eerie and alive without competing visually with fishing indicators or the night clock UI.
- Refined the QTE handoff into the reeling minigame with teammates during Game Jam playtesting to eliminate jarring transitions and make the two-stage fishing loop feel cohesive.

#### Testing and Evaluation
Tested through repeated end-to-end playtests during the GDAC Fall 2026 Game Jam, checking that players could immediately read fishing cues against the water background and react consistently during the QTE before entering the reeling phase.

#### Your Contribution
- [Fishing Casting QTE](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/fishing/minigames/casting/hardik_fishing.tscn) – Implemented the opening QTE mechanic (aided by this [tutorial](https://youtu.be/9V7BCPwcD3A)) and integrated its handoff into the reeling loop.
- [Environment Art](https://github.com/nwong7/GameJam2026_FATHOM/tree/main/Game/Fathom_Game/areas/sprites) & [2D Water Shaders](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/shaders) – Created the main scene visuals and tuned shader contrast for foreground readability.

## Nicky Li
## Competency Claim: Engine Usage [Mastery]

**GitHub Username:** nickyli2028
**Relevant Game System(s):** Night HUD (analogue clock, moon), help popup, inventory UI

### Claim

I am claiming Engine Usage because I built several UI and presentation features directly in Godot, using control nodes, custom _draw(), tweens, StyleBox theme overrides, node groups, signals, and exported variables.

### Technical Approach

- **Analogue clock** (https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/night/scripts/analog_clock.gd) A custom control that draws a pixel-art clock face and hands in code. grid_size, pixel_scale and sweep_time are @export variables so the look can be tuned in the inspector. The hands move with tween_method, and queue_redraw() repaints the clock as it changes.
- **Moon** (https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd) The moon's Y position is interpolated between two exported values using the night's progress, so it travels down the sky over the course of the night.
- **Help popup** (https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/menu_screens/scripts/help_pop_up.gd) A "?" button and panel built in code, replacing the always visible controls text.
- **Inventory highlight** (https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/inventory/inventory.gd) I overrode the ItemList styles selected, selected_focus, hovered_selected and hovered_selected_focus with a copy of the existing panel's StyleBox, so the selected item has the same bordered look as the other boxes.

### Development and Iteration

- The first moon version tweened to each new time on every 10-minute tick, which looked stepped. I changed it to read a continuous time value from the night timer every frame, which is smooth and pause-safe. I kept the clock on the tweened version.
- The inventory highlight started as a flat white box, then changed to reuse the panel style so it matched the other boxes. It then needed all four selected-state styles, because the default grey hover colour covered the outline.

### Testing and Evaluation

I checked the moon by seeing how it moved at each 10min interval and what happened when transitioning to a new night. I tested the inventory by selecting and hovering over items

### Your Contribution

- [Analogue clock](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/night/scripts/analog_clock.gd), [moon](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd), [help popup](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/menu_screens/scripts/help_pop_up.gd), [inventory highlight](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/inventory/inventory.gd).
- The night timer and its signals were built by Eleni, and the inventory was built by Josh. I built the visual layer on top of them.
- Had claude check my code for the analog clock

---

## Competency Claim: System Interrelations [Mastery]

**GitHub Username:** nickyli2028
**Relevant Game System(s):** Night system, fishing/rod input, inventory, detective window, help popup

### Claim

Each feature I added depends on a system I didn't write, so I had to work out how they affect each other and what happens when one interrupts another.

### Technical Approach

- **Night timer → moon:** I added get_smooth_minutes() to [NightManager](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/night/scripts/night_manager.gd), which combines minutes_passed with how far the tick Timer has progressed. Because it reads Timer.time_left, it freezes whenever the game pauses the timer, with no extra pause logic. It returns the final value once the night is over and snaps back to zero when a new night starts.
- **Help popup → rod:** Clicking "?" originally also casts the rod, since the rod polls Input and never sees whether the UI consumed the click. I added _mouse_over_blocker() to [rod.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/player/rod/rod.gd), which uses gui_get_hovered_control() and walks up the parents looking for a blocks_cast group. Any future window can join the group to block casting.
- **HUD and screens:** In [main.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd) _process, the clock, analogue clock and help button hide whenever inventory.visible or detective_window.visible is true. I polled visible instead of hooking the open and close functions because the screens close with a drop-out animation, so this stays correct however they are opened or closed.

### Development and Iteration

The HUD hiding initially didn't hide the analogue clock, because AnalogClock was a separate node from the Clock node I was hiding. Moving it under Clock fixed it.

### Testing and Evaluation

clicking "?" doesn't cast, opening the inventory mid-night hides the clock and shows it again afterwards, seeing if pausing freezes the moon.

### Your Contribution

- [NightManager](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/night/scripts/night_manager.gd) [rod.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/player/rod/rod.gd) [main.gd](https://github.com/nwong7/GameJam2026_FATHOM/blob/main/Game/Fathom_Game/areas/main.gd)
- Noah also modified `rod.gd` for enemy hover detection, so my change there is limited to _mouse_over_blocker() and the extra cast condition.

---

## Competency Claim: Debugging and Testing [Mastery]

**GitHub Username:** nickyli2028
**Relevant Game System(s):** Clock, moon, inventory UI, reeling minigame

### Claim

I debugged problems that were hard to see, where the code looked correct but the scene or setup was wrong.

### Technical Approach

- **Clock didn't tick:** The overlay still had the old lambda connected to time_changed, so my handler never ran, and its @onready path pointed to a node that didn't exist, so analog_clock was null. I moved the signal connection into the clock script so the overlay no longer needs a cross-scene node path.
- **Code in the wrong script:** I hit "Identifier not declared" errors because functions were pasted into the wrong file (_set_display() calls in main.gd, get_smooth_minutes() in night_overlay.gd). The file and line number in the error showed which script owned the problem.
- **Inventory hover:** The grey hover box covered the selected outline because ItemList has separate styles for each selected/hovered/focused combination. I overrode all four.
- **Reeling bar bounce:** The bar didn't bounce because its collision shape was a small square in the middle of the bar and there was no physics floor beneath it. I added a StaticBody2D floor and offset it to account for the smaller collider.

### Testing and Evaluation

I used the Debug → Visible Collision Shapes function and the errors tab.

---

## Competency Claim: Design Context [Mastery]

**GitHub Username:** [nickyli2028]
**Relevant Game System(s):** Trailer, press kit

### Claim

I am claiming Design Context because I made Fathom’s trailer, and the trailer's structure was a deliberate decision about how to present a horror game that looks like a cozy fishing game. I chose which parts of the game to show, in what order, and how to build tension so the viewer experiences the same shift the player does.

### Technical Approach

**The problem:** Fathom’s main appeal is the contrast between a calm, familiar fishing loop and an escalating sense of dread. A trailer that only showed fishing would look like a relaxing game, and one that was all horror would give away the surprise and lose the contrast.

**The structure:** I built the trailer in three beats:

1. **Eerie calm.** Opens with Roy hinting at a danger
2. **Descent into madness.** It builds through the sanity meter, eerie audio to show the player's grip on reality slipping as the nights go on.
3. **Jumpscare.** It ends on a jumpscare that pays off the tension and shows that the game is more than a relaxing fishing sim.

**Why this approach:** the ending on a jumpscare gives the trailer a memorable final beat, and showing the descent in order mirrors the game's own night-by-night progression.

**How it fits the rest of the project:** The trailer shows systems built by the rest of the team, including the fishing minigames, the night system, the sanity/mood mechanics, so I had to understand how those parts work and which ones best communicate the game.

### Development and Iteration

- originally was just showing gameplay, then I decided for a more cinematic approach

### Your Contribution

- [Trailer](https://drive.google.com/file/d/1dOgsx78SYf5cPeLNJbnNAZS8v6uEtS3T/view?usp=drive_link)

# External Assets Used
### Fonts
- [Dogica](https://www.dafont.com/dogica.font)  (Used as an initial font during the first version)   
- [Not Jam Mono Clean 8](https://not-jam.itch.io/not-jam-mono-clean-8)  (Used for in game text)
- [Pixelout](https://www.creativefabrica.com/product/pixelout/ref/237912/) (Used for game logo)   
- [Redden](https://www.dafont.com/redden.font) (Used for team logo)   

### Art
- [Pixel Art Ocean Parallax Background](https://ashenthrone.itch.io/pixel-art-ocean-parallax-background)  (Used for opening screen)

### Stock Images
- [a-bulletin-board-covered-in-papers-and-pictures](https://unsplash.com/photos/a-bulletin-board-covered-in-papers-and-pictures-7PP4RKH8aII)  (Edited into UI asset)
- [a-white-spider-on-a-black-background](https://unsplash.com/photos/a-white-spider-on-a-black-background--h8zli5cBMA)  (Edited into evidence backgrounds)
- [knife-with-calendar-blade-and-handle](https://unsplash.com/photos/knife-with-calendar-blade-and-handle-15sBhdsysQw)  (Edited into evidence backgrounds)
- [assorted-color-disposable-cup-lot](https://unsplash.com/photos/assorted-color-disposable-cup-lot-5Wfttm2CjeI)  (Edited into evidence backgrounds)
- [distressed-black-and-white-poster-with-a-womans-face](https://unsplash.com/photos/distressed-black-and-white-poster-with-a-womans-face-ShLuGho0WV0)  (Edited into evidence backgrounds)
- [human-left-hand-on-body-of-water](https://unsplash.com/photos/human-left-hand-on-body-of-water-TJidTRilOo8)  (Edited to make the poster)
- [sun-in-blue-sky-during-daytime](https://unsplash.com/photos/sun-in-blue-sky-during-daytime-D6921AurfWE)  (Edited to make the poster)
- [hell-fire-volcano-heat-wallpaper](https://pixabay.com/illustrations/hell-fire-volcano-heat-wallpaper-1690451/)  (Edited to make the team logo)

### Audio
- [Suits You](https://pixabay.com/sound-effects/film-special-effects-suits-you-69233/)  (Used for title screen music)
- [Angel Fly Fishing Reel Slow Pull_2](https://pixabay.com/sound-effects/film-special-effects-angel-fly-fish-reel-slow-pull-2-40949/)
- [Sfx42 - Click (sel)](https://pixabay.com/sound-effects/film-special-effects-sfx42-click-sel-534293/)
- [Retro click](https://pixabay.com/sound-effects/film-special-effects-retro-click-236673/)   
Several other short 8-bit audio clips were also used.  Unfortunately, we have been unable to track down their exact origins.
All of them were royalty free and sourced through Pixabay.   

