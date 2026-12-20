const GeoLayout rainbow_trail_geo[] = {
	GEO_NODE_START(),
	GEO_OPEN_NODE(),
		GEO_NODE_START(),
		GEO_OPEN_NODE(),
			GEO_ASM(0, bhv_particle_rainbow_parse),
			GEO_DISPLAY_LIST(LAYER_OPAQUE, rainbow_trail_rainbow_trail_dl_mesh_layer_1_with_revert),
		GEO_CLOSE_NODE(),
	GEO_CLOSE_NODE(),
	GEO_END(),
};
