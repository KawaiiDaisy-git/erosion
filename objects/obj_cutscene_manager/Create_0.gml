//Object Made by Distorted Angela.
//Variable Explanation: current_step = a timer thing. Every order in a cutscene is set to happen at a particular
// step. Each "frame" thing, the variable has one added to it unless a dialogue box is present.

// orders_array_index = the orders in a cutscene are stored in a big array. This variable determines which
// order will be checked. Each order has a set step variable, and the cutscene manager will execute the order
// if the current_step variable is equal to or greater than this variable.
current_step = 0;
orders_array_index = 0;
var cutscene;
cutscene_active = false;
actor_array = []
step_during_dialogue = false; 
function initialize_cutscene(cutscene_data){
	cutscene = cutscene_data;
	//actor_array = cutscene.actor_list;
	for(i=0;i<array_length(cutscene.actor_list);i++){
		//var tempValue = create_actor(cutscene.actor_list[i][0],cutscene.actor_list[i][1],cutscene.actor_list[i][2]);
		array_push(actor_array, create_actor(cutscene.actor_list[i][0],cutscene.actor_list[i][1],cutscene.actor_list[i][2]));
	}
	cutscene_active = true;
	
	
}

