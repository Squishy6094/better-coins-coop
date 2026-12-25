#include <ultra64.h>
#include "sm64.h"
#include "behavior_data.h"
#include "model_ids.h"
#include "seq_ids.h"
#include "dialog_ids.h"
#include "segment_symbols.h"
#include "level_commands.h"

#include "game/level_update.h"

#include "levels/scripts.h"

#include "make_const_nonconst.h"
#include "levels/master_cap_stage/header.h"

/* Fast64 begin persistent block [scripts] */
/* Fast64 end persistent block [scripts] */

const LevelScript level_master_cap_stage_entry[] = {
	INIT_LEVEL(),
	LOAD_MIO0(0x07, _master_cap_stage_segment_7SegmentRomStart, _master_cap_stage_segment_7SegmentRomEnd), 
	LOAD_MIO0(0x0A, _ccm_skybox_mio0SegmentRomStart, _ccm_skybox_mio0SegmentRomEnd), 
	ALLOC_LEVEL_POOL(),
	MARIO(MODEL_MARIO, 0x00000001, bhvMario), 
	/* Fast64 begin persistent block [level commands] */
	/* Fast64 end persistent block [level commands] */

	AREA(1, master_cap_stage_area_1),
		WARP_NODE(0x0A, LEVEL_CASTLE_GROUNDS, 0x01, 0x0A, WARP_NO_CHECKPOINT),
		WARP_NODE(0xF0, LEVEL_CASTLE_GROUNDS, 0x01, 0x0A, WARP_NO_CHECKPOINT),
		WARP_NODE(0xF1, LEVEL_CASTLE_GROUNDS, 0x01, 0x0A, WARP_NO_CHECKPOINT),
		OBJECT(MODEL_NONE, -9000, 100, -1500, 0, 0, 0, 0x00000000, bhvHowlingWind),
		MARIO_POS(0x01, 90, -8700, 200, -900),
		OBJECT(MODEL_NONE, 1900, 4000, -6100, 0, 135, 0, 0x00000000, bhvMasterCapSwitch),
		OBJECT(E_MODEL_PURPLE_SWITCH, -7000, 2100, -5100, 0, 0, 0, 0x00000000, bhvFloorSwitchHiddenObjects),
		OBJECT(E_MODEL_SCARECROW, 3700, 700, 3900, 0, 0, 0, 0x00000000, bhvMasterCapScarecrow),
		OBJECT(E_MODEL_PARADISE_SLIDING_PLATFORM, -7300, 3700, -3450, 0, 0, 0, 0x00000000, bhvParadiseSlidingPlatform),
		OBJECT(MODEL_NONE, -8700, 200, -900, 0, 90, 0, 0x000A0000, bhvSpinAirborneWarp),
		TERRAIN(master_cap_stage_area_1_collision),
		MACRO_OBJECTS(master_cap_stage_area_1_macro_objs),
		STOP_MUSIC(0),
		TERRAIN_TYPE(TERRAIN_STONE),
		/* Fast64 begin persistent block [area commands] */
		/* Fast64 end persistent block [area commands] */
	END_AREA(),
	FREE_LEVEL_POOL(),
	MARIO_POS(0x01, 90, -8700, 200, -900),
	CALL(0, lvl_init_or_update),
	CALL_LOOP(1, lvl_init_or_update),
	CLEAR_LEVEL(),
	SLEEP_BEFORE_EXIT(1),
	EXIT(),
};