Lights1 rainbow_trail_Rainbow_lights = gdSPDefLights1(
	0xFF, 0xFF, 0xFF,
	0xFF, 0xFF, 0xFF, 0x28, 0x28, 0x28);

Texture rainbow_trail_rr_rainbow_ci8[] = {
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 
	0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 
	0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10, 0x11, 0x12, 
	0x13, 0x14, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 
	0x03, 0x15, 0x05, 0x16, 0x07, 0x08, 0x09, 0x0a, 
	0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10, 0x11, 0x12, 
	0x13, 0x14, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 
	0x03, 0x15, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 
	0x0b, 0x0c, 0x0d, 0x0e, 0x17, 0x10, 0x11, 0x12, 
	0x13, 0x14, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 
	0x03, 0x15, 0x18, 0x16, 0x07, 0x08, 0x09, 0x0a, 
	0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10, 0x11, 0x12, 
	0x13, 0x14, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 
	0x03, 0x15, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 
	0x0b, 0x0c, 0x0d, 0x0e, 0x17, 0x10, 0x11, 0x12, 
	0x13, 0x14, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 
	0x03, 0x15, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 
	0x0b, 0x0c, 0x0d, 0x0e, 0x17, 0x10, 0x11, 0x12, 
	0x13, 0x14, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 
	0x03, 0x15, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 
	0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10, 0x11, 0x12, 
	0x13, 0x14, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 
	0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0a, 
	0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10, 0x11, 0x12, 
	0x13, 0x14, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 
	
};

Texture rainbow_trail_rr_rainbow_pal_rgba16[] = {
	0x00, 0x00, 0xf8, 0x01, 0xf9, 0x41, 0xfa, 0xc1, 
	0xfc, 0x81, 0xfe, 0x01, 0xff, 0x41, 0xd7, 0xc1, 
	0x97, 0x81, 0x5f, 0x81, 0x27, 0x41, 0x06, 0xc5, 
	0x0d, 0x93, 0x1c, 0x61, 0x23, 0x2f, 0x31, 0xfb, 
	0x51, 0xbf, 0x79, 0xbf, 0xa1, 0xbf, 0xc9, 0xbf, 
	0xf1, 0xbf, 0xfc, 0x41, 0xff, 0x81, 0x31, 0xfd, 
	0xfd, 0xc1, 
};

Vtx rainbow_trail_transrot_002_skinned_mesh_layer_5_vtx_0[1] = {
	{{{0, 0, 0}, 0, {495, -80}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_002_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_002_skinned_mesh_layer_5_vtx_0 + 0, 1, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_002_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -269}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -269}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_002_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_002_mesh_layer_5_vtx_0 + 0, 2, 1),
	gsSP1Triangle(1, 2, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_003_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -269}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -269}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_003_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_003_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_003_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -459}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -459}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_003_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_003_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(0, 1, 2, 0, 0, 2, 3, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_004_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -459}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -459}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_004_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_004_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_004_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -649}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -649}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_004_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_004_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_005_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -649}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -649}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_005_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_005_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_005_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -839}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -839}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_005_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_005_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_006_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -839}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -839}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_006_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_006_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_006_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, -1}, 0, {145, -1029}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, -1}, 0, {845, -1029}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_006_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_006_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_007_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, -1}, 0, {845, -1029}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, -1}, 0, {145, -1029}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_007_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_007_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_007_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -1219}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -1219}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_007_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_007_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_008_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -1219}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -1219}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_008_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_008_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_008_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -1409}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -1409}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_008_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_008_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_009_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -1409}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -1409}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_009_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_009_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_009_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -1599}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -1599}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_009_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_009_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_010_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -1599}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -1599}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_010_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_010_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_010_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -1789}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -1789}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_010_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_010_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_011_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -1789}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -1789}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_011_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_011_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_011_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 1}, 0, {145, -1979}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 1}, 0, {845, -1979}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_011_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_011_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_012_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 1}, 0, {845, -1979}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 1}, 0, {145, -1979}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_012_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_012_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_012_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -2169}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -2169}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_012_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_012_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_013_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -2169}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -2169}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_013_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_013_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_013_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -2359}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -2359}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_013_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_013_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_014_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -2359}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -2359}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_014_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_014_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_014_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -2549}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -2549}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_014_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_014_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 0, 1, 0, 2, 3, 0, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_015_skinned_mesh_layer_5_vtx_0[2] = {
	{{{-3, -100, 0}, 0, {845, -2549}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{3, 100, 0}, 0, {145, -2549}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_015_skinned_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_015_skinned_mesh_layer_5_vtx_0 + 0, 2, 0),
	gsSPEndDisplayList(),
};

Vtx rainbow_trail_transrot_015_mesh_layer_5_vtx_0[2] = {
	{{{3, 100, 0}, 0, {145, -2739}, {0x7F, 0xFC, 0x00, 0xFF}}},
	{{{-3, -100, 0}, 0, {845, -2739}, {0x7F, 0xFC, 0x00, 0xFF}}},
};

Gfx rainbow_trail_transrot_015_mesh_layer_5_tri_0[] = {
	gsSPVertex(rainbow_trail_transrot_015_mesh_layer_5_vtx_0 + 0, 2, 2),
	gsSP2Triangles(2, 3, 0, 0, 2, 0, 1, 0),
	gsSPEndDisplayList(),
};


Gfx mat_rainbow_trail_Rainbow[] = {
	gsSPClearGeometryMode(G_CULL_BACK),
	gsSPSetLights1(rainbow_trail_Rainbow_lights),
	gsDPPipeSync(),
	gsDPSetCombineLERP(TEXEL0, 0, SHADE, 0, TEXEL0, 0, PRIMITIVE, 0, TEXEL0, 0, SHADE, 0, TEXEL0, 0, PRIMITIVE, 0),
	gsDPSetAlphaDither(G_AD_NOISE),
	gsDPSetTextureLUT(G_TT_RGBA16),
	gsSPTexture(65535, 65535, 0, 0, 1),
	gsDPSetPrimColor(0, 0, 255, 255, 255, 191),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b, 1, rainbow_trail_rr_rainbow_pal_rgba16),
	gsDPSetTile(0, 0, 0, 256, 5, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadTLUTCmd(5, 24),
	gsDPSetTextureImage(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 1, rainbow_trail_rr_rainbow_ci8),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 0, 0, 7, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(7, 0, 0, 127, 512),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b, 4, 0, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 3, 0, G_TX_WRAP | G_TX_NOMIRROR, 5, 0),
	gsDPSetTileSize(0, 0, 0, 124, 28),
	gsSPEndDisplayList(),
};

Gfx mat_revert_rainbow_trail_Rainbow[] = {
	gsSPSetGeometryMode(G_CULL_BACK),
	gsDPPipeSync(),
	gsDPSetAlphaDither(G_AD_DISABLE),
	gsDPSetTextureLUT(G_TT_NONE),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_002_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_002_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_002_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_002_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_003_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_003_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_003_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_003_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_004_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_004_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_004_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_004_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_005_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_005_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_005_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_005_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_006_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_006_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_006_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_006_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_007_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_007_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_007_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_007_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_008_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_008_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_008_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_008_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_009_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_009_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_009_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_009_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_010_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_010_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_010_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_010_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_011_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_011_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_011_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_011_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_012_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_012_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_012_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_012_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_013_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_013_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_013_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_013_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_014_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_014_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_014_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_014_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_015_skinned_mesh_layer_5[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_015_skinned_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsSPEndDisplayList(),
};

Gfx rainbow_trail_transrot_015_mesh_layer_5_with_revert[] = {
	gsSPDisplayList(mat_rainbow_trail_Rainbow),
	gsSPDisplayList(rainbow_trail_transrot_015_mesh_layer_5_tri_0),
	gsSPDisplayList(mat_revert_rainbow_trail_Rainbow),
	gsDPPipeSync(),
	gsSPSetGeometryMode(G_LIGHTING),
	gsSPClearGeometryMode(G_TEXTURE_GEN),
	gsDPSetCombineLERP(0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT, 0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT),
	gsSPTexture(65535, 65535, 0, 0, 0),
	gsDPSetEnvColor(255, 255, 255, 255),
	gsDPSetAlphaCompare(G_AC_NONE),
	gsSPEndDisplayList(),
};

