//This script was made by DistortedAngela

//order array explanation 
//Move orders:[order step, order type, order target, xVelocity,yVelocity,Time,null,null]
//Animation orders:[order step, order type, order target, order time before, order time to last,order sprite, order image speed
//Dialogue orders:[order step,
//order target is the index of the actor_list array. IE in test cutscene, targeting the player would use a 
//target of 0, while targeting Jessie is a target of 1.
global.test_cutscene_1 = {
actor_list:[
["player",960,512],
["webra",800,410]
],
order_list:[
[0,"move", 0, 0, 2, 20,"null","null",],
[21,"dialogue","test webra A"],
[22,"set music", mus_spider],
[22,"move", 1, 2, 0, 10,"null","null",],
[32,"move", 1, 3, 0, 40,"null","null",],
[51,"no dialogue pause"],
[52,"dialogue", "test webra B"],
[72,"move", 1, 2, 0, 10,"null","null",],
[82, "yes dialogue pause"],
[83, "dialogue", "test webra C"],
[84, "animation", 1, 0, -1,spr_webra_blush, 0],
[104, "animation", 1, 0, 1,spr_webra,0],
[104, "dialogue", "test webra D"],
[105,"move", 0, 0, -4, 20,"null","null",],
[145,"end cutscene"],
[155,"dummy order"],

]
}





