Lights1 cowboy_hat_Hat__SHOES__lights = gdSPDefLights1(
	0x35, 0x8, 0x3,
	0x72, 0x1C, 0xE, 0x28, 0x28, 0x28);

Lights1 cowboy_hat_Hat_Dark__SHOES__lights = gdSPDefLights1(
	0x35, 0x8, 0x3,
	0x72, 0x1C, 0xE, 0x28, 0x28, 0x28);

Vtx cowboy_hat_Bottom_mesh_layer_1_vtx_0[19] = {
	{{{-32, 15, -19}, 0, {155, 496}, {0x19, 0x7C, 0xF8, 0xFF}}},
	{{{0, 7, -37}, 0, {-16, 496}, {0x00, 0x7E, 0xF0, 0xFF}}},
	{{{0, 0, -80}, 0, {-16, 496}, {0x00, 0x7E, 0xF0, 0xFF}}},
	{{{32, 15, -19}, 0, {155, 496}, {0xE7, 0x7C, 0xF8, 0xFF}}},
	{{{69, 22, -40}, 0, {155, 496}, {0xE7, 0x7C, 0xF8, 0xFF}}},
	{{{32, 15, 19}, 0, {325, 496}, {0xE7, 0x7C, 0x08, 0xFF}}},
	{{{69, 22, 40}, 0, {325, 496}, {0xE7, 0x7C, 0x08, 0xFF}}},
	{{{0, 7, 37}, 0, {496, 496}, {0x00, 0x7E, 0x10, 0xFF}}},
	{{{0, 0, 80}, 0, {496, 496}, {0x00, 0x7E, 0x10, 0xFF}}},
	{{{-69, 22, 40}, 0, {325, 496}, {0x19, 0x7C, 0x08, 0xFF}}},
	{{{-32, 15, 19}, 0, {325, 496}, {0x19, 0x7C, 0x08, 0xFF}}},
	{{{-69, 22, -40}, 0, {155, 496}, {0x19, 0x7C, 0xF8, 0xFF}}},
	{{{0, 0, -80}, 0, {-16, 496}, {0x00, 0x81, 0x09, 0xFF}}},
	{{{0, 5, 0}, 0, {325, 496}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-69, 22, -40}, 0, {155, 496}, {0xE0, 0x85, 0x04, 0xFF}}},
	{{{69, 22, -40}, 0, {155, 496}, {0x20, 0x85, 0x04, 0xFF}}},
	{{{69, 22, 40}, 0, {325, 496}, {0x20, 0x85, 0xFC, 0xFF}}},
	{{{0, 0, 80}, 0, {496, 496}, {0x00, 0x81, 0xF7, 0xFF}}},
	{{{-69, 22, 40}, 0, {325, 496}, {0xE0, 0x85, 0xFC, 0xFF}}},
};

Gfx cowboy_hat_Bottom_mesh_layer_1_tri_0[] = {
	gsSPVertex(cowboy_hat_Bottom_mesh_layer_1_vtx_0 + 0, 19, 0),
	gsSP2Triangles(0, 1, 2, 0, 3, 2, 1, 0),
	gsSP2Triangles(3, 4, 2, 0, 5, 4, 3, 0),
	gsSP2Triangles(5, 6, 4, 0, 7, 6, 5, 0),
	gsSP2Triangles(7, 8, 6, 0, 7, 9, 8, 0),
	gsSP2Triangles(7, 10, 9, 0, 10, 11, 9, 0),
	gsSP2Triangles(10, 0, 11, 0, 0, 2, 11, 0),
	gsSP2Triangles(12, 13, 14, 0, 12, 15, 13, 0),
	gsSP2Triangles(16, 13, 15, 0, 16, 17, 13, 0),
	gsSP2Triangles(18, 13, 17, 0, 18, 14, 13, 0),
	gsSPEndDisplayList(),
};

Vtx cowboy_hat_Bottom_mesh_layer_1_vtx_1[12] = {
	{{{32, 15, -19}, 0, {155, 496}, {0x6C, 0x00, 0xBC, 0xFF}}},
	{{{0, 7, -37}, 0, {-16, 496}, {0x00, 0x00, 0x81, 0xFF}}},
	{{{0, 22, -37}, 0, {-16, 368}, {0x00, 0x00, 0x81, 0xFF}}},
	{{{-32, 15, -19}, 0, {155, 496}, {0x94, 0x00, 0xBC, 0xFF}}},
	{{{-32, 26, -19}, 0, {155, 368}, {0x92, 0x00, 0xC1, 0xFF}}},
	{{{-32, 15, 19}, 0, {325, 496}, {0x94, 0x00, 0x44, 0xFF}}},
	{{{-32, 26, 19}, 0, {325, 368}, {0x92, 0x00, 0x3F, 0xFF}}},
	{{{0, 7, 37}, 0, {496, 496}, {0x00, 0x00, 0x7F, 0xFF}}},
	{{{0, 22, 37}, 0, {496, 368}, {0x00, 0x00, 0x7F, 0xFF}}},
	{{{32, 26, 19}, 0, {325, 368}, {0x6E, 0x00, 0x3F, 0xFF}}},
	{{{32, 15, 19}, 0, {325, 496}, {0x6C, 0x00, 0x44, 0xFF}}},
	{{{32, 26, -19}, 0, {155, 368}, {0x6E, 0x00, 0xC1, 0xFF}}},
};

Gfx cowboy_hat_Bottom_mesh_layer_1_tri_1[] = {
	gsSPVertex(cowboy_hat_Bottom_mesh_layer_1_vtx_1 + 0, 12, 0),
	gsSP2Triangles(0, 1, 2, 0, 3, 2, 1, 0),
	gsSP2Triangles(3, 4, 2, 0, 5, 4, 3, 0),
	gsSP2Triangles(5, 6, 4, 0, 7, 6, 5, 0),
	gsSP2Triangles(7, 8, 6, 0, 7, 9, 8, 0),
	gsSP2Triangles(7, 10, 9, 0, 10, 11, 9, 0),
	gsSP2Triangles(10, 0, 11, 0, 0, 2, 11, 0),
	gsSPEndDisplayList(),
};

Vtx cowboy_hat_b_top_skinned_mesh_layer_1_vtx_0[6] = {
	{{{-32, 26, -19}, 0, {155, 368}, {0x92, 0x00, 0xC1, 0xFF}}},
	{{{0, 22, -37}, 0, {-16, 368}, {0x00, 0x00, 0x81, 0xFF}}},
	{{{32, 26, -19}, 0, {155, 368}, {0x6E, 0x00, 0xC1, 0xFF}}},
	{{{0, 22, 37}, 0, {496, 368}, {0x00, 0x00, 0x7F, 0xFF}}},
	{{{-32, 26, 19}, 0, {325, 368}, {0x92, 0x00, 0x3F, 0xFF}}},
	{{{32, 26, 19}, 0, {325, 368}, {0x6E, 0x00, 0x3F, 0xFF}}},
};

Gfx cowboy_hat_b_top_skinned_mesh_layer_1_tri_0[] = {
	gsSPVertex(cowboy_hat_b_top_skinned_mesh_layer_1_vtx_0 + 0, 6, 0),
	gsSPEndDisplayList(),
};

Vtx cowboy_hat_b_top_mesh_layer_1_vtx_0[6] = {
	{{{0, 0, -37}, 0, {-16, 240}, {0x00, 0x10, 0x82, 0xFF}}},
	{{{-32, 0, -19}, 0, {155, 240}, {0x92, 0x17, 0xC4, 0xFF}}},
	{{{-32, 0, 19}, 0, {325, 240}, {0x92, 0x17, 0x3C, 0xFF}}},
	{{{0, 0, 37}, 0, {496, 240}, {0x00, 0x10, 0x7E, 0xFF}}},
	{{{32, 0, 19}, 0, {325, 240}, {0x6E, 0x17, 0x3C, 0xFF}}},
	{{{32, 0, -19}, 0, {155, 240}, {0x6E, 0x17, 0xC4, 0xFF}}},
};

Gfx cowboy_hat_b_top_mesh_layer_1_tri_0[] = {
	gsSPVertex(cowboy_hat_b_top_mesh_layer_1_vtx_0 + 0, 6, 6),
	gsSP2Triangles(0, 6, 1, 0, 0, 7, 6, 0),
	gsSP2Triangles(4, 7, 0, 0, 4, 8, 7, 0),
	gsSP2Triangles(3, 8, 4, 0, 3, 9, 8, 0),
	gsSP2Triangles(3, 10, 9, 0, 3, 5, 10, 0),
	gsSP2Triangles(5, 11, 10, 0, 5, 2, 11, 0),
	gsSP2Triangles(2, 6, 11, 0, 2, 1, 6, 0),
	gsSPEndDisplayList(),
};

Vtx cowboy_hat_b_top_mesh_layer_1_vtx_1[12] = {
	{{{-32, 0, -19}, 0, {155, 240}, {0x92, 0x17, 0xC4, 0xFF}}},
	{{{0, 12, -34}, 0, {-16, -16}, {0x00, 0x48, 0x98, 0xFF}}},
	{{{0, 0, -37}, 0, {-16, 240}, {0x00, 0x10, 0x82, 0xFF}}},
	{{{-20, 27, -19}, 0, {155, -16}, {0xDE, 0x70, 0xCF, 0xFF}}},
	{{{-32, 0, 19}, 0, {325, 240}, {0x92, 0x17, 0x3C, 0xFF}}},
	{{{-20, 27, 19}, 0, {325, -16}, {0xDE, 0x70, 0x31, 0xFF}}},
	{{{0, 0, 37}, 0, {496, 240}, {0x00, 0x10, 0x7E, 0xFF}}},
	{{{0, 12, 34}, 0, {496, -16}, {0x00, 0x48, 0x68, 0xFF}}},
	{{{20, 27, 19}, 0, {325, -16}, {0x22, 0x70, 0x31, 0xFF}}},
	{{{32, 0, 19}, 0, {325, 240}, {0x6E, 0x17, 0x3C, 0xFF}}},
	{{{20, 27, -19}, 0, {155, -16}, {0x22, 0x70, 0xCF, 0xFF}}},
	{{{32, 0, -19}, 0, {155, 240}, {0x6E, 0x17, 0xC4, 0xFF}}},
};

Gfx cowboy_hat_b_top_mesh_layer_1_tri_1[] = {
	gsSPVertex(cowboy_hat_b_top_mesh_layer_1_vtx_1 + 0, 12, 0),
	gsSP2Triangles(0, 1, 2, 0, 0, 3, 1, 0),
	gsSP2Triangles(4, 3, 0, 0, 4, 5, 3, 0),
	gsSP2Triangles(6, 5, 4, 0, 6, 7, 5, 0),
	gsSP2Triangles(6, 8, 7, 0, 6, 9, 8, 0),
	gsSP2Triangles(9, 10, 8, 0, 9, 11, 10, 0),
	gsSP2Triangles(11, 1, 10, 0, 11, 2, 1, 0),
	gsSP2Triangles(8, 10, 1, 0, 8, 1, 7, 0),
	gsSP2Triangles(5, 7, 1, 0, 5, 1, 3, 0),
	gsSPEndDisplayList(),
};


Gfx mat_cowboy_hat_Hat__SHOES_[] = {
	gsSPCopyLightsPlayerPart(SHOES),
	gsDPPipeSync(),
	gsDPSetCombineLERP(0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT, 0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT),
	gsDPSetAlphaDither(G_AD_NOISE),
	gsSPTexture(65535, 65535, 0, 0, 1),
	gsSPEndDisplayList(),
};

Gfx mat_revert_cowboy_hat_Hat__SHOES_[] = {
	gsDPPipeSync(),
	gsDPSetAlphaDither(G_AD_DISABLE),
	gsSPEndDisplayList(),
};

Gfx mat_cowboy_hat_Hat_Dark__SHOES_[] = {
	gsSPCopyLightsPlayerPart(SHOES),
	gsDPPipeSync(),
	gsDPSetCombineLERP(PRIMITIVE, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT, PRIMITIVE, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT),
	gsDPSetAlphaDither(G_AD_NOISE),
	gsSPTexture(65535, 65535, 0, 0, 1),
	gsDPSetPrimColor(0, 0, 137, 137, 137, 255),
	gsSPEndDisplayList(),
};

Gfx mat_revert_cowboy_hat_Hat_Dark__SHOES_[] = {
	gsDPPipeSync(),
	gsDPSetAlphaDither(G_AD_DISABLE),
	gsSPEndDisplayList(),
};

Gfx cowboy_hat_Bottom_mesh_layer_1[] = {
	gsSPDisplayList(mat_cowboy_hat_Hat__SHOES_),
	gsSPDisplayList(cowboy_hat_Bottom_mesh_layer_1_tri_0),
	gsSPDisplayList(mat_revert_cowboy_hat_Hat__SHOES_),
	gsSPDisplayList(mat_cowboy_hat_Hat_Dark__SHOES_),
	gsSPDisplayList(cowboy_hat_Bottom_mesh_layer_1_tri_1),
	gsSPDisplayList(mat_revert_cowboy_hat_Hat_Dark__SHOES_),
	gsSPEndDisplayList(),
};

Gfx cowboy_hat_b_top_skinned_mesh_layer_1[] = {
	gsSPDisplayList(mat_cowboy_hat_Hat__SHOES_),
	gsSPDisplayList(cowboy_hat_b_top_skinned_mesh_layer_1_tri_0),
	gsSPDisplayList(mat_revert_cowboy_hat_Hat__SHOES_),
	gsSPEndDisplayList(),
};

Gfx cowboy_hat_b_top_mesh_layer_1_with_revert[] = {
	gsSPDisplayList(mat_cowboy_hat_Hat__SHOES_),
	gsSPDisplayList(cowboy_hat_b_top_mesh_layer_1_tri_0),
	gsSPDisplayList(cowboy_hat_b_top_mesh_layer_1_tri_1),
	gsSPDisplayList(mat_revert_cowboy_hat_Hat__SHOES_),
	gsDPPipeSync(),
	gsSPSetGeometryMode(G_LIGHTING),
	gsSPClearGeometryMode(G_TEXTURE_GEN),
	gsDPSetCombineLERP(0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT, 0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT),
	gsSPTexture(65535, 65535, 0, 0, 0),
	gsDPSetEnvColor(255, 255, 255, 255),
	gsDPSetAlphaCompare(G_AC_NONE),
	gsSPEndDisplayList(),
};

