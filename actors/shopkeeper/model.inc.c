Lights1 shopkeeper_sack_seam_lights = gdSPDefLights1(
	0x72, 0x77, 0x7F,
	0xFF, 0xFF, 0xFF, 0x28, 0x28, 0x28);

Lights1 shopkeeper_gameboy_lights = gdSPDefLights1(
	0x81, 0x7E, 0x6B,
	0xFF, 0xFF, 0xFF, 0x28, 0x28, 0x28);

Lights1 shopkeeper_shoe_lights = gdSPDefLights1(
	0x22, 0x2B, 0x5E,
	0x4E, 0x5E, 0xC0, 0x28, 0x28, 0x28);

Lights1 shopkeeper_bag_lights = gdSPDefLights1(
	0x8B, 0x7A, 0x69,
	0xFF, 0xFF, 0xFF, 0x28, 0x28, 0x28);

Lights1 shopkeeper_face_open_lights = gdSPDefLights1(
	0x72, 0x77, 0x7F,
	0xFF, 0xFF, 0xFF, 0x28, 0x28, 0x28);

Lights1 shopkeeper_shoe_phong_lights = gdSPDefLights1(
	0x7F, 0x7F, 0x7F,
	0xFF, 0xFF, 0xFF, 0x28, 0x28, 0x28);

Lights1 shopkeeper_face_closed_lights = gdSPDefLights1(
	0x72, 0x77, 0x7F,
	0xFF, 0xFF, 0xFF, 0x28, 0x28, 0x28);

Lights1 shopkeeper_face_lift_lights = gdSPDefLights1(
	0x72, 0x77, 0x7F,
	0xFF, 0xFF, 0xFF, 0x28, 0x28, 0x28);

Texture shopkeeper_sack_seam_ci4[] = {
	#include "actors/shopkeeper/sack_seam.ci4.inc.c"
};

Texture shopkeeper_sack_seam_pal_rgba16[] = {
	#include "actors/shopkeeper/sack_seam.rgba16.pal"
};

Texture shopkeeper_gameboy_ci8[] = {
	#include "actors/shopkeeper/gameboy.ci8.inc.c"
};

Texture shopkeeper_gameboy_pal_rgba16[] = {
	#include "actors/shopkeeper/gameboy.rgba16.pal"
};

Texture shopkeeper_bag_ci8[] = {
	#include "actors/shopkeeper/bag.ci8.inc.c"
};

Texture shopkeeper_bag_pal_rgba16[] = {
	#include "actors/shopkeeper/bag.rgba16.pal"
};

Texture shopkeeper_face_open_ci8[] = {
	#include "actors/shopkeeper/face_open.ci8.inc.c"
};

Texture shopkeeper_face_open_pal_rgba16[] = {
	#include "actors/shopkeeper/face_open.rgba16.pal"
};

Texture shopkeeper_tst__ci4[] = {
	#include "actors/shopkeeper/tst_.ci4.inc.c"
};

Texture shopkeeper_tst__pal_rgba16[] = {
	#include "actors/shopkeeper/tst_.rgba16.pal"
};

Texture shopkeeper_face_closed_ci8[] = {
	#include "actors/shopkeeper/face_closed.ci8.inc.c"
};

Texture shopkeeper_face_closed_pal_rgba16[] = {
	#include "actors/shopkeeper/face_closed.rgba16.pal"
};

Texture shopkeeper_face_lift_ci8[] = {
	#include "actors/shopkeeper/face_lift.ci8.inc.c"
};

Texture shopkeeper_face_lift_pal_rgba16[] = {
	#include "actors/shopkeeper/face_lift.rgba16.pal"
};

Vtx shopkeeper_arm_l_mesh_layer_1_vtx_0[10] = {
	{{{85, -51, -7}, 0, {-68, 442}, {0x75, 0xFB, 0xD0, 0xFF}}},
	{{{23, -13, -44}, 0, {-228, 118}, {0x0C, 0x2F, 0x8B, 0xFF}}},
	{{{28, 8, 0}, 0, {239, 133}, {0x25, 0x79, 0x01, 0xFF}}},
	{{{-2, -57, -31}, 0, {-39, 155}, {0xC0, 0xB7, 0xAE, 0xFF}}},
	{{{66, -76, 0}, 0, {55, 442}, {0x32, 0x90, 0xDE, 0xFF}}},
	{{{70, -47, 44}, 0, {539, 442}, {0x4C, 0x07, 0x65, 0xFF}}},
	{{{6, -7, 39}, 0, {706, 146}, {0xD6, 0x40, 0x66, 0xFF}}},
	{{{-12, 0, -11}, 0, {235, 20}, {0xA0, 0x4E, 0xE4, 0xFF}}},
	{{{-13, -53, 20}, 0, {486, 171}, {0x9F, 0xC1, 0x34, 0xFF}}},
	{{{57, -73, 32}, 0, {407, 442}, {0x14, 0x99, 0x48, 0xFF}}},
};

Gfx shopkeeper_arm_l_mesh_layer_1_tri_0[] = {
	gsSPVertex(shopkeeper_arm_l_mesh_layer_1_vtx_0 + 0, 10, 0),
	gsSP2Triangles(0, 1, 2, 0, 0, 3, 1, 0),
	gsSP2Triangles(0, 4, 3, 0, 0, 5, 4, 0),
	gsSP2Triangles(0, 2, 5, 0, 5, 2, 6, 0),
	gsSP2Triangles(2, 7, 6, 0, 1, 7, 2, 0),
	gsSP2Triangles(3, 7, 1, 0, 8, 7, 3, 0),
	gsSP2Triangles(4, 8, 3, 0, 4, 9, 8, 0),
	gsSP2Triangles(4, 5, 9, 0, 9, 5, 6, 0),
	gsSP2Triangles(9, 6, 8, 0, 6, 7, 8, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_gameboy_dl_mesh_layer_1_vtx_0[28] = {
	{{{-25, -9, 10}, 0, {2028, 2031}, {0xB7, 0xB7, 0x49, 0xFF}}},
	{{{-25, 65, 10}, 0, {2028, 883}, {0xB7, 0x49, 0x49, 0xFF}}},
	{{{-25, 65, -10}, 0, {1694, 883}, {0xB7, 0x49, 0xB7, 0xFF}}},
	{{{-25, -9, -10}, 0, {1694, 2031}, {0xB7, 0xB7, 0xB7, 0xFF}}},
	{{{-25, -9, -10}, 0, {1343, 826}, {0xB7, 0xB7, 0xB7, 0xFF}}},
	{{{17, -9, 10}, 0, {1906, 488}, {0x23, 0xA4, 0x51, 0xFF}}},
	{{{-25, -9, 10}, 0, {1343, 476}, {0xB7, 0xB7, 0x49, 0xFF}}},
	{{{17, -9, -10}, 0, {1906, 826}, {0x23, 0xA4, 0xAF, 0xFF}}},
	{{{26, -1, 10}, 0, {1973, 516}, {0x5A, 0xD8, 0x4F, 0xFF}}},
	{{{26, -1, -10}, 0, {1973, 871}, {0x5A, 0xD8, 0xB1, 0xFF}}},
	{{{17, -9, 10}, 0, {528, 2032}, {0x23, 0xA4, 0x51, 0xFF}}},
	{{{26, -1, 10}, 0, {641, 1813}, {0x5A, 0xD8, 0x4F, 0xFF}}},
	{{{-25, -9, 10}, 0, {-16, 2032}, {0xB7, 0xB7, 0x49, 0xFF}}},
	{{{-25, 65, 10}, 0, {-16, -16}, {0xB7, 0x49, 0x49, 0xFF}}},
	{{{26, 65, 10}, 0, {641, -16}, {0x49, 0x49, 0x49, 0xFF}}},
	{{{26, 65, -10}, 0, {2024, -6}, {0x49, 0x49, 0xB7, 0xFF}}},
	{{{-25, 65, -10}, 0, {1352, -6}, {0xB7, 0x49, 0xB7, 0xFF}}},
	{{{-25, 65, 10}, 0, {1352, 392}, {0xB7, 0x49, 0x49, 0xFF}}},
	{{{26, 65, 10}, 0, {2024, 392}, {0x49, 0x49, 0x49, 0xFF}}},
	{{{-25, -9, -10}, 0, {1310, 2032}, {0xB7, 0xB7, 0xB7, 0xFF}}},
	{{{-25, 65, -10}, 0, {1310, -16}, {0xB7, 0x49, 0xB7, 0xFF}}},
	{{{26, 65, -10}, 0, {653, -16}, {0x49, 0x49, 0xB7, 0xFF}}},
	{{{26, -1, -10}, 0, {653, 1813}, {0x5A, 0xD8, 0xB1, 0xFF}}},
	{{{17, -9, -10}, 0, {766, 2032}, {0x23, 0xA4, 0xAF, 0xFF}}},
	{{{26, -1, -10}, 0, {1671, 1895}, {0x5A, 0xD8, 0xB1, 0xFF}}},
	{{{26, 65, -10}, 0, {1671, 890}, {0x49, 0x49, 0xB7, 0xFF}}},
	{{{26, 65, 10}, 0, {1355, 890}, {0x49, 0x49, 0x49, 0xFF}}},
	{{{26, -1, 10}, 0, {1355, 1895}, {0x5A, 0xD8, 0x4F, 0xFF}}},
};

Gfx shopkeeper_gameboy_dl_mesh_layer_1_tri_0[] = {
	gsSPVertex(shopkeeper_gameboy_dl_mesh_layer_1_vtx_0 + 0, 28, 0),
	gsSP2Triangles(0, 1, 2, 0, 0, 2, 3, 0),
	gsSP2Triangles(4, 5, 6, 0, 4, 7, 5, 0),
	gsSP2Triangles(7, 8, 5, 0, 7, 9, 8, 0),
	gsSP2Triangles(10, 11, 12, 0, 11, 13, 12, 0),
	gsSP2Triangles(11, 14, 13, 0, 15, 16, 17, 0),
	gsSP2Triangles(15, 17, 18, 0, 19, 20, 21, 0),
	gsSP2Triangles(19, 21, 22, 0, 19, 22, 23, 0),
	gsSP2Triangles(24, 25, 26, 0, 24, 26, 27, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_arm_r_mesh_layer_1_vtx_0[10] = {
	{{{-85, -51, -7}, 0, {-68, 442}, {0x8B, 0xFB, 0xD0, 0xFF}}},
	{{{-28, 8, 0}, 0, {239, 133}, {0xDB, 0x79, 0x01, 0xFF}}},
	{{{-23, -13, -44}, 0, {-228, 118}, {0xF4, 0x2F, 0x8B, 0xFF}}},
	{{{-70, -47, 44}, 0, {539, 442}, {0xB4, 0x07, 0x65, 0xFF}}},
	{{{-66, -76, 0}, 0, {55, 442}, {0xCE, 0x90, 0xDE, 0xFF}}},
	{{{2, -57, -31}, 0, {-39, 155}, {0x40, 0xB7, 0xAE, 0xFF}}},
	{{{12, 0, -11}, 0, {235, 20}, {0x60, 0x4E, 0xE4, 0xFF}}},
	{{{-6, -7, 39}, 0, {706, 146}, {0x2A, 0x40, 0x66, 0xFF}}},
	{{{-57, -73, 32}, 0, {407, 442}, {0xEC, 0x99, 0x48, 0xFF}}},
	{{{13, -53, 20}, 0, {486, 171}, {0x61, 0xC1, 0x34, 0xFF}}},
};

Gfx shopkeeper_arm_r_mesh_layer_1_tri_0[] = {
	gsSPVertex(shopkeeper_arm_r_mesh_layer_1_vtx_0 + 0, 10, 0),
	gsSP2Triangles(0, 1, 2, 0, 0, 3, 1, 0),
	gsSP2Triangles(0, 4, 3, 0, 0, 5, 4, 0),
	gsSP2Triangles(0, 2, 5, 0, 5, 2, 6, 0),
	gsSP2Triangles(2, 1, 6, 0, 1, 7, 6, 0),
	gsSP2Triangles(3, 7, 1, 0, 8, 7, 3, 0),
	gsSP2Triangles(4, 8, 3, 0, 4, 9, 8, 0),
	gsSP2Triangles(4, 5, 9, 0, 9, 5, 6, 0),
	gsSP2Triangles(7, 9, 6, 0, 8, 9, 7, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_money_bag_mesh_layer_1_vtx_0[18] = {
	{{{69, -19, 0}, 0, {-16, 1008}, {0x63, 0xB0, 0x00, 0xFF}}},
	{{{0, -104, 0}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{49, -19, -49}, 0, {-16, 1008}, {0x46, 0xB0, 0xBA, 0xFF}}},
	{{{49, -19, 49}, 0, {-16, 1008}, {0x46, 0xB0, 0x46, 0xFF}}},
	{{{0, -19, 69}, 0, {-16, 1008}, {0x00, 0xB0, 0x63, 0xFF}}},
	{{{-49, -19, 49}, 0, {-16, 1008}, {0xBA, 0xB0, 0x46, 0xFF}}},
	{{{-69, -19, 0}, 0, {-16, 1008}, {0x9D, 0xB0, 0x00, 0xFF}}},
	{{{-49, -19, -49}, 0, {-16, 1008}, {0xBA, 0xB0, 0xBA, 0xFF}}},
	{{{0, -19, -69}, 0, {-16, 1008}, {0x00, 0xB0, 0x9D, 0xFF}}},
	{{{49, -19, -49}, 0, {-16, 1008}, {0x1B, 0x79, 0xE5, 0xFF}}},
	{{{0, 3, 0}, 0, {-16, 1008}, {0x00, 0x7F, 0x00, 0xFF}}},
	{{{69, -19, 0}, 0, {-16, 1008}, {0x27, 0x79, 0x00, 0xFF}}},
	{{{0, -19, -69}, 0, {-16, 1008}, {0x00, 0x79, 0xD9, 0xFF}}},
	{{{-49, -19, -49}, 0, {-16, 1008}, {0xE5, 0x79, 0xE5, 0xFF}}},
	{{{-69, -19, 0}, 0, {-16, 1008}, {0xD9, 0x79, 0x00, 0xFF}}},
	{{{-49, -19, 49}, 0, {-16, 1008}, {0xE5, 0x79, 0x1B, 0xFF}}},
	{{{0, -19, 69}, 0, {-16, 1008}, {0x00, 0x79, 0x27, 0xFF}}},
	{{{49, -19, 49}, 0, {-16, 1008}, {0x1B, 0x79, 0x1B, 0xFF}}},
};

Gfx shopkeeper_money_bag_mesh_layer_1_tri_0[] = {
	gsSPVertex(shopkeeper_money_bag_mesh_layer_1_vtx_0 + 0, 18, 0),
	gsSP2Triangles(0, 1, 2, 0, 3, 1, 0, 0),
	gsSP2Triangles(4, 1, 3, 0, 5, 1, 4, 0),
	gsSP2Triangles(6, 1, 5, 0, 7, 1, 6, 0),
	gsSP2Triangles(8, 1, 7, 0, 8, 2, 1, 0),
	gsSP2Triangles(9, 10, 11, 0, 12, 10, 9, 0),
	gsSP2Triangles(13, 10, 12, 0, 14, 10, 13, 0),
	gsSP2Triangles(15, 10, 14, 0, 16, 10, 15, 0),
	gsSP2Triangles(17, 10, 16, 0, 11, 10, 17, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_money_bag_mesh_layer_1_vtx_1[40] = {
	{{{52, 13, -52}, 0, {858, 260}, {0xD3, 0x74, 0xE7, 0xFF}}},
	{{{0, 4, 0}, 0, {496, -413}, {0xD2, 0x76, 0x00, 0xFF}}},
	{{{74, 32, 0}, 0, {1395, 365}, {0xD2, 0x76, 0x00, 0xFF}}},
	{{{52, 13, 52}, 0, {858, 260}, {0xD3, 0x74, 0x19, 0xFF}}},
	{{{0, 32, -74}, 0, {496, -16}, {0x00, 0x76, 0x2E, 0xFF}}},
	{{{0, 4, 0}, 0, {496, -413}, {0x00, 0x76, 0x2E, 0xFF}}},
	{{{52, 13, -52}, 0, {858, 260}, {0x19, 0x74, 0x2D, 0xFF}}},
	{{{-52, 13, -52}, 0, {134, 260}, {0xE7, 0x74, 0x2D, 0xFF}}},
	{{{52, 13, 52}, 0, {858, 260}, {0x19, 0x74, 0xD3, 0xFF}}},
	{{{0, 4, 0}, 0, {496, -413}, {0x00, 0x76, 0xD2, 0xFF}}},
	{{{0, 32, 74}, 0, {496, -16}, {0x00, 0x76, 0xD2, 0xFF}}},
	{{{-52, 13, 52}, 0, {134, 260}, {0xE7, 0x74, 0xD3, 0xFF}}},
	{{{-52, 13, 52}, 0, {134, 260}, {0x2D, 0x74, 0x19, 0xFF}}},
	{{{0, 4, 0}, 0, {496, -413}, {0x2E, 0x76, 0x00, 0xFF}}},
	{{{-74, 32, 0}, 0, {-403, 365}, {0x2E, 0x76, 0x00, 0xFF}}},
	{{{-52, 13, -52}, 0, {134, 260}, {0x2D, 0x74, 0xE7, 0xFF}}},
	{{{50, -22, -50}, 0, {106, -420}, {0x32, 0x6A, 0xCE, 0xFF}}},
	{{{0, -10, 0}, 0, {691, -1256}, {0x00, 0x7F, 0x00, 0xFF}}},
	{{{50, -22, 50}, 0, {-500, -420}, {0x32, 0x6A, 0x32, 0xFF}}},
	{{{-50, -22, -50}, 0, {711, -420}, {0xCE, 0x6A, 0xCE, 0xFF}}},
	{{{0, -69, -105}, 0, {409, 215}, {0x00, 0x30, 0x8B, 0xFF}}},
	{{{74, -69, -74}, 0, {106, 215}, {0x55, 0x2A, 0xAB, 0xFF}}},
	{{{105, -69, 0}, 0, {-197, 215}, {0x75, 0x30, 0x00, 0xFF}}},
	{{{74, -69, 74}, 0, {-500, 215}, {0x55, 0x2A, 0x55, 0xFF}}},
	{{{0, -69, 105}, 0, {-803, 215}, {0x00, 0x30, 0x75, 0xFF}}},
	{{{-74, -69, -74}, 0, {711, 215}, {0xAB, 0x2A, 0xAB, 0xFF}}},
	{{{-105, -69, 0}, 0, {1014, 215}, {0x8B, 0x30, 0x00, 0xFF}}},
	{{{-50, -22, 50}, 0, {1317, -420}, {0xCE, 0x6A, 0x32, 0xFF}}},
	{{{-74, -69, 74}, 0, {1317, 215}, {0xAB, 0x2A, 0x55, 0xFF}}},
	{{{0, -69, 105}, 0, {1620, 215}, {0x00, 0x30, 0x75, 0xFF}}},
	{{{50, -22, 50}, 0, {1923, -420}, {0x32, 0x6A, 0x32, 0xFF}}},
	{{{74, 32, 0}, 0, {1395, 365}, {0x61, 0xAE, 0x00, 0xFF}}},
	{{{0, -56, 0}, 0, {496, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{52, 13, -52}, 0, {858, 260}, {0x3D, 0xA3, 0xC3, 0xFF}}},
	{{{52, 13, 52}, 0, {858, 260}, {0x3D, 0xA3, 0x3D, 0xFF}}},
	{{{0, 32, 74}, 0, {496, -16}, {0x00, 0xAE, 0x61, 0xFF}}},
	{{{-52, 13, 52}, 0, {134, 260}, {0xC3, 0xA3, 0x3D, 0xFF}}},
	{{{-74, 32, 0}, 0, {-403, 365}, {0x9F, 0xAE, 0x00, 0xFF}}},
	{{{-52, 13, -52}, 0, {134, 260}, {0xC3, 0xA3, 0xC3, 0xFF}}},
	{{{0, 32, -74}, 0, {496, -16}, {0x00, 0xAE, 0x9F, 0xFF}}},
};

Gfx shopkeeper_money_bag_mesh_layer_1_tri_1[] = {
	gsSPVertex(shopkeeper_money_bag_mesh_layer_1_vtx_1 + 0, 40, 0),
	gsSP2Triangles(0, 1, 2, 0, 2, 1, 3, 0),
	gsSP2Triangles(4, 5, 6, 0, 7, 5, 4, 0),
	gsSP2Triangles(8, 9, 10, 0, 10, 9, 11, 0),
	gsSP2Triangles(12, 13, 14, 0, 14, 13, 15, 0),
	gsSP2Triangles(16, 17, 18, 0, 19, 17, 16, 0),
	gsSP2Triangles(20, 19, 16, 0, 20, 16, 21, 0),
	gsSP2Triangles(21, 16, 22, 0, 22, 16, 18, 0),
	gsSP2Triangles(22, 18, 23, 0, 18, 24, 23, 0),
	gsSP2Triangles(25, 19, 20, 0, 26, 19, 25, 0),
	gsSP2Triangles(27, 19, 26, 0, 27, 26, 28, 0),
	gsSP2Triangles(29, 27, 28, 0, 30, 27, 29, 0),
	gsSP2Triangles(30, 17, 27, 0, 27, 17, 19, 0),
	gsSP2Triangles(31, 32, 33, 0, 34, 32, 31, 0),
	gsSP2Triangles(35, 32, 34, 0, 36, 32, 35, 0),
	gsSP2Triangles(37, 32, 36, 0, 38, 32, 37, 0),
	gsSP2Triangles(39, 32, 38, 0, 39, 33, 32, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_money_bag2_skinned_mesh_layer_1_vtx_0[9] = {
	{{{74, -69, -74}, 0, {106, 215}, {0x55, 0x2A, 0xAB, 0xFF}}},
	{{{105, -69, 0}, 0, {-197, 215}, {0x75, 0x30, 0x00, 0xFF}}},
	{{{74, -69, 74}, 0, {-500, 215}, {0x55, 0x2A, 0x55, 0xFF}}},
	{{{0, -69, 105}, 0, {-803, 215}, {0x00, 0x30, 0x75, 0xFF}}},
	{{{0, -69, 105}, 0, {1620, 215}, {0x00, 0x30, 0x75, 0xFF}}},
	{{{-74, -69, 74}, 0, {1317, 215}, {0xAB, 0x2A, 0x55, 0xFF}}},
	{{{-105, -69, 0}, 0, {1014, 215}, {0x8B, 0x30, 0x00, 0xFF}}},
	{{{-74, -69, -74}, 0, {711, 215}, {0xAB, 0x2A, 0xAB, 0xFF}}},
	{{{0, -69, -105}, 0, {409, 215}, {0x00, 0x30, 0x8B, 0xFF}}},
};

Gfx shopkeeper_money_bag2_skinned_mesh_layer_1_tri_0[] = {
	gsSPVertex(shopkeeper_money_bag2_skinned_mesh_layer_1_vtx_0 + 0, 9, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_money_bag2_mesh_layer_1_vtx_0[9] = {
	{{{0, -53, 110}, 0, {1620, 1031}, {0x00, 0xDB, 0x79, 0xFF}}},
	{{{-78, -53, 78}, 0, {1317, 1031}, {0xAA, 0xDB, 0x56, 0xFF}}},
	{{{-110, -53, 0}, 0, {1014, 1031}, {0x87, 0xDB, 0x00, 0xFF}}},
	{{{-78, -53, -78}, 0, {711, 1031}, {0xAA, 0xDB, 0xAA, 0xFF}}},
	{{{0, -53, -110}, 0, {409, 1031}, {0x00, 0xDB, 0x87, 0xFF}}},
	{{{78, -53, -78}, 0, {106, 1031}, {0x56, 0xDB, 0xAA, 0xFF}}},
	{{{110, -53, 0}, 0, {-197, 1031}, {0x79, 0xDB, 0x00, 0xFF}}},
	{{{78, -53, 78}, 0, {-500, 1031}, {0x56, 0xDB, 0x56, 0xFF}}},
	{{{0, -53, 110}, 0, {-803, 1031}, {0x00, 0xDB, 0x79, 0xFF}}},
};

Gfx shopkeeper_money_bag2_mesh_layer_1_tri_0[] = {
	gsSPVertex(shopkeeper_money_bag2_mesh_layer_1_vtx_0 + 0, 9, 9),
	gsSP2Triangles(9, 4, 5, 0, 9, 5, 10, 0),
	gsSP2Triangles(10, 5, 6, 0, 10, 6, 11, 0),
	gsSP2Triangles(11, 6, 7, 0, 11, 7, 12, 0),
	gsSP2Triangles(12, 7, 8, 0, 12, 8, 13, 0),
	gsSP2Triangles(13, 8, 0, 0, 13, 0, 14, 0),
	gsSP2Triangles(14, 0, 1, 0, 14, 1, 15, 0),
	gsSP2Triangles(15, 1, 2, 0, 15, 2, 16, 0),
	gsSP2Triangles(16, 2, 3, 0, 16, 3, 17, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_money_bag2_mesh_layer_1_vtx_1[27] = {
	{{{51, -94, 51}, 0, {-500, 1571}, {0x30, 0x95, 0x30, 0xFF}}},
	{{{0, -53, 110}, 0, {-803, 1031}, {0x00, 0xDB, 0x79, 0xFF}}},
	{{{0, -94, 73}, 0, {-803, 1571}, {0x00, 0x95, 0x45, 0xFF}}},
	{{{78, -53, 78}, 0, {-500, 1031}, {0x56, 0xDB, 0x56, 0xFF}}},
	{{{73, -94, 0}, 0, {-197, 1571}, {0x45, 0x95, 0x00, 0xFF}}},
	{{{110, -53, 0}, 0, {-197, 1031}, {0x79, 0xDB, 0x00, 0xFF}}},
	{{{51, -94, -51}, 0, {106, 1571}, {0x30, 0x95, 0xD0, 0xFF}}},
	{{{78, -53, -78}, 0, {106, 1031}, {0x56, 0xDB, 0xAA, 0xFF}}},
	{{{0, -94, -73}, 0, {409, 1571}, {0x00, 0x95, 0xBB, 0xFF}}},
	{{{0, -53, -110}, 0, {409, 1031}, {0x00, 0xDB, 0x87, 0xFF}}},
	{{{-51, -94, -51}, 0, {711, 1571}, {0xD0, 0x95, 0xD0, 0xFF}}},
	{{{-78, -53, -78}, 0, {711, 1031}, {0xAA, 0xDB, 0xAA, 0xFF}}},
	{{{-73, -94, 0}, 0, {1014, 1571}, {0xBB, 0x95, 0x00, 0xFF}}},
	{{{-110, -53, 0}, 0, {1014, 1031}, {0x87, 0xDB, 0x00, 0xFF}}},
	{{{-51, -94, 51}, 0, {1317, 1571}, {0xD0, 0x95, 0x30, 0xFF}}},
	{{{-78, -53, 78}, 0, {1317, 1031}, {0xAA, 0xDB, 0x56, 0xFF}}},
	{{{0, -94, 73}, 0, {1620, 1571}, {0x00, 0x95, 0x45, 0xFF}}},
	{{{0, -53, 110}, 0, {1620, 1031}, {0x00, 0xDB, 0x79, 0xFF}}},
	{{{0, -107, 0}, 0, {496, 496}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{0, -94, -73}, 0, {496, -143}, {0x00, 0x95, 0xBB, 0xFF}}},
	{{{51, -94, -51}, 0, {948, 44}, {0x30, 0x95, 0xD0, 0xFF}}},
	{{{-51, -94, -51}, 0, {44, 44}, {0xD0, 0x95, 0xD0, 0xFF}}},
	{{{-73, -94, 0}, 0, {-143, 496}, {0xBB, 0x95, 0x00, 0xFF}}},
	{{{-51, -94, 51}, 0, {44, 948}, {0xD0, 0x95, 0x30, 0xFF}}},
	{{{0, -94, 73}, 0, {496, 1135}, {0x00, 0x95, 0x45, 0xFF}}},
	{{{51, -94, 51}, 0, {948, 948}, {0x30, 0x95, 0x30, 0xFF}}},
	{{{73, -94, 0}, 0, {1135, 496}, {0x45, 0x95, 0x00, 0xFF}}},
};

Gfx shopkeeper_money_bag2_mesh_layer_1_tri_1[] = {
	gsSPVertex(shopkeeper_money_bag2_mesh_layer_1_vtx_1 + 0, 27, 0),
	gsSP2Triangles(0, 1, 2, 0, 0, 3, 1, 0),
	gsSP2Triangles(4, 3, 0, 0, 4, 5, 3, 0),
	gsSP2Triangles(6, 5, 4, 0, 6, 7, 5, 0),
	gsSP2Triangles(8, 7, 6, 0, 8, 9, 7, 0),
	gsSP2Triangles(10, 9, 8, 0, 10, 11, 9, 0),
	gsSP2Triangles(12, 11, 10, 0, 12, 13, 11, 0),
	gsSP2Triangles(14, 13, 12, 0, 14, 15, 13, 0),
	gsSP2Triangles(16, 15, 14, 0, 16, 17, 15, 0),
	gsSP2Triangles(18, 19, 20, 0, 18, 21, 19, 0),
	gsSP2Triangles(18, 22, 21, 0, 18, 23, 22, 0),
	gsSP2Triangles(18, 24, 23, 0, 18, 25, 24, 0),
	gsSP2Triangles(18, 26, 25, 0, 18, 20, 26, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_body_dl_mesh_layer_1_vtx_0[38] = {
	{{{-44, 204, 54}, 0, {1107, -580}, {0xD9, 0x5F, 0x4A, 0xFF}}},
	{{{44, 204, 54}, 0, {1123, -579}, {0x27, 0x5F, 0x4A, 0xFF}}},
	{{{0, 225, 0}, 0, {519, -809}, {0x00, 0x7F, 0x0A, 0xFF}}},
	{{{62, 207, -1}, 0, {496, -656}, {0x41, 0x6D, 0x08, 0xFF}}},
	{{{106, 155, 39}, 0, {906, -156}, {0x6A, 0x2A, 0x39, 0xFF}}},
	{{{107, 165, -58}, 0, {-196, -332}, {0x6F, 0x2E, 0xD7, 0xFF}}},
	{{{115, 50, -2}, 0, {334, 740}, {0x7E, 0x0C, 0x02, 0xFF}}},
	{{{81, 50, 66}, 0, {1118, 802}, {0x4F, 0x10, 0x63, 0xFF}}},
	{{{126, 14, 0}, 0, {323, 1068}, {0x73, 0xCA, 0x02, 0xFF}}},
	{{{89, 13, 71}, 0, {1138, 1141}, {0x4E, 0xC9, 0x54, 0xFF}}},
	{{{0, 17, 102}, 0, {1489, 1134}, {0x00, 0xDC, 0x7A, 0xFF}}},
	{{{0, -5, 71}, 0, {1121, 1299}, {0x00, 0x88, 0x29, 0xFF}}},
	{{{-89, 13, 71}, 0, {1138, 1141}, {0xB2, 0xC9, 0x54, 0xFF}}},
	{{{-81, 50, 66}, 0, {1118, 802}, {0xB1, 0x10, 0x63, 0xFF}}},
	{{{-115, 50, -2}, 0, {334, 740}, {0x82, 0x0C, 0x02, 0xFF}}},
	{{{-106, 155, 39}, 0, {906, -156}, {0x96, 0x2A, 0x39, 0xFF}}},
	{{{-107, 165, -58}, 0, {-196, -332}, {0x91, 0x2E, 0xD7, 0xFF}}},
	{{{-62, 207, -1}, 0, {496, -656}, {0xBF, 0x6D, 0x08, 0xFF}}},
	{{{-44, 204, 54}, 0, {1107, -580}, {0xD9, 0x5F, 0x4A, 0xFF}}},
	{{{-39, 213, -58}, 0, {-160, -757}, {0xDB, 0x77, 0xE9, 0xFF}}},
	{{{39, 213, -58}, 0, {-160, -757}, {0x25, 0x77, 0xE9, 0xFF}}},
	{{{44, 196, -118}, 0, {-861, -666}, {0x36, 0x57, 0xB5, 0xFF}}},
	{{{75, 112, -90}, 0, {-617, 117}, {0x69, 0xDA, 0xC3, 0xFF}}},
	{{{-44, 196, -118}, 0, {-861, -666}, {0xCA, 0x57, 0xB5, 0xFF}}},
	{{{-75, 112, -90}, 0, {-617, 100}, {0x97, 0xDA, 0xC3, 0xFF}}},
	{{{-126, 14, 0}, 0, {323, 1068}, {0x8D, 0xCA, 0x02, 0xFF}}},
	{{{-84, 50, -72}, 0, {-473, 675}, {0xAC, 0x00, 0xA1, 0xFF}}},
	{{{-75, 112, -90}, 0, {-617, 100}, {0xBC, 0xF4, 0x95, 0xFF}}},
	{{{0, 50, -96}, 0, {-747, 653}, {0x00, 0x07, 0x81, 0xFF}}},
	{{{75, 112, -90}, 0, {-617, 117}, {0x44, 0xF4, 0x95, 0xFF}}},
	{{{84, 50, -72}, 0, {-473, 675}, {0x54, 0x00, 0xA1, 0xFF}}},
	{{{89, 14, -74}, 0, {-523, 1000}, {0x4E, 0xC7, 0xAD, 0xFF}}},
	{{{64, -4, 0}, 0, {306, 1226}, {0x16, 0x83, 0x00, 0xFF}}},
	{{{0, -2, 3}, 0, {343, 1210}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-64, -4, 0}, 0, {306, 1226}, {0xEA, 0x83, 0x00, 0xFF}}},
	{{{-89, 14, -74}, 0, {-523, 1000}, {0xB2, 0xC7, 0xAD, 0xFF}}},
	{{{0, 14, -104}, 0, {-874, 972}, {0x00, 0xCF, 0x8B, 0xFF}}},
	{{{0, -6, -72}, 0, {-521, 1178}, {0x00, 0x86, 0xDB, 0xFF}}},
};

Gfx shopkeeper_body_dl_mesh_layer_1_tri_0[] = {
	gsSPVertex(shopkeeper_body_dl_mesh_layer_1_vtx_0 + 0, 38, 0),
	gsSP2Triangles(0, 1, 2, 0, 1, 3, 2, 0),
	gsSP2Triangles(4, 3, 1, 0, 5, 3, 4, 0),
	gsSP2Triangles(6, 5, 4, 0, 7, 6, 4, 0),
	gsSP2Triangles(8, 6, 7, 0, 8, 7, 9, 0),
	gsSP2Triangles(9, 7, 10, 0, 9, 10, 11, 0),
	gsSP2Triangles(10, 12, 11, 0, 12, 10, 13, 0),
	gsSP2Triangles(12, 13, 14, 0, 14, 13, 15, 0),
	gsSP2Triangles(14, 15, 16, 0, 15, 17, 16, 0),
	gsSP2Triangles(15, 18, 17, 0, 17, 18, 2, 0),
	gsSP2Triangles(19, 17, 2, 0, 20, 19, 2, 0),
	gsSP2Triangles(3, 20, 2, 0, 5, 20, 3, 0),
	gsSP2Triangles(21, 20, 5, 0, 5, 22, 21, 0),
	gsSP2Triangles(21, 19, 20, 0, 23, 19, 21, 0),
	gsSP2Triangles(16, 19, 23, 0, 24, 16, 23, 0),
	gsSP2Triangles(16, 17, 19, 0, 12, 14, 25, 0),
	gsSP2Triangles(25, 14, 26, 0, 26, 14, 16, 0),
	gsSP2Triangles(26, 16, 27, 0, 28, 26, 27, 0),
	gsSP2Triangles(28, 27, 29, 0, 30, 28, 29, 0),
	gsSP2Triangles(30, 29, 5, 0, 6, 30, 5, 0),
	gsSP2Triangles(31, 30, 6, 0, 31, 6, 8, 0),
	gsSP2Triangles(31, 8, 32, 0, 8, 9, 32, 0),
	gsSP2Triangles(9, 11, 32, 0, 32, 11, 33, 0),
	gsSP2Triangles(11, 34, 33, 0, 12, 34, 11, 0),
	gsSP2Triangles(12, 25, 34, 0, 25, 35, 34, 0),
	gsSP2Triangles(25, 26, 35, 0, 35, 26, 28, 0),
	gsSP2Triangles(35, 28, 36, 0, 36, 28, 30, 0),
	gsSP2Triangles(36, 30, 31, 0, 36, 31, 37, 0),
	gsSP2Triangles(31, 32, 37, 0, 37, 32, 33, 0),
	gsSP2Triangles(34, 37, 33, 0, 35, 37, 34, 0),
	gsSP1Triangle(35, 36, 37, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_body_dl_mesh_layer_1_vtx_1[11] = {
	{{{-44, 155, 79}, 0, {532, 246}, {0xDF, 0x1F, 0x77, 0xFF}}},
	{{{-44, 204, 54}, 0, {531, -92}, {0xD9, 0x5F, 0x4A, 0xFF}}},
	{{{-106, 155, 39}, 0, {-142, 246}, {0x96, 0x2A, 0x39, 0xFF}}},
	{{{-81, 50, 66}, 0, {134, 969}, {0xB1, 0x10, 0x63, 0xFF}}},
	{{{0, 68, 86}, 0, {1008, 850}, {0x00, 0x10, 0x7E, 0xFF}}},
	{{{0, 17, 102}, 0, {1008, 1201}, {0x00, 0xDC, 0x7A, 0xFF}}},
	{{{81, 50, 66}, 0, {1882, 969}, {0x4F, 0x10, 0x63, 0xFF}}},
	{{{44, 155, 79}, 0, {1484, 246}, {0x21, 0x1F, 0x77, 0xFF}}},
	{{{106, 155, 39}, 0, {2158, 246}, {0x6A, 0x2A, 0x39, 0xFF}}},
	{{{44, 204, 54}, 0, {1485, -92}, {0x27, 0x5F, 0x4A, 0xFF}}},
	{{{-44, 204, 54}, 0, {531, -92}, {0xD9, 0x5F, 0x4A, 0xFF}}},
};

Gfx shopkeeper_body_dl_mesh_layer_1_tri_1[] = {
	gsSPVertex(shopkeeper_body_dl_mesh_layer_1_vtx_1 + 0, 11, 0),
	gsSP2Triangles(0, 1, 2, 0, 3, 0, 2, 0),
	gsSP2Triangles(3, 4, 0, 0, 5, 4, 3, 0),
	gsSP2Triangles(6, 4, 5, 0, 4, 6, 7, 0),
	gsSP2Triangles(6, 8, 7, 0, 8, 9, 7, 0),
	gsSP2Triangles(7, 9, 10, 0, 7, 10, 0, 0),
	gsSP1Triangle(4, 7, 0, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_foot_l_mesh_layer_1_vtx_0[21] = {
	{{{-1, -36, -44}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-46, -36, 27}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-37, -36, -22}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{35, -36, -22}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{44, -36, 27}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{19, -36, 67}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-21, -36, 67}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{35, -36, -22}, 0, {-16, 1008}, {0x6B, 0x09, 0xBC, 0xFF}}},
	{{{-1, -36, -44}, 0, {-16, 1008}, {0x00, 0x05, 0x81, 0xFF}}},
	{{{19, -1, -35}, 0, {-16, 1008}, {0x37, 0x47, 0xA6, 0xFF}}},
	{{{-21, -1, -35}, 0, {-16, 1008}, {0xC9, 0x47, 0xA6, 0xFF}}},
	{{{-37, -36, -22}, 0, {-16, 1008}, {0x95, 0x09, 0xBC, 0xFF}}},
	{{{-40, -1, 2}, 0, {-16, 1008}, {0x9B, 0x4C, 0xFB, 0xFF}}},
	{{{-46, -36, 27}, 0, {-16, 1008}, {0x8D, 0x29, 0x22, 0xFF}}},
	{{{-18, -1, 42}, 0, {-16, 1008}, {0xD0, 0x5D, 0x47, 0xFF}}},
	{{{-21, -36, 67}, 0, {-16, 1008}, {0xD2, 0x46, 0x5F, 0xFF}}},
	{{{19, -36, 67}, 0, {-16, 1008}, {0x2E, 0x46, 0x5F, 0xFF}}},
	{{{17, -1, 42}, 0, {-16, 1008}, {0x30, 0x5D, 0x47, 0xFF}}},
	{{{44, -36, 27}, 0, {-16, 1008}, {0x73, 0x29, 0x22, 0xFF}}},
	{{{38, -1, 2}, 0, {-16, 1008}, {0x65, 0x4C, 0xFB, 0xFF}}},
	{{{-1, 14, 3}, 0, {-16, 1008}, {0x00, 0x7F, 0x00, 0xFF}}},
};

Gfx shopkeeper_foot_l_mesh_layer_1_tri_0[] = {
	gsSPVertex(shopkeeper_foot_l_mesh_layer_1_vtx_0 + 0, 21, 0),
	gsSP2Triangles(0, 1, 2, 0, 3, 1, 0, 0),
	gsSP2Triangles(4, 1, 3, 0, 5, 1, 4, 0),
	gsSP2Triangles(1, 5, 6, 0, 7, 8, 9, 0),
	gsSP2Triangles(8, 10, 9, 0, 11, 10, 8, 0),
	gsSP2Triangles(11, 12, 10, 0, 13, 12, 11, 0),
	gsSP2Triangles(13, 14, 12, 0, 13, 15, 14, 0),
	gsSP2Triangles(14, 15, 16, 0, 14, 16, 17, 0),
	gsSP2Triangles(17, 16, 18, 0, 17, 18, 19, 0),
	gsSP2Triangles(18, 7, 19, 0, 19, 7, 9, 0),
	gsSP2Triangles(9, 20, 19, 0, 10, 20, 9, 0),
	gsSP2Triangles(12, 20, 10, 0, 14, 20, 12, 0),
	gsSP2Triangles(17, 20, 14, 0, 19, 20, 17, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_foot_l_mesh_layer_5_vtx_0[21] = {
	{{{-1, -37, -45}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-47, -37, 28}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-38, -37, -23}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{36, -37, -23}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{45, -37, 28}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{20, -37, 68}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-21, -37, 68}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{36, -37, -23}, 0, {-1092, -580}, {0x6B, 0x09, 0xBC, 0xFF}}},
	{{{-1, -37, -45}, 0, {-1092, -580}, {0x00, 0x04, 0x81, 0xFF}}},
	{{{20, 0, -36}, 0, {-1092, -580}, {0x37, 0x47, 0xA6, 0xFF}}},
	{{{-21, 0, -36}, 0, {-1092, -580}, {0xC9, 0x47, 0xA6, 0xFF}}},
	{{{-38, -37, -23}, 0, {-1092, -580}, {0x95, 0x09, 0xBC, 0xFF}}},
	{{{-41, 0, 2}, 0, {-1092, -580}, {0x9A, 0x4C, 0xFB, 0xFF}}},
	{{{-47, -37, 28}, 0, {-1092, -580}, {0x8C, 0x28, 0x22, 0xFF}}},
	{{{-19, 0, 43}, 0, {-1092, -580}, {0xCF, 0x5D, 0x48, 0xFF}}},
	{{{-21, -37, 68}, 0, {-1092, -580}, {0xD2, 0x45, 0x60, 0xFF}}},
	{{{20, -37, 68}, 0, {-1092, -580}, {0x2E, 0x45, 0x60, 0xFF}}},
	{{{17, 0, 43}, 0, {-1092, -580}, {0x31, 0x5D, 0x48, 0xFF}}},
	{{{45, -37, 28}, 0, {-1092, -580}, {0x74, 0x28, 0x22, 0xFF}}},
	{{{39, 0, 2}, 0, {-1092, -580}, {0x66, 0x4C, 0xFB, 0xFF}}},
	{{{-1, 15, 3}, 0, {-1092, -580}, {0x00, 0x7F, 0x00, 0xFF}}},
};

Gfx shopkeeper_foot_l_mesh_layer_5_tri_0[] = {
	gsSPVertex(shopkeeper_foot_l_mesh_layer_5_vtx_0 + 0, 21, 0),
	gsSP2Triangles(0, 1, 2, 0, 3, 1, 0, 0),
	gsSP2Triangles(4, 1, 3, 0, 5, 1, 4, 0),
	gsSP2Triangles(1, 5, 6, 0, 7, 8, 9, 0),
	gsSP2Triangles(8, 10, 9, 0, 11, 10, 8, 0),
	gsSP2Triangles(11, 12, 10, 0, 13, 12, 11, 0),
	gsSP2Triangles(13, 14, 12, 0, 13, 15, 14, 0),
	gsSP2Triangles(14, 15, 16, 0, 14, 16, 17, 0),
	gsSP2Triangles(17, 16, 18, 0, 17, 18, 19, 0),
	gsSP2Triangles(18, 7, 19, 0, 19, 7, 9, 0),
	gsSP2Triangles(9, 20, 19, 0, 10, 20, 9, 0),
	gsSP2Triangles(12, 20, 10, 0, 14, 20, 12, 0),
	gsSP2Triangles(17, 20, 14, 0, 19, 20, 17, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_foot_r_mesh_layer_1_vtx_0[21] = {
	{{{1, -36, -44}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{37, -36, -22}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{46, -36, 27}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-35, -36, -22}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-44, -36, 27}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-19, -36, 67}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{21, -36, 67}, 0, {-16, 1008}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-35, -36, -22}, 0, {-16, 1008}, {0x95, 0x09, 0xBC, 0xFF}}},
	{{{-19, -1, -35}, 0, {-16, 1008}, {0xC9, 0x47, 0xA6, 0xFF}}},
	{{{1, -36, -44}, 0, {-16, 1008}, {0x00, 0x05, 0x81, 0xFF}}},
	{{{-38, -1, 2}, 0, {-16, 1008}, {0x9B, 0x4C, 0xFB, 0xFF}}},
	{{{-44, -36, 27}, 0, {-16, 1008}, {0x8D, 0x29, 0x22, 0xFF}}},
	{{{-17, -1, 42}, 0, {-16, 1008}, {0xD0, 0x5D, 0x47, 0xFF}}},
	{{{-19, -36, 67}, 0, {-16, 1008}, {0xD2, 0x46, 0x5F, 0xFF}}},
	{{{18, -1, 42}, 0, {-16, 1008}, {0x30, 0x5D, 0x47, 0xFF}}},
	{{{21, -36, 67}, 0, {-16, 1008}, {0x2E, 0x46, 0x5F, 0xFF}}},
	{{{46, -36, 27}, 0, {-16, 1008}, {0x73, 0x29, 0x22, 0xFF}}},
	{{{40, -1, 2}, 0, {-16, 1008}, {0x65, 0x4C, 0xFB, 0xFF}}},
	{{{37, -36, -22}, 0, {-16, 1008}, {0x6B, 0x09, 0xBC, 0xFF}}},
	{{{21, -1, -35}, 0, {-16, 1008}, {0x37, 0x47, 0xA6, 0xFF}}},
	{{{1, 14, 3}, 0, {-16, 1008}, {0x00, 0x7F, 0x00, 0xFF}}},
};

Gfx shopkeeper_foot_r_mesh_layer_1_tri_0[] = {
	gsSPVertex(shopkeeper_foot_r_mesh_layer_1_vtx_0 + 0, 21, 0),
	gsSP2Triangles(0, 1, 2, 0, 3, 0, 2, 0),
	gsSP2Triangles(4, 3, 2, 0, 5, 4, 2, 0),
	gsSP2Triangles(2, 6, 5, 0, 7, 8, 9, 0),
	gsSP2Triangles(10, 8, 7, 0, 11, 10, 7, 0),
	gsSP2Triangles(12, 10, 11, 0, 12, 11, 13, 0),
	gsSP2Triangles(14, 12, 13, 0, 14, 13, 15, 0),
	gsSP2Triangles(16, 14, 15, 0, 16, 17, 14, 0),
	gsSP2Triangles(16, 18, 17, 0, 18, 19, 17, 0),
	gsSP2Triangles(18, 9, 19, 0, 9, 8, 19, 0),
	gsSP2Triangles(19, 8, 20, 0, 8, 10, 20, 0),
	gsSP2Triangles(10, 12, 20, 0, 12, 14, 20, 0),
	gsSP2Triangles(14, 17, 20, 0, 17, 19, 20, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_foot_r_mesh_layer_5_vtx_0[21] = {
	{{{1, -37, -45}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{38, -37, -23}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{47, -37, 28}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-36, -37, -23}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-45, -37, 28}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-20, -37, 68}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{21, -37, 68}, 0, {-1092, -580}, {0x00, 0x81, 0x00, 0xFF}}},
	{{{-36, -37, -23}, 0, {-1092, -580}, {0x95, 0x09, 0xBC, 0xFF}}},
	{{{-20, 0, -36}, 0, {-1092, -580}, {0xC9, 0x47, 0xA6, 0xFF}}},
	{{{1, -37, -45}, 0, {-1092, -580}, {0x00, 0x04, 0x81, 0xFF}}},
	{{{-39, 0, 2}, 0, {-1092, -580}, {0x9A, 0x4C, 0xFB, 0xFF}}},
	{{{-45, -37, 28}, 0, {-1092, -580}, {0x8C, 0x28, 0x22, 0xFF}}},
	{{{-17, 0, 43}, 0, {-1092, -580}, {0xCF, 0x5D, 0x48, 0xFF}}},
	{{{-20, -37, 68}, 0, {-1092, -580}, {0xD2, 0x45, 0x60, 0xFF}}},
	{{{19, 0, 43}, 0, {-1092, -580}, {0x31, 0x5D, 0x48, 0xFF}}},
	{{{21, -37, 68}, 0, {-1092, -580}, {0x2E, 0x45, 0x60, 0xFF}}},
	{{{47, -37, 28}, 0, {-1092, -580}, {0x74, 0x28, 0x22, 0xFF}}},
	{{{41, 0, 2}, 0, {-1092, -580}, {0x66, 0x4C, 0xFB, 0xFF}}},
	{{{38, -37, -23}, 0, {-1092, -580}, {0x6B, 0x09, 0xBC, 0xFF}}},
	{{{21, 0, -36}, 0, {-1092, -580}, {0x37, 0x47, 0xA6, 0xFF}}},
	{{{1, 15, 3}, 0, {-1092, -580}, {0x00, 0x7F, 0x00, 0xFF}}},
};

Gfx shopkeeper_foot_r_mesh_layer_5_tri_0[] = {
	gsSPVertex(shopkeeper_foot_r_mesh_layer_5_vtx_0 + 0, 21, 0),
	gsSP2Triangles(0, 1, 2, 0, 3, 0, 2, 0),
	gsSP2Triangles(4, 3, 2, 0, 5, 4, 2, 0),
	gsSP2Triangles(2, 6, 5, 0, 7, 8, 9, 0),
	gsSP2Triangles(10, 8, 7, 0, 11, 10, 7, 0),
	gsSP2Triangles(12, 10, 11, 0, 12, 11, 13, 0),
	gsSP2Triangles(14, 12, 13, 0, 14, 13, 15, 0),
	gsSP2Triangles(16, 14, 15, 0, 16, 17, 14, 0),
	gsSP2Triangles(16, 18, 17, 0, 18, 19, 17, 0),
	gsSP2Triangles(18, 9, 19, 0, 9, 8, 19, 0),
	gsSP2Triangles(19, 8, 20, 0, 8, 10, 20, 0),
	gsSP2Triangles(10, 12, 20, 0, 12, 14, 20, 0),
	gsSP2Triangles(14, 17, 20, 0, 17, 19, 20, 0),
	gsSPEndDisplayList(),
};

Vtx shopkeeper_hair_mesh_layer_1_vtx_0[3] = {
	{{{-24, -35, -76}, 0, {-1541, -24}, {0xCA, 0xF6, 0x8E, 0xFF}}},
	{{{24, -35, -76}, 0, {-1539, -22}, {0x36, 0xF6, 0x8E, 0xFF}}},
	{{{0, -81, -46}, 0, {-1229, 414}, {0x00, 0x84, 0xE6, 0xFF}}},
};

Gfx shopkeeper_hair_mesh_layer_1_tri_0[] = {
	gsSPVertex(shopkeeper_hair_mesh_layer_1_vtx_0 + 0, 3, 0),
	gsSP1Triangle(0, 1, 2, 0),
	gsSPEndDisplayList(),
};


Gfx mat_shopkeeper_sack_seam[] = {
	gsSPLoadGeometryMode(G_CULL_BACK | G_LIGHTING | G_SHADE | G_SHADING_SMOOTH | G_ZBUFFER),
	gsSPSetLights1(shopkeeper_sack_seam_lights),
	gsDPPipeSync(),
	gsDPSetCombineLERP(TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT, TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT),
	gsSPSetOtherMode(G_SETOTHERMODE_H, 4, 20, G_AD_NOISE | G_CD_MAGICSQ | G_CK_NONE | G_CYC_1CYCLE | G_PM_1PRIMITIVE | G_TC_FILT | G_TD_CLAMP | G_TF_BILERP | G_TL_TILE | G_TP_PERSP | G_TT_RGBA16),
	gsSPSetOtherMode(G_SETOTHERMODE_L, 0, 3, G_AC_NONE | G_ZS_PIXEL),
	gsSPTexture(65535, 65535, 0, 0, 1),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b, 1, shopkeeper_sack_seam_pal_rgba16),
	gsDPSetTile(0, 0, 0, 256, 5, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadTLUTCmd(5, 7),
	gsDPSetTextureImage(G_IM_FMT_CI, G_IM_SIZ_16b, 1, shopkeeper_sack_seam_ci4),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_16b, 0, 0, 7, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(7, 0, 0, 63, 2048),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_4b, 1, 0, 0, 0, G_TX_CLAMP | G_TX_NOMIRROR, 4, 0, G_TX_CLAMP | G_TX_NOMIRROR, 4, 0),
	gsDPSetTileSize(0, 0, 0, 60, 60),
	gsSPEndDisplayList(),
};

Gfx mat_shopkeeper_gameboy[] = {
	gsSPLoadGeometryMode(G_CULL_BACK | G_LIGHTING | G_SHADE | G_SHADING_SMOOTH | G_ZBUFFER),
	gsSPSetLights1(shopkeeper_gameboy_lights),
	gsDPPipeSync(),
	gsDPSetCombineLERP(TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT, TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT),
	gsSPSetOtherMode(G_SETOTHERMODE_H, 4, 20, G_AD_NOISE | G_CD_MAGICSQ | G_CK_NONE | G_CYC_1CYCLE | G_PM_1PRIMITIVE | G_TC_FILT | G_TD_CLAMP | G_TF_BILERP | G_TL_TILE | G_TP_PERSP | G_TT_RGBA16),
	gsSPSetOtherMode(G_SETOTHERMODE_L, 0, 3, G_AC_NONE | G_ZS_PIXEL),
	gsSPTexture(65535, 65535, 0, 0, 1),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b, 1, shopkeeper_gameboy_pal_rgba16),
	gsDPSetTile(0, 0, 0, 256, 5, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadTLUTCmd(5, 48),
	gsDPSetTextureImage(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 1, shopkeeper_gameboy_ci8),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 0, 0, 7, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(7, 0, 0, 2047, 256),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b, 8, 0, 0, 0, G_TX_CLAMP | G_TX_NOMIRROR, 6, 0, G_TX_CLAMP | G_TX_NOMIRROR, 6, 0),
	gsDPSetTileSize(0, 0, 0, 252, 252),
	gsSPEndDisplayList(),
};

Gfx mat_shopkeeper_shoe[] = {
	gsSPLoadGeometryMode(G_CULL_BACK | G_LIGHTING | G_SHADE | G_SHADING_SMOOTH | G_ZBUFFER),
	gsSPSetLights1(shopkeeper_shoe_lights),
	gsDPPipeSync(),
	gsDPSetCombineLERP(0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT, 0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT),
	gsSPSetOtherMode(G_SETOTHERMODE_H, 4, 20, G_AD_NOISE | G_CD_MAGICSQ | G_CK_NONE | G_CYC_1CYCLE | G_PM_1PRIMITIVE | G_TC_FILT | G_TD_CLAMP | G_TF_BILERP | G_TL_TILE | G_TP_PERSP | G_TT_NONE),
	gsSPSetOtherMode(G_SETOTHERMODE_L, 0, 3, G_AC_NONE | G_ZS_PIXEL),
	gsSPTexture(65535, 65535, 0, 0, 1),
	gsSPEndDisplayList(),
};

Gfx mat_shopkeeper_bag[] = {
	gsSPLoadGeometryMode(G_CULL_BACK | G_LIGHTING | G_SHADE | G_SHADING_SMOOTH | G_ZBUFFER),
	gsSPSetLights1(shopkeeper_bag_lights),
	gsDPPipeSync(),
	gsDPSetCombineLERP(TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT, TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT),
	gsSPSetOtherMode(G_SETOTHERMODE_H, 4, 20, G_AD_NOISE | G_CD_MAGICSQ | G_CK_NONE | G_CYC_1CYCLE | G_PM_1PRIMITIVE | G_TC_FILT | G_TD_CLAMP | G_TF_BILERP | G_TL_TILE | G_TP_PERSP | G_TT_RGBA16),
	gsSPSetOtherMode(G_SETOTHERMODE_L, 0, 3, G_AC_NONE | G_ZS_PIXEL),
	gsSPTexture(65535, 65535, 0, 0, 1),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b, 1, shopkeeper_bag_pal_rgba16),
	gsDPSetTile(0, 0, 0, 256, 5, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadTLUTCmd(5, 67),
	gsDPSetTextureImage(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 1, shopkeeper_bag_ci8),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 0, 0, 7, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(7, 0, 0, 511, 512),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b, 4, 0, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 5, 0, G_TX_WRAP | G_TX_NOMIRROR, 5, 0),
	gsDPSetTileSize(0, 0, 0, 124, 124),
	gsSPEndDisplayList(),
};

Gfx mat_shopkeeper_face_open[] = {
	gsSPLoadGeometryMode(G_CULL_BACK | G_LIGHTING | G_SHADE | G_SHADING_SMOOTH | G_ZBUFFER),
	gsSPSetLights1(shopkeeper_face_open_lights),
	gsDPPipeSync(),
	gsDPSetCombineLERP(TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT, TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT),
	gsSPSetOtherMode(G_SETOTHERMODE_H, 4, 20, G_AD_NOISE | G_CD_MAGICSQ | G_CK_NONE | G_CYC_1CYCLE | G_PM_1PRIMITIVE | G_TC_FILT | G_TD_CLAMP | G_TF_BILERP | G_TL_TILE | G_TP_PERSP | G_TT_RGBA16),
	gsSPSetOtherMode(G_SETOTHERMODE_L, 0, 3, G_AC_NONE | G_ZS_PIXEL),
	gsSPTexture(65535, 65535, 0, 0, 1),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b, 1, shopkeeper_face_open_pal_rgba16),
	gsDPSetTile(0, 0, 0, 256, 5, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadTLUTCmd(5, 49),
	gsDPSetTextureImage(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 1, shopkeeper_face_open_ci8),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 0, 0, 7, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(7, 0, 0, 511, 512),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b, 4, 0, 0, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0, G_TX_CLAMP | G_TX_MIRROR, 5, 0),
	gsDPSetTileSize(0, 0, 0, 252, 124),
	gsSPEndDisplayList(),
};

Gfx mat_shopkeeper_shoe_phong[] = {
	gsSPLoadGeometryMode(G_LIGHTING | G_SHADE | G_SHADING_SMOOTH | G_TEXTURE_GEN | G_ZBUFFER),
	gsSPSetLights1(shopkeeper_shoe_phong_lights),
	gsDPPipeSync(),
	gsDPSetCombineLERP(TEXEL0, 0, SHADE, 0, TEXEL0, 0, PRIMITIVE, 0, TEXEL0, 0, SHADE, 0, TEXEL0, 0, PRIMITIVE, 0),
	gsSPSetOtherMode(G_SETOTHERMODE_H, 4, 20, G_AD_NOISE | G_CD_MAGICSQ | G_CK_NONE | G_CYC_1CYCLE | G_PM_1PRIMITIVE | G_TC_FILT | G_TD_CLAMP | G_TF_BILERP | G_TL_TILE | G_TP_PERSP | G_TT_RGBA16),
	gsSPSetOtherMode(G_SETOTHERMODE_L, 0, 3, G_AC_NONE | G_ZS_PIXEL),
	gsSPTexture(960, 960, 0, 0, 1),
	gsDPSetPrimColor(0, 0, 255, 255, 255, 255),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b, 1, shopkeeper_tst__pal_rgba16),
	gsDPSetTile(0, 0, 0, 256, 5, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadTLUTCmd(5, 2),
	gsDPSetTextureImage(G_IM_FMT_CI, G_IM_SIZ_16b, 1, shopkeeper_tst__ci4),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_16b, 0, 0, 7, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(7, 0, 0, 63, 2048),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_4b, 1, 0, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 4, 0, G_TX_WRAP | G_TX_NOMIRROR, 4, 0),
	gsDPSetTileSize(0, 0, 0, 60, 60),
	gsSPEndDisplayList(),
};

Gfx mat_shopkeeper_face_closed[] = {
	gsSPLoadGeometryMode(G_CULL_BACK | G_LIGHTING | G_SHADE | G_SHADING_SMOOTH | G_ZBUFFER),
	gsSPSetLights1(shopkeeper_face_closed_lights),
	gsDPPipeSync(),
	gsDPSetCombineLERP(TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT, TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT),
	gsSPSetOtherMode(G_SETOTHERMODE_H, 4, 20, G_AD_NOISE | G_CD_MAGICSQ | G_CK_NONE | G_CYC_1CYCLE | G_PM_1PRIMITIVE | G_TC_FILT | G_TD_CLAMP | G_TF_BILERP | G_TL_TILE | G_TP_PERSP | G_TT_RGBA16),
	gsSPSetOtherMode(G_SETOTHERMODE_L, 0, 3, G_AC_NONE | G_ZS_PIXEL),
	gsSPTexture(65535, 65535, 0, 0, 1),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b, 1, shopkeeper_face_closed_pal_rgba16),
	gsDPSetTile(0, 0, 0, 256, 5, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadTLUTCmd(5, 47),
	gsDPSetTextureImage(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 1, shopkeeper_face_closed_ci8),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 0, 0, 7, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(7, 0, 0, 511, 512),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b, 4, 0, 0, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0, G_TX_CLAMP | G_TX_MIRROR, 5, 0),
	gsDPSetTileSize(0, 0, 0, 252, 124),
	gsSPEndDisplayList(),
};

Gfx mat_shopkeeper_face_lift[] = {
	gsSPLoadGeometryMode(G_CULL_BACK | G_LIGHTING | G_SHADE | G_SHADING_SMOOTH | G_ZBUFFER),
	gsSPSetLights1(shopkeeper_face_lift_lights),
	gsDPPipeSync(),
	gsDPSetCombineLERP(TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT, TEXEL0, 0, SHADE, 0, 0, 0, 0, ENVIRONMENT),
	gsSPSetOtherMode(G_SETOTHERMODE_H, 4, 20, G_AD_NOISE | G_CD_MAGICSQ | G_CK_NONE | G_CYC_1CYCLE | G_PM_1PRIMITIVE | G_TC_FILT | G_TD_CLAMP | G_TF_BILERP | G_TL_TILE | G_TP_PERSP | G_TT_RGBA16),
	gsSPSetOtherMode(G_SETOTHERMODE_L, 0, 3, G_AC_NONE | G_ZS_PIXEL),
	gsSPTexture(65535, 65535, 0, 0, 1),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b, 1, shopkeeper_face_lift_pal_rgba16),
	gsDPSetTile(0, 0, 0, 256, 5, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadTLUTCmd(5, 50),
	gsDPSetTextureImage(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 1, shopkeeper_face_lift_ci8),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b_LOAD_BLOCK, 0, 0, 7, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(7, 0, 0, 511, 512),
	gsDPSetTile(G_IM_FMT_CI, G_IM_SIZ_8b, 4, 0, 0, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0, G_TX_CLAMP | G_TX_MIRROR, 5, 0),
	gsDPSetTileSize(0, 0, 0, 252, 124),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_arm_l_mesh_layer_1[] = {
	gsSPDisplayList(mat_shopkeeper_sack_seam),
	gsSPDisplayList(shopkeeper_arm_l_mesh_layer_1_tri_0),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_gameboy_dl_mesh_layer_1[] = {
	gsSPDisplayList(mat_shopkeeper_gameboy),
	gsSPDisplayList(shopkeeper_gameboy_dl_mesh_layer_1_tri_0),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_arm_r_mesh_layer_1[] = {
	gsSPDisplayList(mat_shopkeeper_sack_seam),
	gsSPDisplayList(shopkeeper_arm_r_mesh_layer_1_tri_0),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_money_bag_mesh_layer_1[] = {
	gsSPDisplayList(mat_shopkeeper_shoe),
	gsSPDisplayList(shopkeeper_money_bag_mesh_layer_1_tri_0),
	gsSPDisplayList(mat_shopkeeper_bag),
	gsSPDisplayList(shopkeeper_money_bag_mesh_layer_1_tri_1),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_money_bag2_skinned_mesh_layer_1[] = {
	gsSPDisplayList(mat_shopkeeper_bag),
	gsSPDisplayList(shopkeeper_money_bag2_skinned_mesh_layer_1_tri_0),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_money_bag2_mesh_layer_1[] = {
	gsSPDisplayList(mat_shopkeeper_bag),
	gsSPDisplayList(shopkeeper_money_bag2_mesh_layer_1_tri_0),
	gsSPDisplayList(shopkeeper_money_bag2_mesh_layer_1_tri_1),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_body_dl_mesh_layer_1[] = {
	gsSPDisplayList(mat_shopkeeper_sack_seam),
	gsSPDisplayList(shopkeeper_body_dl_mesh_layer_1_tri_0),
	gsSPDisplayList(mat_shopkeeper_face_open),
	gsSPDisplayList(shopkeeper_body_dl_mesh_layer_1_tri_1),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_body_dl_mesh_layer_1_opt_1[] = {
	gsSPDisplayList(mat_shopkeeper_sack_seam),
	gsSPDisplayList(shopkeeper_body_dl_mesh_layer_1_tri_0),
	gsSPDisplayList(mat_shopkeeper_face_closed),
	gsSPDisplayList(shopkeeper_body_dl_mesh_layer_1_tri_1),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_body_dl_mesh_layer_1_opt_2[] = {
	gsSPDisplayList(mat_shopkeeper_sack_seam),
	gsSPDisplayList(shopkeeper_body_dl_mesh_layer_1_tri_0),
	gsSPDisplayList(mat_shopkeeper_face_lift),
	gsSPDisplayList(shopkeeper_body_dl_mesh_layer_1_tri_1),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_foot_l_mesh_layer_1[] = {
	gsSPDisplayList(mat_shopkeeper_shoe),
	gsSPDisplayList(shopkeeper_foot_l_mesh_layer_1_tri_0),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_foot_l_mesh_layer_5[] = {
	gsSPDisplayList(mat_shopkeeper_shoe_phong),
	gsSPDisplayList(shopkeeper_foot_l_mesh_layer_5_tri_0),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_foot_r_mesh_layer_1[] = {
	gsSPDisplayList(mat_shopkeeper_shoe),
	gsSPDisplayList(shopkeeper_foot_r_mesh_layer_1_tri_0),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_foot_r_mesh_layer_5_with_revert[] = {
	gsSPDisplayList(mat_shopkeeper_shoe_phong),
	gsSPDisplayList(shopkeeper_foot_r_mesh_layer_5_tri_0),
	gsDPPipeSync(),
	gsSPSetGeometryMode(G_LIGHTING),
	gsSPClearGeometryMode(G_TEXTURE_GEN),
	gsDPSetCombineLERP(0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT, 0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT),
	gsSPTexture(65535, 65535, 0, 0, 0),
	gsDPSetEnvColor(255, 255, 255, 255),
	gsDPSetAlphaCompare(G_AC_NONE),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b_LOAD_BLOCK, 1, 0),
	gsDPSetTile(G_IM_FMT_RGBA, G_IM_SIZ_16b_LOAD_BLOCK, 0, 0, 7, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP  | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(7, 0, 0, 1023, 256),
	gsDPSetTile(G_IM_FMT_RGBA, G_IM_SIZ_16b, 8, 0, 0, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0),
	gsDPSetTileSize(0, 0, 0, 124, 124),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b_LOAD_BLOCK, 1, 0),
	gsDPSetTile(G_IM_FMT_RGBA, G_IM_SIZ_16b_LOAD_BLOCK, 0, 256, 6, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(6, 0, 0, 1023, 256),
	gsDPSetTile(G_IM_FMT_RGBA, G_IM_SIZ_16b, 8, 256, 1, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0),
	gsDPSetTileSize(1, 0, 0, 124, 124),
	gsSPEndDisplayList(),
};

Gfx shopkeeper_hair_mesh_layer_1_with_revert[] = {
	gsSPDisplayList(mat_shopkeeper_sack_seam),
	gsSPDisplayList(shopkeeper_hair_mesh_layer_1_tri_0),
	gsDPPipeSync(),
	gsSPSetGeometryMode(G_LIGHTING),
	gsSPClearGeometryMode(G_TEXTURE_GEN),
	gsDPSetCombineLERP(0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT, 0, 0, 0, SHADE, 0, 0, 0, ENVIRONMENT),
	gsSPTexture(65535, 65535, 0, 0, 0),
	gsDPSetEnvColor(255, 255, 255, 255),
	gsDPSetAlphaCompare(G_AC_NONE),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b_LOAD_BLOCK, 1, 0),
	gsDPSetTile(G_IM_FMT_RGBA, G_IM_SIZ_16b_LOAD_BLOCK, 0, 0, 7, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP  | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(7, 0, 0, 1023, 256),
	gsDPSetTile(G_IM_FMT_RGBA, G_IM_SIZ_16b, 8, 0, 0, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0),
	gsDPSetTileSize(0, 0, 0, 124, 124),
	gsDPSetTextureImage(G_IM_FMT_RGBA, G_IM_SIZ_16b_LOAD_BLOCK, 1, 0),
	gsDPSetTile(G_IM_FMT_RGBA, G_IM_SIZ_16b_LOAD_BLOCK, 0, 256, 6, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0, G_TX_WRAP | G_TX_NOMIRROR, 0, 0),
	gsDPLoadBlock(6, 0, 0, 1023, 256),
	gsDPSetTile(G_IM_FMT_RGBA, G_IM_SIZ_16b, 8, 256, 1, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0, G_TX_CLAMP | G_TX_NOMIRROR, 5, 0),
	gsDPSetTileSize(1, 0, 0, 124, 124),
	gsSPEndDisplayList(),
};

