/*  Color codes:
    ^0 -> Black
    ^1 -> Red
    ^2 -> Green
    ^3 -> Yellow
    ^4 -> Blue
    ^5 -> Cyan
    ^6 -> Pink
    ^7 -> White
    ^8 -> Default map color
    ^9 -> Grey or default map color
    ^; -> Yale Blue (its like a dark blue)
    ^: -> Light Yellow
    ^F -> Flashing (like the ice color)
    ^B -> Checkboard with random text
*/

#include clientscripts\mp\zombies\_zm_utility;
#include maps\mp\_utility;
#include common_scripts\utility;

//
init()
{
    level thread onPlayerConnect();
}

//
onPlayerConnect()
{
    for(;;)
    {
        level waittill("connected", player);
        player thread onPlayerSpawned();
    }
}

//
onPlayerSpawned()
{
    self endon("disconnect");
    self waittill("spawned_player");

    self thread welcomeMessage();
    self thread graveDigger();
}

// Mensaje al entrar a la partida.
welcomeMessage()
{
    wait 2;
    self iprintln("^2" + self.name + "^7, se cargó " + "^3Gravedigger.");
}

// Core del mod.
graveDigger()
{
    self endon("disconnect");

    while ( !isDefined(self.dig_vars) || !isDefined(self.dig_vars["n_spots_dug"]) )
    {
        wait 1;
    }

    if (self.dig_vars["n_spots_dug"] >= 30) return;

    self digCounter();

    dugGraves = -1;

    for(;;)
    {
        realDugs = self.dig_vars["n_spots_dug"];

        if (dugGraves != realDugs)
        {
            dugGraves = realDugs;

            if (dugGraves >= 30)
            {
                self.digHudValue.color = (0, 1, 0);
                self.digHud setText("Cavaste ^3" + dugGraves + "/30");
                iprintln("^2" + self.name + " ^7consiguió la ^3Pala de Oro.");

                wait 3;

                if (isDefined(self.digHud)) self.digHud destroy();

                break;
            }
            else if ( (dugGraves > 0) && (dugGraves % 5 == 0) )
            {
                iprintln("^2" + self.name + " ^7ha cavado ^3" + dugGraves + " ^7tumbas.");

                self.digHud setText("Cavaste " + dugGraves + "^3/30");

                self.digHud.color = (0, 1, 1);
                self.digHud fadeOverTime(1.0);
                self.digHud.color = (1, 1, 1);
            }
            else
            {
                self.digHud setText("Cavaste " + dugGraves + "^3/30");

                self.digHud.color = (1, 1, 0);
                self.digHud fadeOverTime(0.5);
                self.digHud.color = (1, 1, 1);
            }
        }
        wait 0.1;
    }
}

// HUD
digCounter()
{
    if (isDefined(self.digHud)) self.digHud destroy();

    self.digHud = newClientHudElem(self);
    self.digHud.alignX = "center";
    self.digHud.alignY = "middle";
    self.digHud.horzAlign = "center";
    self.digHud.vertAlign = "center";
    self.digHud.x = 0;
    self.digHud.y = 435;
    self.digHud.fontScale = 1.5;
    self.digHud.color = (1, 1, 1);
    self.digHud.hidewheninmenu = 1;
    self.digHud.hidewhendead = 1;

    self.digHud setText("Cargando...");
}
