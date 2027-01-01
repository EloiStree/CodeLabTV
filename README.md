# Code Lab TV

**When will this game be available in the store?**   
"Now and never."   

I am not planning to set a release date.     
The project will continue as long as I am able to work on it.   

**GitHub Releases** always contains the latest "kinda stable demo" version:   
https://github.com/EloiStree/CodeLabTV/releases 

If you want my "yesterday at 2 a.m." version:   
```
git clone --recursive https://github.com/EloiStree/CodeLabTV.git
cd CodeLabTV
git submodule foreach 'git switch main'
```

----------

**Project in one line:**   
> Practice your favourite programming language while learning robotics.    

**Second concept of the project:**  
> Learn video game industry concepts by exploring the open-source exercise code in Godot.   

--------

<img width="927" height="787" alt="image" src="https://github.com/user-attachments/assets/e40fd818-58ce-44d0-91a6-aa170e37b6f2" />

**Exercise and level explanations:**   
https://github.com/EloiStree/WikiCodeLabTV/releases   

**Solution:**
- Python: https://github.com/EloiStree/SolutionCodeLabTV/tree/python
- Godot: https://github.com/EloiStree/SolutionCodeLabTV/tree/godot
- Rust: https://github.com/EloiStree/SolutionCodeLabTV/tree/rust
- C#: https://github.com/EloiStree/SolutionCodeLabTV/tree/csharp
- Unity: https://github.com/EloiStree/SolutionCodeLabTV/tree/unity

------------------

**Ideal Workflow:** [Create for TV](https://github.com/EloiStree/CodeLabTV) > [Test on XR](https://github.com/EloiStree/CodeLabXR)  > [Tournament in Cinema](https://github.com/EloiStree/CodeLabCinema)

**Coded:** On Steam Machine 📦   
**Tested:** On Pi 5🍇 and Android TV 📺   

See [GOMI](https://github.com/EloiStree/GOMI) if you want to play to CodeLabTV without learning to code.

----------

**Note for myself (developer):**   
- Rule 1: Only UDP/Websocket (not input)   
- Rule 2: Only hint and title text.   
- Rule 3: Level is linear and stable like "[Ouverture Facile](https://ouverture-pas-facile.fr/)"   
- Rule 4: Every level has a Wiki page to document it.   

The aim of this game is to learn code.   
The Code Lab TV is an introduction to the Code Lab XR.   
The code Lab XR is an introduction to tournament in cinema.   

----------

# The Idea

Designed for Android TV, this application lets you learn coding by playing a collection of small games directly on your TV.  

It is completely free, and part of the Code Lab ecosystem, a non-profit personnal initiative dedicated to organizing coding tournaments for developers.     

Because Android TV devices typically have limited CPU power and no dedicated graphics card, the games are designed to run on modest hardware such as Raspberry Pi boards and Android TV sticks. So don't expect cutting-edge graphics—gameplay and learning come first. 😉

The game supports UDP and WebSocket as its input methods. It is not designed to support keyboard, gamepad, or mouse input. 😉      

The goal is to learn programming from the very beginning.       
The first challenge starts in the main menu, where you must send a "Hello, World!" message via UDP or WebSocket to begin.       

> I'm Eloi Stree, a game development teacher inspired by OGame , Twitch Play and CodinGame multiplayer. I am creating a lightweight app to practice coding on your TV and potato laptop. Train here with free mini-games, then join us on sponsor-supported tournaments when you're ready to compete on Code Lab Cinema.   

**To be fully transparent with the community:**
My business model combines teaching across Belgium using free, open-source apps to keep the project alive, selling an XR robotics game on Steam to fund maintenance and buy hardware, and securing sponsors for coding tournaments to organize more events in the future.   

All my work is open source under the 🍕🍺 [Pizza License](https://github.com/EloiStree/license), so feel free to send me some food if I've been helpful in your learning journey: [Pizza License](https://github.com/EloiStree/license)   
   
_You need to play [CodeLabTV](https://github.com/EloiStree/CodeLabTV) before [CodeLabXR](https://github.com/EloiStree/CodeLabXR) and [CodeLabCinema](https://github.com/EloiStree/CodeLabCinema) because you need to learn how to send and received bytes to the games through WiFi_

--------

# Publishing Hell

I want to try publishing CodeLabTV on as many app stores as possible, partly to learn how the publishing process works.   
  
To do that, I want to keep the app simple, straightforward, ad-free and sponsor-free. My goal is to publish it on platforms like Flathub, F-Droid and Pi-Apps.   

The general principles of these stores align with what I want for the project:   
- Keep it simple. 
- Avoid unnecessary complexity.
- No ads.
- Open source.
- Follow a white-hat philosophy.
- Respect the community and its values.
- Fully own the asset in the game.

Basically, getting an app published on these stores is quite a challenge. 👌 But I'll give it a try!    

Feel free to ping me if you'd like to learn how to publish apps on these platforms by joining me on this slightly ridiculous adventure!    

Challenge list:
- [ ] **Discord:** https://eloistree.github.io/r/discord   
- [ ] **GitHub Rlease:** ~https://github.com/EloiStree/CodeLabTV/releases~   
- [ ] **Itch.io:** https://eloistree.itch.io/codelabtv   
- [ ] **Steam:** -   
- [ ] **Android TV:** ~https://play.google.com/store/apps/details?id=be.elab.codelabtv~        
- [ ] **Pi-Apps [?](https://pi-apps.io/wiki/development/Creating-an-app/):** -         
- [ ] **F-Droid [?](https://f-droid.org/fr/docs/Submitting_to_F-Droid_Quick_Start_Guide/):** 
- [ ] **Steam Deck:** -      
- [ ] **Ubuntu:** -   
- [ ] **Flatpark:** [?](https://docs.flatpak.org/en/latest/repositories.html)
- [ ] **Old PC:**   
- [ ] **GOG** [?](https://www.gog.com/en/):
- [ ] Window x86: -   
- [ ] Android x86: -

--------

# AI Policy

I am a developer in 2027...   
Of course I am using AI to help me code.   

I supervise my AI to code stuff that would otherwise take me three weeks to develop.   
I know I would be able to code what I code because I did it in my 12 years experimenting around.   
But AI does it in one day when I help it.    

I won't include any content in this game that has been vibe-coded without proper supervision.   
*(My rule: I must understand and be able to reproduce the generated code myself.)*   

I would love to use STL files from the web or Meshy.ai graybox models in my game, but I will restrain myself. Cubes and quads with textures are enough.

So yes, I am using AI in this project, but not enough for me to call it an AI project.
At least, that's my point of view.


**Software used in this project:**

- Godot
- Krita
- Blender
- InkScape
- FreeCad
- FontForge
- Visual Studio Code
  - Copilote 

-----------

# Credits / Thanks

- My parents, who are the main investors in my life projects by giving me time to work on my projects and a room since years.
- [Maracas](https://maracas-studio.com/), for hiring me to teach video game development across Belgium.
- [SMartBE](https://wikimapia.org/15178874/SMartBe), for allowing me to work as a freelancer in Belgium.
- Reddit, Stack overfall  and GitHub, for making the construction of Copilot AI possible with Microsoft robbing and rapping us all (True story).
- YouTube channels, for teaching me since 2008 how to become who I am today.
- Godot, for allowing me to create a game that is moddable and 100% open-source.
- ChatGPT, for correcting my awful spelling.

