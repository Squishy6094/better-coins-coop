const GeoLayout cowboy_hat_geo[] = {
	GEO_NODE_START(),
	GEO_OPEN_NODE(),
		GEO_NODE_START(),
		GEO_OPEN_NODE(),
			GEO_ASM(/*Draw Layer*/ LAYER_OPAQUE + 3, /*Function*/ geo_mario_set_player_colors),
			GEO_DISPLAY_LIST(LAYER_OPAQUE, cowboy_hat_b_dl_mesh_layer_1),
			GEO_ASM(0, geo_cowboy_hat_height),
			GEO_DISPLAY_LIST(LAYER_OPAQUE, cowboy_hat_b_top_skinned_mesh_layer_1),
			GEO_TRANSLATE_NODE_WITH_DL(LAYER_OPAQUE, 0, 37, 0, cowboy_hat_b_top_mesh_layer_1_with_revert),
		GEO_CLOSE_NODE(),
	GEO_CLOSE_NODE(),
	GEO_END(),
};
