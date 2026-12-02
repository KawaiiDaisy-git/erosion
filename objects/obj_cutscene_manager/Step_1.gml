if(cutscene_active){
	var checking_orders = true;
	while(checking_orders){
		if(array_length(cutscene.order_list) > orders_array_index){
			if(cutscene.order_list[orders_array_index][0] <= current_step){
				switch cutscene.order_list[orders_array_index][1]{
					case "move":
						var tempOrder = instance_create_layer(100,100,"cutscene",obj_move_order);
						tempOrder.define_move_order(cutscene.order_list[orders_array_index][3],cutscene.order_list[orders_array_index][4],cutscene.order_list[orders_array_index][5])
						var tempAccessor = cutscene.order_list[orders_array_index][2]
						actor_array[tempAccessor].recieve_move_order(tempOrder)
						instance_destroy(tempOrder);
						break;
					case "animation":
						var tempOrder = instance_create_layer(100,100,"cutscene",obj_animation_order);
						tempOrder.define_animation_order(cutscene.order_list[orders_array_index][3],cutscene.order_list[orders_array_index][4],cutscene.order_list[orders_array_index][5],cutscene.order_list[orders_array_index][6])
						var tempAccessor = cutscene.order_list[orders_array_index][2]
						actor_array[tempAccessor].recieve_animation_order(tempOrder)
						break;
					case "no dialogue pause":
						step_during_dialogue = true;
						break;
					case "yes dialogue pause":
						step_during_dialogue = false;
						break;
					case "set music":
						set_song_ingame(cutscene.order_list[orders_array_index][2]);
						break;
					case "dialogue":
						var tempDialogue = cutscene.order_list[orders_array_index][2];
						with (instance_create_depth(0,0,-9999,obj_textbox))
									{
										position = 0; //is the textbox up or down? 0 = down and 1 = up
								//text
										scr_game_text(tempDialogue);
								}
						break;
					case "end cutscene":
						for(i=0;i<array_length(actor_array);i++){
							instance_destroy(actor_array[i]);
					}
						instance_destroy()
						break;
				}
				orders_array_index += 1;
			}
			else{
				//current_step += 1;
				checking_orders = false;
				}
			
		
	}
	}
	
	if(instance_exists(obj_textbox)){
		show_debug_message(current_step);
		if(step_during_dialogue){
			current_step += 1;
			show_debug_message(current_step);
		}
	}
	else{
		current_step += 1;
		show_debug_message(current_step);
	}
}