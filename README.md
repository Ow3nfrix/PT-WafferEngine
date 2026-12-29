![](/logo.png)
Pizza Tower Engine (GMS2 2026) + FMOD Project

Pizza Tower Engine that fixes most moveset bugs, adds visual tweaks, adds easier setup and more.

The FMOD API is already installed in the repository in case if you were wondering what fmod version does use this.

I started making this engine for practice but i decided to complete it to help other people's fangames, also because i wanted it to have clean code.

This engine is for slightly advanced Gamemaker users in terms of coding stuff, the setups are for average users.

****Any issues, bugs, suggestions or crashes let me know ('Ameliakuromi' on discord) OR at the 'Issues' tab, theres no discord server for this engine, yet?****

Whats different than the base game:
* **Start** and **End** events for states (Example can be found in **playerTemplate**)
* Easier setup for levels, music and achievements (Can be found in **__game_setup**)
* Boss system (hopefully with the same behavior as base PT) that can be easily modified (Example at **par_testboss** and **bossInit** inside **bossUtil**)
* Language system functional by using **csv** files (Reminds you of something?), No language menu yet.

# FMOD SETUP
The project wont let you compile withour Go to the fmod extension, and set "Windows SDK" to the "FMOD Studio API Windows" Folder located instide the repo
![](/fmodguide1.png)
![](/fmodguide2.png)


# CREDITS
Sparklehorsenikki - Collision system

[Lavbubl](https://github.com/lavbubl) - [Complete Cook](https://github.com/lavbubl/CompleteCook) utils (GUI brightener shader)

Cherrylowlz - Playtesting and logo concept, shoutout to her.

Ameliakuromi (Me) - Coding

# License
[MIT](https://choosealicense.com/licenses/mit/)
