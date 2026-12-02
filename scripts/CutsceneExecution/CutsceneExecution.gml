function start_cutscene(){


}


function create_actor(actor_id,actorX,actorY){
	switch actor_id{
		case "player":
			return instance_create_layer(actorX,actorY,"cutscene",obj_actor_player);
			break;
		case "webra":
			return instance_create_layer(actorX,actorY,"cutscene",obj_actor_webra);
			break;
		
	 
	}


}