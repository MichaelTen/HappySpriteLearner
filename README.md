# HappySpriteLearner
GD Script for learning about sprite animations! 

# HappySpriteLearner

HappySpriteLearner is a small Godot-based tool for exploring and understanding large character sprite sheets.

It was created while studying complex animation sheets containing hundreds of frames, multiple directions, and mixed animation structures. Many real-world sprite sheets are not uniform. They may change animation frame counts partway through the sheet, contain different movement styles, or organize frames in ways that are not immediately obvious.

HappySpriteLearner provides a simple interactive way to step through these sheets and observe how the animations are structured.

The goal of the project is educational: to make learning how sprite sheets work more visual, interactive, and approachable.

## Features

• Step through animation groups using arrow keys  
• Automatically play animations  
• Supports multiple sprite sheets at the same time  
• Handles sheets with mixed animation sizes (for example 8-frame animations followed by 3-frame animations)  
• Designed for very large sprite sheets (200–600+ frames)  
• Allows notes to be saved per animation group  

This makes it easier to discover how frames are grouped into movement animations and directional sets.

## Example Sprite Sheets

The repository includes example sprite sheets used for exploration:

Sprite_1.png  
Sprite_2.png  
Sprite_3.png  
Sprite_4.png  

These demonstrate several common real-world sprite layout patterns.

### Mixed Animation Sizes

Some sprite sheets change their animation structure partway through the sheet.

Example:

Sprite Sheet 1  
Frames 0–127 → 8 frames per animation  
Frames 128–583 → 3 frames per animation  

Sprite Sheet 4  
Frames 0–63 → 8 frames per animation  
Frames 64–279 → 3 frames per animation  

### Uniform Animation Sheets

Other sheets use a consistent animation structure.

Sprite Sheet 2 and Sprite Sheet 3  
600 total frames  
3 frames per animation  
8 directional variations  

These represent a more traditional sprite animation layout.

## Controls

Arrow Right  
Advance to the next animation group

Arrow Left  
Move to the previous animation group

Space  
Toggle animation playback

Enter  
Save a note for the current animation group

## Why This Project Exists

When working with large sprite sheets, it can be difficult to determine:

• where animations begin and end  
• how directional frames are grouped  
• whether frame counts change within the sheet  
• how many frames belong to each animation  

HappySpriteLearner acts as a visual exploration tool to help answer those questions.

It can be especially useful when studying complex character animation packs or reverse-engineering animation layouts.

## Asset Source and Copyright Notice

The example sprite sheets used in this repository originate from the following asset pack:

https://pvgames.itch.io/25d-character-pieces

These assets are not owned by this repository and remain the property of their original creator.

If you wish to use these assets in your own project, you must purchase the asset pack directly from the creator and follow the license terms provided by them.

Please respect the creator's work and support the original asset pack if you intend to use these assets.

This repository is intended for educational and exploratory purposes.

## Built With

Godot Engine 4.6.1

## Git Repository License

MIT License
