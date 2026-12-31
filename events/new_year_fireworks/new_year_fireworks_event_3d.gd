extends Node3D
## 12/31→1/1 신년 불꽃놀이 이벤트 통합 컨트롤러 (격리 모듈: events/new_year_fireworks/)
## - 광장 불꽃놀이 박스 클릭 / 12/31 23:59:50 자동 카운트다운 / F6 디버그 토글 지원
## - 플레이어 + 광장 NPC 원형 집결(산 방향 정렬) & 하늘 70% / 광장·NPC 30% 카메라 전환·완전 복구
## - 0초 1/1 전환 · 4개국어(ko/ja/en/zh) 신년 배너 자동 페이드아웃 · 3~5발 랜덤 사이클 & streak 기반 중간 정적 연출

const FireworksAudioPoolScript = preload("res://events/new_year_fireworks/fireworks_audio_pool.gd")
const FireworksBoxScript = preload("res://events/new_year_fireworks/fireworks_box_interactable_3d.gd")
const FireworksVfxScript = preload("res://events/new_year_fireworks/fireworks_vfx_3d.gd")
const PhotoCameraPitchController3D = preload("res://scenes/world_3d/components/photo_camera_pitch_controller_3d.gd")
const RegionCountryHelper = preload("res://scripts/modules/region_country_helper.gd")

signal direct_viewing_changed(active: bool)

enum EventState {
	IDLE,
	COUNTDOWN,
	NEW_YEAR_TRANSITION,
	FIREWORKS_SHOW,
}

enum ShowPhase {
	SHOW_IDLE,
	LAUNCHING_CYCLE,
	INTER_CYCLE_GAP,
	PAUSE_SETTLE,
	PAUSE_SILENCE,
	SHOW_DRAINING,
}

# 남쪽 흙길(X∈[-1.20, +1.20], Z>=6.0)-광장 돌 테두리(R=5.62) 접점 우측 여백 배치
# (이동 통로·LogBench_SW/SE 양방향 착석·신사·남쪽 토리이·관목 히트박스 간섭 0)
const PLAZA_BOX_POS: Vector3 = Vector3(1.80, 0.0, 5.78)
const BOX_GATE_COUNTDOWN_START_HOUR: int = 23
const BOX_GATE_COUNTDOWN_START_MINUTE: int = 59
const BOX_GATE_BEFORE_WINDOW: String = "before_window"
const BOX_GATE_COUNTDOWN_OPEN: String = "countdown_open"
const BOX_GATE_ARMED: String = "armed"
const BOX_GATE_IN_PROGRESS: String = "in_progress"
const BOX_GATE_ENDED: String = "ended"
const BOX_GATE_DEBUG_BYPASS: String = "debug_f6"
const BOX_GATE_ARMED_FALLBACK_I18N: Dictionary = {
	"ko": "새해 카운트다운 대기 중이에요! 23시 59분 50초에 자동으로 시작돼요.",
	"ja": "年越しカウントダウン待機中です！23時59分50秒に自動で始まります。",
	"en": "New Year Countdown is ready! It will start automatically at 23:59:50.",
	"zh": "新年倒计时已进入等待状态！将在23:59:50自动开始。",
}
const GATHER_CENTER: Vector3 = Vector3(0.0, 0.062, 0.20)
const GATHER_RADIUS: float = 3.20
const MOUNTAIN_LOOK_TARGET: Vector3 = Vector3(0.0, 6.0, -40.0)
const GATHER_ORDER: PackedStringArray = [
	"chiikawa",
	"hachiware",
	"usagi",
	"rakko",
	"shisa",
	"kani",
	"kurimanju",
	"momonga",
]

# 카메라 구도: 하늘 약 70% / 광장·NPC·산 실루엣 약 30% (세로 9:16 & 가로 16:9 공통 대응)
const FIREWORKS_CAM_POS: Vector3 = Vector3(0.0, 2.25, 12.80)
const FIREWORKS_CAM_LOOK: Vector3 = Vector3(0.0, 11.75, -27.20)
const FIREWORKS_CAM_FOV: float = 58.0

const COUNTDOWN_TOTAL_SEC: float = 10.0
const BANNER_FADE_IN_SEC: float = 0.20
const BANNER_HOLD_SEC: float = 0.90
const BANNER_FADE_OUT_SEC: float = 0.45
const TRANSITION_HOLD_SEC: float = 1.65
const CLAP_DURATION_SEC: float = 3.0
const CLAP_ANIM_NAME: String = "Clap"
const SHOW_TOTAL_SEC: float = 600.0
const DIRECT_VIEW_DURATION_SEC: float = 30.0
const FIRST_CYCLE_DELAY_SEC: float = 0.10

# 백그라운드 하늘 시야 판정 · SSOT 타임라인 · VFX 링 버퍼(스터터 방지) · 오디오 dB 동적 연동 상수
const BACKGROUND_AUDIO_ATTEN_DB: float = -12.0
const SKY_AUDIO_SMOOTH_RATE: float = 5.0
const RING_BUFFER_CAPACITY: int = 4
const MAX_LINGER_SEC: float = 2.2
const RING_BUFFER_MAX_AGE_SEC: float = MAX_LINGER_SEC
const MAX_VISUAL_SPAWNS_PER_FRAME: int = 1
const OUTDOOR_CONTINUITY_ZONES: PackedStringArray = ["yard", "farm", "north"]
const PATTERN_INTENSITY_WEIGHTS: Dictionary = {
	"pop1": 1.02,
	"pop2": 1.08,
	"pop2_2": 1.14,
	"pop3_2": 1.18,
	"curtain_cascade": 1.18,
	"crackle_bloom": 1.14,
}
const BOX_PROMPT_MAX_DIST_XZ: float = 3.20
const BOX_PROMPT_DRIFT_CANCEL_XZ: float = 0.35
const CENTRAL_MOUNTAIN_ANCHOR_NAME: String = "CentralMountainSkyAnchor"
const CENTRAL_MOUNTAIN_WORLD_ANCHOR: Vector3 = Vector3(0.0, 0.0, -37.2)
const SKY_SPAWN_LOCAL_OFFSETS: Array[Vector3] = [
	Vector3(-6.5, 22.0, 0.0),
	Vector3(0.0, 22.5, 0.0),
	Vector3(6.5, 22.0, 0.0),
	Vector3(0.0, 26.8, 0.0),
]
const SKY_SPAWN_SAMPLE_POINTS: Array[Vector3] = [
	Vector3(-6.5, 22.0, -37.2),
	Vector3(0.0, 22.5, -37.2),
	Vector3(6.5, 22.0, -37.2),
	Vector3(0.0, 26.8, -37.2),
]

# 사이클 랜덤화(3~5발 · 길이별 커튼/윌로우 할당 · 잔여 슬롯 가중치 랜덤 배분)
const CYCLE_MIN_SHELLS: int = 3
const CYCLE_MAX_SHELLS: int = 5
const CURTAIN_WILLOW_STYLES: PackedStringArray = [
	"curtain_cascade",
	"pop3_2",
]
const NON_CURTAIN_STYLES: PackedStringArray = [
	"pop1",
	"pop2",
	"pop2_2",
	"crackle_bloom",
]
# sparkle 화이트리스트 유지: curtain_cascade · pop3_2 · crackle_bloom 3종만 true
const SPARKLE_WHITELIST_STYLES: PackedStringArray = [
	"crackle_bloom",
	"curtain_cascade",
	"pop3_2",
]
const CURTAIN_WILLOW_WEIGHTS: Dictionary = {
	"curtain_cascade": 0.52,
	"pop3_2": 0.48,
}
const NON_CURTAIN_STYLE_WEIGHTS: Dictionary = {
	"pop1": 0.25,
	"pop2": 0.24,
	"pop2_2": 0.27,
	"crackle_bloom": 0.24,
}
const STYLE_PALETTES: Dictionary = {
	"pop1": ["vivid_orange_coral", "deep_purple_gold", "lime_chartreuse_gold"],
	"pop2": ["deep_purple_gold", "vivid_orange_coral", "lime_chartreuse_gold"],
	"pop2_2": ["pop2_2_lime_violet_orange"],
	"pop3_2": ["willow_gold_amber", "willow_rose_gold"],
	"curtain_cascade": ["curtain_rose_violet_gold"],
	"crackle_bloom": ["crackle_gold_white"],
}

# 연속 무정적 사이클(streak) 기반 확률 정적(1.0~1.5초) & 사이클 내/간 리듬 분리
const PAUSE_PROB_STREAK_1: float = 0.12
const PAUSE_PROB_STREAK_2: float = 0.60
const PAUSE_PROB_STREAK_3: float = 1.00
const PAUSE_DURATION_MIN_SEC: float = 1.0
const PAUSE_DURATION_MAX_SEC: float = 1.5

# 10분(600초) 연출 종료 시점 공통 2컷 마무리 대화창 (KO/EN/JA/ZH, 미지원 로케일 EN->KO 폴백)
const CLOSING_DIALOGUE_ID: String = "new_year_fireworks_closing_2027"
const CLOSING_MESSAGES_I18N: Array[Dictionary] = [
	{
		"ko": "2026년, 좋은 한 해였든 좋지 않은 한 해였든 버티고 지내시느라 고생하셨습니다.",
		"en": "Whether 2026 was kind or tough, thank you for holding on and getting through.",
		"ja": "良い年でもそうでない年でも、2026年を耐えて過ごされたあなたへお疲れさま。",
		"zh": "无论2026年是顺遂还是艰难，辛苦你撑过并走到了现在。",
	},
	{
		"ko": "새해엔 더 좋은 일들이 가득하길 바라며, 2027년도 힘차게 응원합니다!",
		"en": "Wishing you brighter days ahead—here's to a strong 2027!",
		"ja": "新しい年に素敵なことが増えますように、2027年も応援しています！",
		"zh": "愿新的一年有更多好事发生，2027年也为你加油！",
	},
]
const PAUSE_SETTLE_BUFFER_SEC: float = 0.15
const PAUSE_SETTLE_MAX_WAIT_SEC: float = 6.0
const INTRA_CYCLE_DELAY_MIN_SEC: float = 0.75
const INTRA_CYCLE_DELAY_MAX_SEC: float = 1.02
const INTRA_CYCLE_LEN5_TWO_CURTAIN_MIN_SEC: float = 1.16
const INTRA_CYCLE_LEN5_TWO_CURTAIN_MAX_SEC: float = 1.28
const INTER_CYCLE_BEAT_MIN_SEC: float = 2.40
const INTER_CYCLE_BEAT_MAX_SEC: float = 2.95

var _town: Node3D = null
var _plaza_root: Node3D = null
var _box: Node3D = null
var _audio_pool: Node = null
var _vfx: Node3D = null
var _mountain_anchor: Marker3D = null
var _rng: RandomNumberGenerator = RandomNumberGenerator.new()

var _state: EventState = EventState.IDLE
var _is_debug_session: bool = false
var _force_box_visible: bool = false
var _is_viewing_active: bool = false
var _direct_view_auto_exit_enabled: bool = false
var _direct_view_elapsed_sec: float = 0.0
var _countdown_remaining: float = 0.0
var _last_countdown_int: int = -1
var _state_elapsed: float = 0.0
var _auto_triggered_for_eve: bool = false
var _countdown_armed_for_eve: bool = false
var _auto_bg_started_for_midnight: bool = false
var _clock_poll_accum: float = 0.0
var _simulated_new_year_clock: bool = false
var _clap_active: bool = false
var _clap_remaining_sec: float = 0.0
# F6·실제 신년 이벤트 공통 1회 종료 대화창 트리거 가드 및 진단
var _closing_dialogue_triggered_for_run: bool = false
var _closing_dialogue_trigger_count: int = 0
var _closing_dialogue_last_source: String = ""
var _closing_dialogue_trigger_stage: String = ""
var _active_run_source: String = ""
var _last_box_gate_state: String = ""
var _last_box_gate_message: String = ""

# 백그라운드 하늘 시야·SSOT 타임라인·VFX 링 버퍼·오디오 dB 스무딩 상태 (제야의 종 더킹 우선 양보)
var _camera_looking_at_sky: bool = false
var _vfx_gated_visible: bool = false
var _indoor_blocked: bool = false
var _persistent_host_active: bool = false
var _persistent_host_reparenting: bool = false
var _preserve_session_on_detach: bool = false
var _active_zone_id: String = "yard"
var _active_zone_node: Node3D = null
var _last_launch_world_pos: Vector3 = Vector3.ZERO
var _last_apex_world_pos: Vector3 = Vector3.ZERO
var _sky_audio_offset_db: float = 0.0
var _sky_audio_target_offset_db: float = 0.0
var _timeline_events: Array[Dictionary] = [] # SSOT: firework_id, launch_t, burst_t, pop_audio_t, sparkle_audio_t, pattern_type
var _next_firework_id: int = 1
var _timeline_events_created: int = 0
var _sky_cue_ring_buffer: Array[Dictionary] = []
var _ring_buffer_write_idx: int = 0
var _ring_buffer_total_enqueued: int = 0
var _ring_buffer_total_drained: int = 0
var _ring_buffer_expired_count: int = 0
var _ring_buffer_ascent_sync_count: int = 0
var _ring_buffer_burst_snap_count: int = 0
var _visual_spawns_this_frame: int = 0
var _max_visual_spawns_per_frame_observed: int = 0
var _last_vfx_sync_beat_error_sec: float = 0.0
var _last_audio_bus_level_norm: float = 0.0
var _last_audio_reactive_intensity: float = 1.0
var _last_active_slot_db: float = -12.0
var _bg_pending_audio: Array[Dictionary] = []
var _next_bg_cue_id: int = 1
var _slot_audio_track: Dictionary = {} # slot_idx -> {"started_msec": int, "base_db": float}
var _bell_ducking_active_last: bool = false

# 광장 폭죽 상자 선택 프롬프트('새해 카운트다운') 상태
var _box_selected: bool = false
var _box_selected_anchor_pos: Vector3 = Vector3.ZERO
var _box_prompt_layer: CanvasLayer = null
var _box_prompt_btn: Button = null

# 시계/BGM 세션 스냅샷(600초 전체 수명) vs 직관 집결 스냅샷(직관 진입/해제 수명) 분리
var _clock_snapshot: Dictionary = {}

# 랜덤 사이클 & 확률 정적 상태
var _show_phase: ShowPhase = ShowPhase.SHOW_IDLE
var _active_cycle_cues: Array[Dictionary] = []
var _active_cycle_idx: int = 0
var _slot_wait_sec: float = 0.0
var _inter_cycle_wait_sec: float = 0.0
var _non_pause_streak: int = 0
var _pause_remaining_sec: float = 0.0
var _pause_target_sec: float = 0.0
var _pause_settle_elapsed: float = 0.0
var _pause_settle_clear_elapsed: float = 0.0
var _pause_active_start_t: float = 0.0
var _pending_pause_trigger_streak: int = 0
var _last_launch_x: float = 999.0

# 사이클·정적 진단 기록 (clear_all() 시에도 조회 가능, 다음 쇼 시작/reset_cycle_diagnostics()에서 초기화)
var _cycle_history: Array[Dictionary] = []
var _pause_history: Array[Dictionary] = []
var _max_streak_observed: int = 0
var _total_launched_shells: int = 0
var _last_launch_elapsed_sec: float = -1.0
var _launched_style_counts: Dictionary = {
	"pop1": 0,
	"pop2": 0,
	"pop2_2": 0,
	"pop3_2": 0,
	"curtain_cascade": 0,
	"crackle_bloom": 0,
}

var _snapshot: Dictionary = {}

# 이벤트 전용 경량 오버레이 UI (기존 HUD/Toast 레이아웃 무변경, layer=32)
var _overlay_layer: CanvasLayer = null
var _overlay_root: Control = null
var _countdown_box: VBoxContainer = null
var _countdown_number_label: Label = null
var _countdown_sub_label: Label = null
var _banner_box: VBoxContainer = null
var _banner_title_label: Label = null
var _banner_sub_label: Label = null
var _countdown_tween: Tween = null
var _banner_tween: Tween = null


func _ready() -> void:
	_rng.randomize()


func _enter_tree() -> void:
	if _town != null and is_instance_valid(_town):
		_connect_signals()


func setup(town_node: Node3D, plaza_root: Node3D) -> void:
	_rng.randomize()
	_town = town_node
	_active_zone_id = "yard"
	_active_zone_node = town_node
	_plaza_root = plaza_root
	_ensure_submodules()
	_ensure_overlay_ui()
	_connect_signals()
	if _town != null and is_instance_valid(_town):
		var player_node: Node = _town.get("_player") as Node
		if player_node == null:
			player_node = _town.get_node_or_null("Player3D")
		if player_node != null and is_instance_valid(player_node):
			PhotoCameraPitchController3D.get_or_attach(player_node)
	sync_box_availability()


func _ensure_submodules() -> void:
	if _audio_pool == null or not is_instance_valid(_audio_pool):
		var ap := Node.new()
		ap.name = "FireworksAudioPool"
		ap.set_script(FireworksAudioPoolScript)
		add_child(ap)
		_audio_pool = ap

	if _mountain_anchor == null or not is_instance_valid(_mountain_anchor):
		var existing_anchor: Node = get_node_or_null(CENTRAL_MOUNTAIN_ANCHOR_NAME)
		if existing_anchor is Marker3D and is_instance_valid(existing_anchor):
			_mountain_anchor = existing_anchor as Marker3D
		else:
			var anchor := Marker3D.new()
			anchor.name = CENTRAL_MOUNTAIN_ANCHOR_NAME
			anchor.position = CENTRAL_MOUNTAIN_WORLD_ANCHOR
			add_child(anchor)
			_mountain_anchor = anchor
	_mountain_anchor.position = CENTRAL_MOUNTAIN_WORLD_ANCHOR

	if _vfx == null or not is_instance_valid(_vfx):
		var vfx := Node3D.new()
		vfx.name = "FireworksVfx3D"
		vfx.set_script(FireworksVfxScript)
		add_child(vfx)
		_vfx = vfx
		if _vfx.has_method("bind_audio_pool"):
			_vfx.call("bind_audio_pool", _audio_pool, FIREWORKS_CAM_POS)

	if _box == null or not is_instance_valid(_box):
		var box := Node3D.new()
		box.name = "PlazaFireworksBox"
		box.set_script(FireworksBoxScript)
		box.position = PLAZA_BOX_POS
		box.add_to_group("central_plaza_protected")
		var parent_node: Node3D = _plaza_root if (_plaza_root != null and is_instance_valid(_plaza_root)) else self
		parent_node.add_child(box)
		if box.has_signal("box_triggered"):
			box.connect("box_triggered", _on_fireworks_box_triggered)
		_box = box


func _ensure_overlay_ui() -> void:
	if _overlay_layer != null and is_instance_valid(_overlay_layer):
		return
	var cl := CanvasLayer.new()
	cl.name = "NewYearFireworksOverlay"
	cl.layer = 32
	cl.visible = false
	add_child(cl)
	_overlay_layer = cl

	var root := Control.new()
	root.name = "OverlayRoot"
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cl.add_child(root)
	_overlay_root = root

	# 10초 카운트다운 표시 (상단 중앙)
	var cd_box := VBoxContainer.new()
	cd_box.name = "CountdownBox"
	cd_box.anchor_left = 0.08
	cd_box.anchor_right = 0.92
	cd_box.anchor_top = 0.14
	cd_box.anchor_bottom = 0.36
	cd_box.alignment = BoxContainer.ALIGNMENT_CENTER
	cd_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cd_box.visible = false
	root.add_child(cd_box)
	_countdown_box = cd_box

	var cd_num := Label.new()
	cd_num.name = "CountdownNumber"
	cd_num.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cd_num.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	cd_num.add_theme_font_size_override("font_size", 82)
	cd_num.add_theme_color_override("font_color", Color(1.0, 0.95, 0.72, 1.0))
	cd_num.add_theme_color_override("font_outline_color", Color(0.24, 0.14, 0.08, 0.92))
	cd_num.add_theme_constant_override("outline_size", 10)
	cd_num.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cd_box.add_child(cd_num)
	_countdown_number_label = cd_num

	var cd_sub := Label.new()
	cd_sub.name = "CountdownSubtitle"
	cd_sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cd_sub.add_theme_font_size_override("font_size", 24)
	cd_sub.add_theme_color_override("font_color", Color(1.0, 0.97, 0.90, 0.96))
	cd_sub.add_theme_color_override("font_outline_color", Color(0.18, 0.14, 0.24, 0.88))
	cd_sub.add_theme_constant_override("outline_size", 6)
	cd_sub.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cd_box.add_child(cd_sub)
	_countdown_sub_label = cd_sub

	# 신년 축하 문구 배너 (상단 중앙)
	var b_box := VBoxContainer.new()
	b_box.name = "NewYearBannerBox"
	b_box.anchor_left = 0.06
	b_box.anchor_right = 0.94
	b_box.anchor_top = 0.11
	b_box.anchor_bottom = 0.30
	b_box.alignment = BoxContainer.ALIGNMENT_CENTER
	b_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b_box.visible = false
	root.add_child(b_box)
	_banner_box = b_box

	var b_title := Label.new()
	b_title.name = "NewYearTitle"
	b_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	b_title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	b_title.add_theme_font_size_override("font_size", 42)
	b_title.add_theme_color_override("font_color", Color(1.0, 0.94, 0.66, 1.0))
	b_title.add_theme_color_override("font_outline_color", Color(0.28, 0.14, 0.10, 0.94))
	b_title.add_theme_constant_override("outline_size", 9)
	b_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b_box.add_child(b_title)
	_banner_title_label = b_title

	var b_sub := Label.new()
	b_sub.name = "NewYearSubtitle"
	b_sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	b_sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	b_sub.add_theme_font_size_override("font_size", 22)
	b_sub.add_theme_color_override("font_color", Color(1.0, 0.97, 0.92, 0.95))
	b_sub.add_theme_color_override("font_outline_color", Color(0.16, 0.14, 0.24, 0.86))
	b_sub.add_theme_constant_override("outline_size", 5)
	b_sub.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b_box.add_child(b_sub)
	_banner_sub_label = b_sub

	_ensure_box_prompt_ui()
	_refresh_localized_ui()


func _ensure_box_prompt_ui() -> void:
	if _box_prompt_layer != null and is_instance_valid(_box_prompt_layer):
		return
	var pl := CanvasLayer.new()
	pl.name = "FireworksBoxPromptLayer"
	pl.layer = 31
	pl.visible = false
	add_child(pl)
	_box_prompt_layer = pl

	var root := Control.new()
	root.name = "PromptRoot"
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pl.add_child(root)

	var btn := Button.new()
	btn.name = "NewYearCountdownButton"
	btn.focus_mode = Control.FOCUS_NONE
	btn.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	btn.offset_left = -136.0
	btn.offset_right = 136.0
	btn.offset_top = -154.0
	btn.offset_bottom = -96.0
	btn.custom_minimum_size = Vector2(220.0, 56.0)
	btn.add_theme_font_size_override("font_size", 22)
	btn.add_theme_color_override("font_color", Color(0.27, 0.19, 0.14, 1.0))
	btn.add_theme_color_override("font_hover_color", Color(0.20, 0.13, 0.09, 1.0))
	btn.add_theme_color_override("font_pressed_color", Color(0.20, 0.13, 0.09, 1.0))
	var sb_n := StyleBoxFlat.new()
	sb_n.bg_color = Color(0.995, 0.972, 0.915, 0.97)
	sb_n.border_width_left = 3
	sb_n.border_width_top = 3
	sb_n.border_width_right = 3
	sb_n.border_width_bottom = 3
	sb_n.border_color = Color(0.84, 0.34, 0.28, 0.92)
	sb_n.corner_radius_top_left = 26
	sb_n.corner_radius_top_right = 26
	sb_n.corner_radius_bottom_left = 26
	sb_n.corner_radius_bottom_right = 26
	sb_n.content_margin_left = 22.0
	sb_n.content_margin_right = 22.0
	sb_n.content_margin_top = 10.0
	sb_n.content_margin_bottom = 10.0
	sb_n.shadow_color = Color(0.18, 0.11, 0.08, 0.22)
	sb_n.shadow_size = 6
	sb_n.shadow_offset = Vector2(0.0, 3.0)
	var sb_h := sb_n.duplicate() as StyleBoxFlat
	sb_h.bg_color = Color(1.0, 0.94, 0.80, 1.0)
	sb_h.border_color = Color(0.76, 0.26, 0.20, 1.0)
	btn.add_theme_stylebox_override("normal", sb_n)
	btn.add_theme_stylebox_override("hover", sb_h)
	btn.add_theme_stylebox_override("pressed", sb_h)
	btn.pressed.connect(_on_box_prompt_button_pressed)
	root.add_child(btn)
	_box_prompt_btn = btn


func _connect_signals() -> void:
	if has_node("/root/EventBus"):
		if not EventBus.language_changed.is_connected(_on_language_changed):
			EventBus.language_changed.connect(_on_language_changed)
		if not EventBus.zone_transition_requested.is_connected(_on_zone_transition_cleanup_2):
			EventBus.zone_transition_requested.connect(_on_zone_transition_cleanup_2)
		if not EventBus.house_enter_requested.is_connected(_on_zone_transition_cleanup_1):
			EventBus.house_enter_requested.connect(_on_zone_transition_cleanup_1)
		if not EventBus.mode_switch_requested.is_connected(_on_zone_transition_cleanup_1):
			EventBus.mode_switch_requested.connect(_on_zone_transition_cleanup_1)


func _notification(what: int) -> void:
	if what == NOTIFICATION_PAUSED:
		if is_fireworks_session_active():
			stop_event_and_restore(not _indoor_blocked)
		else:
			clear_all()


func _on_zone_transition_cleanup_1(arg: String) -> void:
	deselect_fireworks_box()
	_cancel_closing_dialogue_if_active()
	if arg == "field":
		return
	if arg == "house" or arg == "my_room" or not arg.is_empty():
		set_indoor_blocked(true)


func _on_zone_transition_cleanup_2(target_zone_id: String, _arg2: String) -> void:
	deselect_fireworks_box()
	_cancel_closing_dialogue_if_active()
	if OUTDOOR_CONTINUITY_ZONES.has(target_zone_id):
		if _is_viewing_active:
			_exit_direct_viewing(false)
		return
	# 광산(mine) 등 비야외 구역 진입 시 600초 타이머는 유지하고 VFX·오디오만 즉시 차단
	set_indoor_blocked(true)


func set_persistent_host_active(enabled: bool) -> void:
	_persistent_host_active = enabled


func set_persistent_host_reparenting(reparenting: bool) -> void:
	_persistent_host_reparenting = reparenting


func set_preserve_session_on_detach(preserve: bool) -> void:
	_preserve_session_on_detach = preserve


## 현재 활성 구역/노드를 바인딩해 광산(mine)·실내에서는 VFX/오디오를 차단하고,
## 광산 제외 야외 구역(yard/farm/north) 이동 시에는 600초 타이머·링 버퍼·사운드 스케줄러를 끊김 없이 유지
func set_active_zone_context(zone_id: String, zone_node: Node3D = null) -> void:
	var eff_zone: String = zone_id.strip_edges()
	if eff_zone.is_empty():
		eff_zone = "yard"
	_active_zone_id = eff_zone
	if zone_node != null and is_instance_valid(zone_node):
		_active_zone_node = zone_node
	elif eff_zone == "yard":
		_active_zone_node = _town
	else:
		_active_zone_node = null

	var should_block: bool = not OUTDOOR_CONTINUITY_ZONES.has(_active_zone_id)
	set_indoor_blocked(should_block)
	if not should_block:
		if _mountain_anchor != null and is_instance_valid(_mountain_anchor):
			_mountain_anchor.position = CENTRAL_MOUNTAIN_WORLD_ANCHOR
		if _active_zone_id == "yard":
			sync_box_availability()


func get_central_mountain_anchor() -> Marker3D:
	_ensure_submodules()
	return _mountain_anchor


func get_central_mountain_world_pos() -> Vector3:
	if _mountain_anchor != null and is_instance_valid(_mountain_anchor) and _mountain_anchor.is_inside_tree():
		return _mountain_anchor.global_position
	return CENTRAL_MOUNTAIN_WORLD_ANCHOR


func _count_mountain_anchors() -> int:
	var cnt: int = 0
	for ch: Node in get_children():
		if ch.name == CENTRAL_MOUNTAIN_ANCHOR_NAME:
			cnt += 1
	return cnt


## 실내(house/my_room) 또는 광산(mine) 진입 시 VFX 스폰 중단 및 오디오 차단, 이탈 시 잔여 600초 타이머 즉시 복귀
func set_indoor_blocked(blocked: bool) -> void:
	var was_blocked: bool = _indoor_blocked
	_indoor_blocked = blocked
	if blocked:
		deselect_fireworks_box()
		if _is_viewing_active:
			_exit_direct_viewing(false)
		_camera_looking_at_sky = false
		_vfx_gated_visible = false
		_sky_audio_target_offset_db = BACKGROUND_AUDIO_ATTEN_DB
		if _vfx != null and is_instance_valid(_vfx):
			_vfx.visible = false
			if _vfx.has_method("clear_all"):
				_vfx.call("clear_all")
		if _audio_pool != null and is_instance_valid(_audio_pool) and _audio_pool.has_method("stop_all"):
			_audio_pool.call("stop_all")
		_slot_audio_track.clear()
		_sky_cue_ring_buffer.clear()
	elif is_fireworks_session_active():
		_sync_vfx_audio_ownership()
		_camera_looking_at_sky = _evaluate_camera_sky_visibility()
		_vfx_gated_visible = _is_viewing_active or _camera_looking_at_sky
		_sky_audio_target_offset_db = 0.0 if _vfx_gated_visible else BACKGROUND_AUDIO_ATTEN_DB
		if was_blocked:
			_sky_audio_offset_db = _sky_audio_target_offset_db
		if _vfx != null and is_instance_valid(_vfx):
			_vfx.visible = _vfx_gated_visible
		if _state == EventState.FIREWORKS_SHOW and _state_elapsed < SHOW_TOTAL_SEC:
			if _show_phase == ShowPhase.SHOW_IDLE:
				_start_next_cycle(FIRST_CYCLE_DELAY_SEC)
			elif was_blocked:
				if _show_phase == ShowPhase.INTER_CYCLE_GAP:
					_inter_cycle_wait_sec = minf(_inter_cycle_wait_sec, 0.35)
				elif _show_phase == ShowPhase.PAUSE_SILENCE:
					_pause_remaining_sec = minf(_pause_remaining_sec, 0.35)
				elif _show_phase == ShowPhase.LAUNCHING_CYCLE:
					_slot_wait_sec = minf(_slot_wait_sec, 0.25)


func is_indoor_blocked() -> bool:
	if _indoor_blocked:
		return true
	if _active_zone_id == "mine" or _active_zone_id == "house" or _active_zone_id == "my_room":
		return true
	var gm: Node = (Engine.get_main_loop() as SceneTree).root.get_node_or_null("GameManager") if (Engine.get_main_loop() is SceneTree) else null
	if gm != null:
		var mode_now: String = str(gm.get("current_mode"))
		if mode_now == "house" or mode_now == "my_room" or mode_now == "minigame":
			return true
	var nws: Node = (Engine.get_main_loop() as SceneTree).root.get_node_or_null("NpcWorldState") if (Engine.get_main_loop() is SceneTree) else null
	if not _persistent_host_active and nws != null and nws.has_method("get_player_current_zone") and str(nws.call("get_player_current_zone")) == "mine":
		return true
	var player: Node = _get_active_player()
	if player != null and is_instance_valid(player) and bool(player.get("is_indoor_mode")):
		return true
	return false


## 광산 제외 야외 구역(yard/farm/north) 이동 시 600초 백그라운드 세션 연속성 이관용 스냅샷 추출/복원
func export_background_session_state() -> Dictionary:
	if not is_fireworks_session_active():
		return {}
	return {
		"state": int(_state),
		"state_elapsed": _state_elapsed,
		"countdown_remaining": _countdown_remaining,
		"is_debug_session": _is_debug_session,
		"simulated_new_year_clock": _simulated_new_year_clock,
		"active_run_source": _active_run_source,
		"closing_dialogue_triggered": _closing_dialogue_triggered_for_run,
		"closing_dialogue_trigger_stage": _closing_dialogue_trigger_stage,
		"clock_snapshot": _clock_snapshot.duplicate(true),
		"total_launched_shells": _total_launched_shells,
		"non_pause_streak": _non_pause_streak,
		"next_firework_id": _next_firework_id,
	}


func resume_background_session_state(saved: Dictionary) -> bool:
	if saved.is_empty() or _town == null or not is_instance_valid(_town):
		return false
	var elapsed_s: float = float(saved.get("state_elapsed", 0.0))
	if elapsed_s >= SHOW_TOTAL_SEC:
		return false
	_ensure_submodules()
	_ensure_overlay_ui()
	_indoor_blocked = false
	_is_debug_session = bool(saved.get("is_debug_session", false))
	_simulated_new_year_clock = bool(saved.get("simulated_new_year_clock", false))
	_active_run_source = str(saved.get("active_run_source", "real_event"))
	_closing_dialogue_triggered_for_run = bool(saved.get("closing_dialogue_triggered", false))
	_closing_dialogue_trigger_stage = str(saved.get("closing_dialogue_trigger_stage", ""))
	_clock_snapshot = (saved.get("clock_snapshot", {}) as Dictionary).duplicate(true)
	_is_viewing_active = false
	_direct_view_auto_exit_enabled = false
	_direct_view_elapsed_sec = 0.0
	_state = EventState.FIREWORKS_SHOW
	_state_elapsed = clampf(elapsed_s, 0.0, SHOW_TOTAL_SEC - 0.1)
	_total_launched_shells = int(saved.get("total_launched_shells", 0))
	_non_pause_streak = int(saved.get("non_pause_streak", 0))
	_next_firework_id = maxi(_next_firework_id, int(saved.get("next_firework_id", 1)))
	clear_all()
	_sync_vfx_audio_ownership()
	if not _clock_snapshot.is_empty() and has_node("/root/BgmManager") and BgmManager.has_method("set_hourly_transition_suspended"):
		BgmManager.call("set_hourly_transition_suspended", true, "new_year_fireworks")
	if _audio_pool != null and _audio_pool.has_method("preload_streams"):
		_audio_pool.call("preload_streams")
	_camera_looking_at_sky = _evaluate_camera_sky_visibility()
	_vfx_gated_visible = _camera_looking_at_sky
	_sky_audio_target_offset_db = 0.0 if _vfx_gated_visible else BACKGROUND_AUDIO_ATTEN_DB
	_sky_audio_offset_db = _sky_audio_target_offset_db
	if _vfx != null and is_instance_valid(_vfx):
		_vfx.visible = _vfx_gated_visible
	_start_next_cycle(FIRST_CYCLE_DELAY_SEC)
	sync_box_availability(1.0)
	return true


func _exit_tree() -> void:
	if is_instance_valid(EventBus):
		if EventBus.language_changed.is_connected(_on_language_changed):
			EventBus.language_changed.disconnect(_on_language_changed)
		if EventBus.zone_transition_requested.is_connected(_on_zone_transition_cleanup_2):
			EventBus.zone_transition_requested.disconnect(_on_zone_transition_cleanup_2)
		if EventBus.house_enter_requested.is_connected(_on_zone_transition_cleanup_1):
			EventBus.house_enter_requested.disconnect(_on_zone_transition_cleanup_1)
		if EventBus.mode_switch_requested.is_connected(_on_zone_transition_cleanup_1):
			EventBus.mode_switch_requested.disconnect(_on_zone_transition_cleanup_1)
	if _persistent_host_reparenting:
		return
	deselect_fireworks_box()
	_cancel_closing_dialogue_if_active()
	if is_fireworks_session_active():
		stop_event_and_restore(false)
	else:
		clear_all()


func _on_language_changed(_lang: String) -> void:
	_refresh_localized_ui()


func _refresh_localized_ui() -> void:
	if _countdown_sub_label != null and is_instance_valid(_countdown_sub_label):
		_countdown_sub_label.text = LocaleManager.t("new_year_fireworks.countdown.subtitle", "새해 카운트다운")
	if _banner_title_label != null and is_instance_valid(_banner_title_label):
		_banner_title_label.text = LocaleManager.t("new_year_fireworks.banner.title", "새해 복 많이 받으세요!")
	if _banner_sub_label != null and is_instance_valid(_banner_sub_label):
		_banner_sub_label.text = LocaleManager.t("new_year_fireworks.banner.subtitle", "1월 1일 신년 불꽃놀이")
	if _box_prompt_btn != null and is_instance_valid(_box_prompt_btn):
		_box_prompt_btn.text = LocaleManager.t("new_year_fireworks.countdown.button", "새해 카운트다운")


## 직관(카메라·이동 잠금) 활성 여부: 보호 파일(town_3d/joya_bell/mochi)과 충돌 없이
## 570초 백그라운드 자유 탐험·타종·대화·모달을 허용하기 위해 직관 잠금에만 true를 반환합니다.
func is_event_running() -> bool:
	return _is_viewing_active


func is_viewing_active() -> bool:
	return _is_viewing_active


func is_fireworks_session_active() -> bool:
	return _state != EventState.IDLE


func is_background_active() -> bool:
	return _state != EventState.IDLE and not _is_viewing_active


func get_state_name() -> String:
	match _state:
		EventState.COUNTDOWN:
			return "COUNTDOWN"
		EventState.NEW_YEAR_TRANSITION:
			return "NEW_YEAR_TRANSITION"
		EventState.FIREWORKS_SHOW:
			return "FIREWORKS_SHOW"
		_:
			return "IDLE"


func is_new_year_box_date() -> bool:
	var m: int = GameManager.get_game_month()
	var d: int = GameManager.get_game_day()
	return (m == 12 and d == 31) or (m == 1 and d == 1)


func sync_box_availability(lantern_factor: float = -1.0) -> void:
	if _box == null or not is_instance_valid(_box):
		return
	var jp_active: bool = (
		_town != null
		and is_instance_valid(_town)
		and _town.has_method("is_new_year_jp_event_active")
		and bool(_town.call("is_new_year_jp_event_active"))
	)
	var should_show: bool = is_new_year_box_date() or _force_box_visible or _is_debug_session or is_fireworks_session_active() or jp_active
	if _box.has_method("set_event_active"):
		var was_active: bool = bool(_box.call("is_event_active")) if _box.has_method("is_event_active") else false
		if was_active != should_show:
			_box.call("set_event_active", should_show)
	if not should_show:
		deselect_fireworks_box()
	if lantern_factor >= 0.0 and _box.has_method("update_night_glow"):
		_box.call("update_night_glow", lantern_factor)


func set_force_box_visible(enabled: bool) -> void:
	_force_box_visible = enabled
	sync_box_availability()


func get_fireworks_box() -> Node3D:
	return _box


func get_audio_pool() -> Node:
	return _audio_pool


func get_vfx() -> Node3D:
	return _vfx


func get_seconds_until_new_year() -> int:
	var m: int = GameManager.get_game_month()
	var d: int = GameManager.get_game_day()
	if m != 12 or d != 31:
		return -1
	var h: int = GameManager.get_game_hour()
	var mn: int = GameManager.get_game_minute()
	var sc: int = GameManager.get_game_second() if GameManager.has_method("get_game_second") else 0
	return (23 - h) * 3600 + (59 - mn) * 60 + (60 - sc)


func get_seconds_since_midnight_new_year() -> int:
	var m: int = GameManager.get_game_month()
	var d: int = GameManager.get_game_day()
	if m != 1 or d != 1:
		return -1
	var h: int = GameManager.get_game_hour()
	var mn: int = GameManager.get_game_minute()
	var sc: int = GameManager.get_game_second() if GameManager.has_method("get_game_second") else 0
	return h * 3600 + mn * 60 + sc


func is_box_prompt_visible() -> bool:
	return _box_selected and _box_prompt_layer != null and is_instance_valid(_box_prompt_layer) and _box_prompt_layer.visible and _box_prompt_btn != null and _box_prompt_btn.visible


func get_box_prompt_button() -> Button:
	return _box_prompt_btn


func get_box_prompt_text() -> String:
	return _box_prompt_btn.text if (_box_prompt_btn != null and is_instance_valid(_box_prompt_btn)) else ""


func get_box_time_gate_state() -> String:
	# 기존 F6 테스트 세션 활성 중에는 기존 F6 테스트 재진입 경로(타이머 비리셋) 유지
	if _is_debug_session and is_fireworks_session_active():
		return BOX_GATE_DEBUG_BYPASS
	var m: int = GameManager.get_game_month()
	var d: int = GameManager.get_game_day()
	var h: int = GameManager.get_game_hour()
	var mn: int = GameManager.get_game_minute()
	var sc: int = GameManager.get_game_second() if GameManager.has_method("get_game_second") else 0
	if m == 12 and d == 31:
		if h > BOX_GATE_COUNTDOWN_START_HOUR or (h == BOX_GATE_COUNTDOWN_START_HOUR and mn >= BOX_GATE_COUNTDOWN_START_MINUTE):
			return BOX_GATE_COUNTDOWN_OPEN
		return BOX_GATE_BEFORE_WINDOW
	if m == 1 and d == 1:
		var elapsed_mid: int = h * 3600 + mn * 60 + sc
		if elapsed_mid < int(SHOW_TOTAL_SEC):
			return BOX_GATE_IN_PROGRESS
		return BOX_GATE_ENDED
	if m == 1 and d > 1:
		return BOX_GATE_ENDED
	return BOX_GATE_BEFORE_WINDOW


func _get_armed_fallback_message() -> String:
	var raw_lang: String = str(LocaleManager.get_language()) if is_instance_valid(LocaleManager) else "ko"
	var lang: String = resolve_closing_locale(raw_lang)
	return str(BOX_GATE_ARMED_FALLBACK_I18N.get(lang, BOX_GATE_ARMED_FALLBACK_I18N["ko"]))


func _get_box_gate_notice_message(gate_state: String) -> String:
	match gate_state:
		BOX_GATE_BEFORE_WINDOW:
			return LocaleManager.t("new_year_fireworks.box_gate.before_window", "새해 카운트다운은 12월 31일 23시 59분부터 이용할 수 있어요.")
		BOX_GATE_ARMED:
			var armed_fb: String = _get_armed_fallback_message()
			return LocaleManager.t("new_year_fireworks.box_gate.armed", armed_fb) if is_instance_valid(LocaleManager) else armed_fb
		BOX_GATE_IN_PROGRESS:
			return LocaleManager.t("new_year_fireworks.box_gate.in_progress", "새해 이벤트가 이미 진행 중입니다")
		BOX_GATE_ENDED:
			return LocaleManager.t("new_year_fireworks.box_gate.ended", "새해 이벤트가 끝났습니다")
		_:
			return ""


func _emit_box_gate_notice(gate_state: String) -> void:
	var msg: String = _get_box_gate_notice_message(gate_state)
	_last_box_gate_state = gate_state
	_last_box_gate_message = msg
	if not msg.is_empty() and has_node("/root/EventBus"):
		EventBus.toast_requested.emit(msg)


func select_fireworks_box(actor: Node = null) -> bool:
	if _is_viewing_active or _box == null or not is_instance_valid(_box):
		return false
	if _box.has_method("can_interact") and not bool(_box.call("can_interact")):
		return false
	if has_node("/root/DialogueManager") and DialogueManager.is_dialogue_active():
		return false
	if _town != null and is_instance_valid(_town):
		if _town.has_method("is_town_edit_mode_active") and bool(_town.call("is_town_edit_mode_active")):
			return false
		if _town.has_method("is_ch5_celebration_active") and bool(_town.call("is_ch5_celebration_active")):
			return false
	var gate_state: String = get_box_time_gate_state()
	_last_box_gate_state = gate_state
	_last_box_gate_message = ""
	if gate_state != BOX_GATE_COUNTDOWN_OPEN and gate_state != BOX_GATE_DEBUG_BYPASS:
		deselect_fireworks_box()
		_emit_box_gate_notice(gate_state)
		return false
	_ensure_box_prompt_ui()
	_refresh_localized_ui()
	var player: Node3D = actor as Node3D if actor is Node3D else (_town.get("_player") as Node3D if (_town != null and is_instance_valid(_town)) else null)
	_box_selected_anchor_pos = player.global_position if (player != null and is_instance_valid(player)) else _box.global_position
	_box_selected = true
	if _box_prompt_layer != null and is_instance_valid(_box_prompt_layer):
		_box_prompt_layer.visible = true
	if _box_prompt_btn != null and is_instance_valid(_box_prompt_btn):
		_box_prompt_btn.visible = true
		_box_prompt_btn.disabled = false
	return true


func deselect_fireworks_box() -> void:
	_box_selected = false
	if _box_prompt_layer != null and is_instance_valid(_box_prompt_layer):
		_box_prompt_layer.visible = false
	if _box_prompt_btn != null and is_instance_valid(_box_prompt_btn):
		_box_prompt_btn.visible = false


func _on_fireworks_box_triggered(actor: Node) -> void:
	if _is_viewing_active:
		return
	select_fireworks_box(actor)


func _on_box_prompt_button_pressed() -> void:
	trigger_countdown_from_box_button()


## 폭죽 상자의 '새해 카운트다운' 버튼 클릭 처리:
## - 시간대별 게이트(12/31 23:59~01/01 00:00 직전 또는 F6 디버그 세션) 외 차단·안내
## - 600초 백그라운드 세션이 이미 진행 중이면(F6 등) 잔여 타이머를 리셋하지 않고 즉시 직관 카메라 각도로 진입
## - 12/31 23:59:00~23:59:49 클릭 시 카메라/이동 잠금 없이 대기 등록 + 안내 토스트만 처리
## - 12/31 23:59:50~23:59:59(rem_sec 1..10)일 때만 실제 시계 기준 카운트다운·600초 불꽃놀이 시작
func trigger_countdown_from_box_button() -> bool:
	deselect_fireworks_box()
	if _is_viewing_active:
		return false
	var gate_state: String = get_box_time_gate_state()
	_last_box_gate_state = gate_state
	_last_box_gate_message = ""
	if gate_state != BOX_GATE_COUNTDOWN_OPEN and gate_state != BOX_GATE_DEBUG_BYPASS:
		_emit_box_gate_notice(gate_state)
		return false
	if is_fireworks_session_active():
		return enter_direct_viewing(false)
	var rem_sec: int = get_seconds_until_new_year()
	if rem_sec >= 1 and rem_sec <= 10:
		_countdown_armed_for_eve = false
		return start_fireworks_event(false, float(rem_sec), false)
	if rem_sec > 10:
		_countdown_armed_for_eve = true
		_emit_box_gate_notice(BOX_GATE_ARMED)
		return false
	return false


func toggle_debug_fireworks() -> bool:
	if is_fireworks_session_active():
		stop_event_and_restore(true)
		EventBus.toast_requested.emit(LocaleManager.t("new_year_fireworks.debug.stopped", "신년 불꽃놀이 테스트를 종료하고 상태를 복구했어요."))
		return false
	var started: bool = start_fireworks_event(true, COUNTDOWN_TOTAL_SEC, true)
	if started:
		EventBus.toast_requested.emit(LocaleManager.t("new_year_fireworks.debug.started", "신년 불꽃놀이 테스트 시작 (F6 다시 누르면 종료)"))
	return started


func start_fireworks_event(debug_mode: bool = false, countdown_sec: float = COUNTDOWN_TOTAL_SEC, simulate_clock: bool = false) -> bool:
	if is_fireworks_session_active() or _town == null or not is_instance_valid(_town):
		return false
	if _town.has_method("is_ch5_celebration_active") and bool(_town.call("is_ch5_celebration_active")):
		return false
	if DialogueManager.is_dialogue_active():
		DialogueManager.cancel_dialogue()

	deselect_fireworks_box()
	_ensure_submodules()
	_ensure_overlay_ui()
	_countdown_armed_for_eve = false
	_is_debug_session = debug_mode
	_active_run_source = "debug_f6" if debug_mode else "real_event"
	_closing_dialogue_triggered_for_run = false
	_closing_dialogue_trigger_stage = ""
	_simulated_new_year_clock = debug_mode or simulate_clock
	_state_elapsed = 0.0
	_direct_view_elapsed_sec = 0.0
	_direct_view_auto_exit_enabled = true
	_clap_active = false
	_clap_remaining_sec = 0.0
	_countdown_remaining = clampf(countdown_sec, 0.1, 10.0)
	_last_countdown_int = -1
	clear_all()
	reset_cycle_diagnostics()

	_capture_clock_snapshot()
	# 이벤트(F6 시작·12/31→1/1 전환·종료) 동안 마을 BGM이 끊기거나 재시작되지 않도록 정각 전환 일시 정지
	if has_node("/root/BgmManager") and BgmManager.has_method("set_hourly_transition_suspended"):
		BgmManager.call("set_hourly_transition_suspended", true, "new_year_fireworks")
	if _simulated_new_year_clock:
		GameManager.set_debug_date_override(12, 31, false)
		var start_sec: int = clampi(60 - int(ceil(_countdown_remaining)), 50, 59)
		if GameManager.has_method("set_debug_clock_hms"):
			GameManager.call("set_debug_clock_hms", 23, 59, start_sec)
		else:
			GameManager.set_debug_clock_hm(23, 59)
		if _town.has_method("_update_realtime_lighting"):
			_town.call("_update_realtime_lighting", 1.0)

	if _audio_pool != null and _audio_pool.has_method("preload_streams"):
		_audio_pool.call("preload_streams")

	_state = EventState.COUNTDOWN
	_enter_direct_viewing_internal(true)
	sync_box_availability(1.0)
	_show_countdown_overlay(int(ceil(_countdown_remaining)))
	return true


## 12시(00:00~00:10) 기준 직관 미참여 시 10분 백그라운드 불꽃놀이 자동 동기화 진입 (카메라·이동 무잠금)
func start_background_fireworks_from_midnight(elapsed_since_midnight_sec: float = 0.0) -> bool:
	if is_fireworks_session_active() or _town == null or not is_instance_valid(_town):
		return false
	if elapsed_since_midnight_sec < 0.0 or elapsed_since_midnight_sec >= SHOW_TOTAL_SEC:
		return false
	if _town.has_method("is_ch5_celebration_active") and bool(_town.call("is_ch5_celebration_active")):
		return false

	_ensure_submodules()
	_ensure_overlay_ui()
	_countdown_armed_for_eve = false
	_is_debug_session = false
	_active_run_source = "real_midnight_bg"
	_closing_dialogue_triggered_for_run = false
	_closing_dialogue_trigger_stage = ""
	_simulated_new_year_clock = false
	_is_viewing_active = false
	_direct_view_auto_exit_enabled = false
	_direct_view_elapsed_sec = 0.0
	_clap_active = false
	_clap_remaining_sec = 0.0
	_countdown_remaining = 0.0
	_last_countdown_int = -1
	clear_all()
	reset_cycle_diagnostics()
	_capture_clock_snapshot()

	if has_node("/root/BgmManager") and BgmManager.has_method("set_hourly_transition_suspended"):
		BgmManager.call("set_hourly_transition_suspended", true, "new_year_fireworks")
	if _audio_pool != null and _audio_pool.has_method("preload_streams"):
		_audio_pool.call("preload_streams")

	_state = EventState.FIREWORKS_SHOW
	_state_elapsed = clampf(elapsed_since_midnight_sec, 0.0, SHOW_TOTAL_SEC - 0.1)
	_indoor_blocked = false
	_sync_vfx_audio_ownership()
	_camera_looking_at_sky = _evaluate_camera_sky_visibility()
	_vfx_gated_visible = _camera_looking_at_sky
	_sky_audio_target_offset_db = 0.0 if _vfx_gated_visible else BACKGROUND_AUDIO_ATTEN_DB
	_sky_audio_offset_db = _sky_audio_target_offset_db
	if _vfx != null and is_instance_valid(_vfx):
		_vfx.visible = _vfx_gated_visible
	_reset_cycle_scheduler_state()
	_start_next_cycle(FIRST_CYCLE_DELAY_SEC)
	sync_box_availability(1.0)
	return true


## 진행 중인 600초 백그라운드 세션에서 타이머를 리셋하지 않고 직관 카메라 각도로 전환
func enter_direct_viewing(auto_exit_after_30s: bool = false) -> bool:
	if not is_fireworks_session_active() or _is_viewing_active or is_indoor_blocked():
		return false
	if _town == null or not is_instance_valid(_town):
		return false
	if _town.has_method("is_ch5_celebration_active") and bool(_town.call("is_ch5_celebration_active")):
		return false
	if DialogueManager.is_dialogue_active():
		DialogueManager.cancel_dialogue()
	deselect_fireworks_box()
	_enter_direct_viewing_internal(auto_exit_after_30s)
	if _state == EventState.COUNTDOWN and _countdown_remaining > 0.0:
		_show_countdown_overlay(int(ceil(_countdown_remaining)))
	return true


func _enter_direct_viewing_internal(auto_exit_after_30s: bool) -> void:
	_indoor_blocked = false
	_is_viewing_active = true
	_direct_view_auto_exit_enabled = auto_exit_after_30s
	_direct_view_elapsed_sec = 0.0
	_camera_looking_at_sky = true
	_vfx_gated_visible = true
	_sky_audio_target_offset_db = 0.0
	_sync_vfx_audio_ownership()
	if _vfx != null and is_instance_valid(_vfx):
		_vfx.visible = true
	_capture_and_enter_gathering_state()
	direct_viewing_changed.emit(true)


## 직관 즉시 해제(우측 상단 '취소' 또는 30초 경과 자동 전환):
## - 플레이어·NPC·카메라·HUD 즉시 복귀
## - 600초 전체 타이머·발사 사이클·오디오 스케줄은 중단 없이 백그라운드로 연속 진행
func cancel_direct_viewing() -> bool:
	return _exit_direct_viewing(true)


func _exit_direct_viewing(restore_normal: bool) -> bool:
	if not _is_viewing_active:
		return false
	if _countdown_tween != null and _countdown_tween.is_valid():
		_countdown_tween.kill()
		_countdown_tween = null
	if _banner_tween != null and _banner_tween.is_valid():
		_banner_tween.kill()
		_banner_tween = null
	_stop_group_clap_motion()
	_hide_overlay()

	_is_viewing_active = false
	_direct_view_auto_exit_enabled = false
	_sync_vfx_audio_ownership()
	_restore_gathering_state(restore_normal)
	direct_viewing_changed.emit(false)

	# 직관 해제 즉시 현재 카메라 하늘 시야 상태 반영 (미주시 시 VFX 비노출·오디오 감쇠 목표로 부드럽게 전환)
	_camera_looking_at_sky = _evaluate_camera_sky_visibility()
	_vfx_gated_visible = (not is_indoor_blocked()) and _camera_looking_at_sky
	_sky_audio_target_offset_db = 0.0 if _vfx_gated_visible else BACKGROUND_AUDIO_ATTEN_DB
	if _vfx != null and is_instance_valid(_vfx):
		_vfx.visible = _vfx_gated_visible
	sync_box_availability()
	return true


func _sync_vfx_audio_ownership() -> void:
	if _vfx == null or not is_instance_valid(_vfx) or not _vfx.has_method("bind_audio_pool"):
		return
	# 직관 모드에서는 기존 VFX 내장 오디오 체인 유지, 백그라운드 모드에서는 SSOT 타임라인이 단일 오디오 소스 역할 수행(중복 재생 0)
	if _is_viewing_active:
		_vfx.call("bind_audio_pool", _audio_pool, FIREWORKS_CAM_POS)
	else:
		_vfx.call("bind_audio_pool", null, _get_active_listener_origin())


func clear_all() -> void:
	_reset_cycle_scheduler_state()
	_timeline_events.clear()
	_sky_cue_ring_buffer.clear()
	_ring_buffer_write_idx = 0
	_bg_pending_audio.clear()
	_slot_audio_track.clear()
	_visual_spawns_this_frame = 0
	if _vfx != null and is_instance_valid(_vfx) and _vfx.has_method("clear_all"):
		_vfx.call("clear_all")


func _reset_cycle_scheduler_state() -> void:
	_show_phase = ShowPhase.SHOW_IDLE
	_active_cycle_cues.clear()
	_active_cycle_idx = 0
	_slot_wait_sec = 0.0
	_inter_cycle_wait_sec = 0.0
	_non_pause_streak = 0
	_pause_remaining_sec = 0.0
	_pause_target_sec = 0.0
	_pause_settle_elapsed = 0.0
	_pause_settle_clear_elapsed = 0.0
	_pause_active_start_t = 0.0
	_pending_pause_trigger_streak = 0
	_last_launch_x = 999.0


func reset_cycle_diagnostics() -> void:
	_cycle_history.clear()
	_pause_history.clear()
	_max_streak_observed = 0
	_total_launched_shells = 0
	_last_launch_elapsed_sec = -1.0
	_timeline_events_created = 0
	_ring_buffer_total_enqueued = 0
	_ring_buffer_total_drained = 0
	_ring_buffer_expired_count = 0
	_ring_buffer_ascent_sync_count = 0
	_ring_buffer_burst_snap_count = 0
	_max_visual_spawns_per_frame_observed = 0
	_last_vfx_sync_beat_error_sec = 0.0
	_last_audio_bus_level_norm = 0.0
	_last_audio_reactive_intensity = 1.0
	for k: String in _launched_style_counts.keys():
		_launched_style_counts[k] = 0


func stop_event_and_restore(restore_normal: bool = true) -> void:
	if not restore_normal and _preserve_session_on_detach:
		deselect_fireworks_box()
		if _is_viewing_active:
			_exit_direct_viewing(false)
		return
	deselect_fireworks_box()
	if not restore_normal:
		_cancel_closing_dialogue_if_active()
	if _countdown_tween != null and _countdown_tween.is_valid():
		_countdown_tween.kill()
		_countdown_tween = null
	if _banner_tween != null and _banner_tween.is_valid():
		_banner_tween.kill()
		_banner_tween = null

	if _audio_pool != null and is_instance_valid(_audio_pool) and _audio_pool.has_method("stop_all"):
		_audio_pool.call("stop_all")
	clear_all()
	_stop_group_clap_motion()
	_hide_overlay()

	var was_viewing: bool = _is_viewing_active
	var was_running: bool = _state != EventState.IDLE
	var had_snapshot: bool = not _snapshot.is_empty()
	var had_clock_snap: bool = not _clock_snapshot.is_empty()
	_state = EventState.IDLE
	_countdown_armed_for_eve = false
	_is_viewing_active = false
	_direct_view_auto_exit_enabled = false
	_direct_view_elapsed_sec = 0.0
	_is_debug_session = false
	_simulated_new_year_clock = false
	_active_run_source = ""
	_countdown_remaining = 0.0
	_last_countdown_int = -1
	_state_elapsed = 0.0
	_camera_looking_at_sky = false
	_vfx_gated_visible = false
	if restore_normal:
		_indoor_blocked = false
	_sky_audio_offset_db = 0.0
	_sky_audio_target_offset_db = 0.0
	if _vfx != null and is_instance_valid(_vfx):
		_vfx.visible = false
		_sync_vfx_audio_ownership()

	if was_viewing or had_snapshot:
		_restore_gathering_state(restore_normal)
	if was_viewing:
		direct_viewing_changed.emit(false)
	if was_running or had_clock_snap:
		_restore_clock_snapshot(restore_normal)
	sync_box_availability()


func tick(delta: float) -> void:
	var active_world: Node3D = _active_zone_node if (_active_zone_node != null and is_instance_valid(_active_zone_node)) else _town
	var world_visible: bool = active_world != null and is_instance_valid(active_world) and active_world.is_visible_in_tree()
	if not _persistent_host_active:
		if _town == null or not is_instance_valid(_town):
			return
		if not _town.is_visible_in_tree():
			deselect_fireworks_box()
			if is_fireworks_session_active():
				stop_event_and_restore(false)
			return
	else:
		if not is_inside_tree():
			return
		if not world_visible and not is_indoor_blocked():
			return

	_tick_box_prompt_guard()

	if _state == EventState.IDLE:
		if _town != null and is_instance_valid(_town) and _town.is_visible_in_tree():
			_clock_poll_accum += delta
			if _clock_poll_accum >= 0.25:
				_clock_poll_accum = 0.0
				_poll_auto_new_year_trigger()
		return

	_visual_spawns_this_frame = 0
	_update_sky_visibility_and_vfx_gate(delta)
	_drain_ring_buffer_if_sky_visible()

	if _vfx != null and is_instance_valid(_vfx) and _vfx.has_method("step"):
		_vfx.call("step", delta)

	if _clap_active:
		_clap_remaining_sec -= delta
		if _clap_remaining_sec <= 0.0:
			_stop_group_clap_motion()

	match _state:
		EventState.COUNTDOWN:
			_tick_countdown(delta)
		EventState.NEW_YEAR_TRANSITION:
			_tick_transition(delta)
		EventState.FIREWORKS_SHOW:
			_tick_show(delta)

	_tick_ssot_timeline_audio()
	_sync_fireworks_audio_attenuation()
	_max_visual_spawns_per_frame_observed = maxi(_max_visual_spawns_per_frame_observed, _visual_spawns_this_frame)


func _tick_box_prompt_guard() -> void:
	if not _box_selected:
		return
	if _is_viewing_active or _box == null or not is_instance_valid(_box) or not _box.visible:
		deselect_fireworks_box()
		return
	if has_node("/root/DialogueManager") and DialogueManager.is_dialogue_active():
		deselect_fireworks_box()
		return
	if _town.has_method("is_town_edit_mode_active") and bool(_town.call("is_town_edit_mode_active")):
		deselect_fireworks_box()
		return
	var player: Node3D = _town.get("_player") as Node3D
	if player == null or not is_instance_valid(player):
		deselect_fireworks_box()
		return
	var p_pos: Vector3 = player.global_position
	var b_pos: Vector3 = _box.global_position
	var dist_box: float = Vector2(p_pos.x - b_pos.x, p_pos.z - b_pos.z).length()
	var drift_anchor: float = Vector2(p_pos.x - _box_selected_anchor_pos.x, p_pos.z - _box_selected_anchor_pos.z).length()
	if dist_box > BOX_PROMPT_MAX_DIST_XZ or drift_anchor > BOX_PROMPT_DRIFT_CANCEL_XZ:
		deselect_fireworks_box()


func _poll_auto_new_year_trigger() -> void:
	var lantern_f: float = float(_town.get("_current_lantern_factor")) if _town.get("_current_lantern_factor") != null else 0.0
	sync_box_availability(lantern_f)

	var m: int = GameManager.get_game_month()
	var d: int = GameManager.get_game_day()

	# 1) 1월 1일 00:00~00:10(600초): 직관 미참여 상태여도 12시 기준 잔여 시간으로 백그라운드 불꽃놀이 자동 동기화
	if m == 1 and d == 1:
		_auto_triggered_for_eve = false
		_countdown_armed_for_eve = false
		var elapsed_mid: int = get_seconds_since_midnight_new_year()
		if elapsed_mid >= 0 and elapsed_mid < int(SHOW_TOTAL_SEC):
			if not _auto_bg_started_for_midnight and GameManager.current_mode == "field":
				if not (_town.has_method("is_ch5_celebration_active") and bool(_town.call("is_ch5_celebration_active"))):
					_auto_bg_started_for_midnight = true
					start_background_fireworks_from_midnight(float(elapsed_mid))
		else:
			_auto_bg_started_for_midnight = false
		return

	_auto_bg_started_for_midnight = false
	if m != 12 or d != 31:
		_auto_triggered_for_eve = false
		_countdown_armed_for_eve = false
		return
	if _auto_triggered_for_eve and not _countdown_armed_for_eve:
		return
	if GameManager.current_mode != "field":
		return
	if DialogueManager.is_dialogue_active():
		return
	if _town.has_method("is_town_edit_mode_active") and bool(_town.call("is_town_edit_mode_active")):
		return
	if _town.has_method("is_ch5_celebration_active") and bool(_town.call("is_ch5_celebration_active")):
		return

	var rem_sec: int = get_seconds_until_new_year()
	if rem_sec >= 1 and rem_sec <= 10:
		if start_fireworks_event(false, float(rem_sec), false):
			_countdown_armed_for_eve = false
			_auto_triggered_for_eve = true


func _tick_countdown(delta: float) -> void:
	if _simulated_new_year_clock:
		_countdown_remaining = maxf(0.0, _countdown_remaining - delta)
		var cur_sec: int = clampi(60 - int(ceil(_countdown_remaining)), 50, 59)
		if _countdown_remaining > 0.0 and GameManager.has_method("set_debug_clock_hms"):
			if GameManager.get_game_second() != cur_sec:
				GameManager.call("set_debug_clock_hms", 23, 59, cur_sec)
	else:
		var rem_live: int = get_seconds_until_new_year()
		if rem_live < 0:
			_countdown_remaining = 0.0
		else:
			_countdown_remaining = minf(_countdown_remaining, float(rem_live))
			_countdown_remaining = maxf(0.0, _countdown_remaining - delta)

	var display_num: int = int(ceil(_countdown_remaining))
	if _is_viewing_active and display_num > 0 and display_num != _last_countdown_int:
		_show_countdown_overlay(display_num)

	if _countdown_remaining <= 0.0:
		_enter_new_year_transition()


func _enter_new_year_transition() -> void:
	_state = EventState.NEW_YEAR_TRANSITION
	_state_elapsed = 0.0
	if _simulated_new_year_clock:
		GameManager.set_debug_date_override(1, 1, false)
		if GameManager.has_method("set_debug_clock_hms"):
			GameManager.call("set_debug_clock_hms", 0, 0, 0)
		else:
			GameManager.set_debug_clock_hm(0, 0)
		if _town != null and is_instance_valid(_town) and _town.has_method("_update_realtime_lighting"):
			_town.call("_update_realtime_lighting", 1.0)

	# 0초 도달 시 직관 참여 중인 경우에만 신년 배너 노출 + 3초 박수 모션 동시 시작 (취소/미참여 백그라운드는 그대로 진행)
	if _is_viewing_active:
		_show_new_year_banner()
		_start_group_clap_motion(CLAP_DURATION_SEC)


func _tick_transition(delta: float) -> void:
	_state_elapsed += delta
	if _is_viewing_active:
		_update_banner_fade_progress(_state_elapsed)
	if _state_elapsed >= TRANSITION_HOLD_SEC:
		_finish_banner_fade_hidden()
		_state = EventState.FIREWORKS_SHOW
		_state_elapsed = 0.0
		_direct_view_elapsed_sec = 0.0
		_reset_cycle_scheduler_state()
		_start_next_cycle(FIRST_CYCLE_DELAY_SEC)


func _update_banner_fade_progress(elapsed: float) -> void:
	if _banner_box == null or not is_instance_valid(_banner_box):
		return
	var fade_out_start: float = BANNER_FADE_IN_SEC + BANNER_HOLD_SEC
	var fade_out_end: float = fade_out_start + BANNER_FADE_OUT_SEC
	if elapsed < BANNER_FADE_IN_SEC:
		var a_in: float = clampf(elapsed / maxf(0.01, BANNER_FADE_IN_SEC), 0.0, 1.0)
		_banner_box.visible = true
		_banner_box.modulate.a = a_in
	elif elapsed < fade_out_start:
		_banner_box.visible = true
		_banner_box.modulate.a = 1.0
	elif elapsed < fade_out_end:
		var t_out: float = clampf((elapsed - fade_out_start) / maxf(0.01, BANNER_FADE_OUT_SEC), 0.0, 1.0)
		_banner_box.visible = true
		_banner_box.modulate.a = 1.0 - (t_out * t_out)
	else:
		_finish_banner_fade_hidden()


func _finish_banner_fade_hidden() -> void:
	if _banner_tween != null and _banner_tween.is_valid():
		_banner_tween.kill()
		_banner_tween = null
	if _banner_box != null and is_instance_valid(_banner_box):
		_banner_box.modulate.a = 0.0
		_banner_box.visible = false
	if _overlay_layer != null and is_instance_valid(_overlay_layer) and _state != EventState.COUNTDOWN:
		_overlay_layer.visible = false


static func get_pause_probability_for_streak(streak: int) -> float:
	if streak <= 0:
		return 0.0
	if streak == 1:
		return PAUSE_PROB_STREAK_1
	if streak == 2:
		return PAUSE_PROB_STREAK_2
	return PAUSE_PROB_STREAK_3


static func _pick_weighted_key(weights: Dictionary, rng: RandomNumberGenerator, excluded_key: String = "") -> String:
	var total: float = 0.0
	for k: Variant in weights.keys():
		var ks: String = str(k)
		if ks == excluded_key:
			continue
		total += maxf(0.0, float(weights[k]))
	if total <= 0.0:
		for k_fb: Variant in weights.keys():
			if str(k_fb) != excluded_key:
				return str(k_fb)
		return "pop1"
	var roll: float = rng.randf() * total
	var accum: float = 0.0
	var last_key: String = ""
	for k2: Variant in weights.keys():
		var ks2: String = str(k2)
		if ks2 == excluded_key:
			continue
		last_key = ks2
		accum += maxf(0.0, float(weights[k2]))
		if roll <= accum:
			return ks2
	return last_key if not last_key.is_empty() else "pop1"


static func _pick_palette_for_style(style: String, rng: RandomNumberGenerator) -> String:
	var opts: Array = STYLE_PALETTES.get(style, ["vivid_orange_coral"]) as Array
	if opts.is_empty():
		return "vivid_orange_coral"
	return str(opts[rng.randi_range(0, opts.size() - 1)])


func generate_cycle_plan(rng: RandomNumberGenerator = null, force_len: int = 0) -> Array[Dictionary]:
	var r: RandomNumberGenerator = rng if rng != null else _rng
	var shell_count: int = force_len if (force_len >= CYCLE_MIN_SHELLS and force_len <= CYCLE_MAX_SHELLS) else r.randi_range(CYCLE_MIN_SHELLS, CYCLE_MAX_SHELLS)

	# 길이별 커튼/윌로우(curtain_cascade, pop3_2) 할당량: 3발=0~1, 4발=1, 5발=1~2
	var curtain_quota: int = 1
	if shell_count == 3:
		curtain_quota = 1 if r.randf() < 0.55 else 0
	elif shell_count == 4:
		curtain_quota = 1
	else:
		curtain_quota = 2 if r.randf() < 0.55 else 1

	var styles: Array[String] = []
	styles.resize(shell_count)
	for i_init: int in range(shell_count):
		styles[i_init] = ""

	# 5발에서 커튼/윌로우 2개 뽑히면 동시 상한(Web 1/Mobile 2)·겹침을 피하도록 양끝 슬롯(0, 4)에 분산 배치
	if curtain_quota == 2:
		styles[0] = _pick_weighted_key(CURTAIN_WILLOW_WEIGHTS, r)
		styles[shell_count - 1] = _pick_weighted_key(CURTAIN_WILLOW_WEIGHTS, r)
	elif curtain_quota == 1:
		var c_slot: int = r.randi_range(0, shell_count - 1)
		styles[c_slot] = _pick_weighted_key(CURTAIN_WILLOW_WEIGHTS, r)

	# 남은 슬롯에 나머지 프리셋(pop1, pop2, pop2_2, crackle_bloom) 가중치 랜덤 배분 (crackle_bloom 연속 겹침 회피)
	var last_crackle_slot: int = -10
	var crackle_count: int = 0
	for idx: int in range(shell_count):
		if not styles[idx].is_empty():
			continue
		var allow_crackle: bool = (crackle_count == 0) or (idx - last_crackle_slot >= 3 and crackle_count < 2)
		var picked: String = _pick_weighted_key(NON_CURTAIN_STYLE_WEIGHTS, r, "" if allow_crackle else "crackle_bloom")
		if picked == "crackle_bloom":
			last_crackle_slot = idx
			crackle_count += 1
		styles[idx] = picked

	var plan: Array[Dictionary] = []
	var prev_x: float = _last_launch_x
	for idx2: int in range(shell_count):
		var st: String = styles[idx2]
		var is_curtain: bool = CURTAIN_WILLOW_STYLES.has(st)
		var x_min: float = -3.2 if is_curtain else -7.2
		var x_max: float = 3.2 if is_curtain else 7.2
		var cx: float = r.randf_range(x_min, x_max)
		if absf(prev_x) < 100.0:
			for _retry: int in range(5):
				if absf(cx - prev_x) >= (2.4 if is_curtain else 3.2):
					break
				cx = r.randf_range(x_min, x_max)
		prev_x = cx
		var cz: float = r.randf_range(-38.0, -36.5)
		var cy: float = r.randf_range(26.4, 27.2) if is_curtain else r.randf_range(21.2, 24.2)
		var ascent_s: float = r.randf_range(1.02, 1.08) if is_curtain else r.randf_range(0.90, 0.98)
		var delay_s: float = 0.0
		if idx2 > 0:
			if shell_count == 5 and curtain_quota == 2:
				# 0번·4번 슬롯 사이 ~4.8s 간격 확보로 Web 동시 커튼/윌로우 상한(1)과 자연 분리
				delay_s = r.randf_range(INTRA_CYCLE_LEN5_TWO_CURTAIN_MIN_SEC, INTRA_CYCLE_LEN5_TWO_CURTAIN_MAX_SEC)
			else:
				delay_s = r.randf_range(INTRA_CYCLE_DELAY_MIN_SEC, INTRA_CYCLE_DELAY_MAX_SEC)
				if styles[idx2 - 1] == "crackle_bloom":
					delay_s += 0.22
		plan.append({
			"style": st,
			"x": cx,
			"z": cz,
			"y": cy,
			"palette": _pick_palette_for_style(st, r),
			"ascent": ascent_s,
			"sparkle": SPARKLE_WHITELIST_STYLES.has(st),
			"delay_after_prev": delay_s,
		})
	return plan


func decide_post_cycle_pause(rng: RandomNumberGenerator = null) -> Dictionary:
	var r: RandomNumberGenerator = rng if rng != null else _rng
	_non_pause_streak += 1
	_max_streak_observed = maxi(_max_streak_observed, _non_pause_streak)
	var prob: float = get_pause_probability_for_streak(_non_pause_streak)
	var should_pause: bool = (_non_pause_streak >= 3) or (r.randf() < prob)
	var trigger_streak: int = _non_pause_streak
	var duration_sec: float = 0.0
	if should_pause:
		duration_sec = r.randf_range(PAUSE_DURATION_MIN_SEC, PAUSE_DURATION_MAX_SEC)
		_non_pause_streak = 0
	return {
		"should_pause": should_pause,
		"trigger_streak": trigger_streak,
		"probability": prob,
		"duration_sec": duration_sec,
		"streak_after": _non_pause_streak,
	}


func _start_next_cycle(initial_delay_sec: float = 0.0) -> bool:
	# 단일 활성 사이클 방어: 이미 진행 중인 사이클 큐가 남아 있거나 600초 발사 마감 후에는 중복 생성 차단
	if _state_elapsed >= SHOW_TOTAL_SEC:
		return false
	if _show_phase == ShowPhase.LAUNCHING_CYCLE and _active_cycle_idx < _active_cycle_cues.size():
		return false

	var plan: Array[Dictionary] = generate_cycle_plan(_rng)
	# 직전 사이클 막판 커튼/윌로우가 아직 활성이면 첫 슬롯 커튼/윌로우 충돌을 피하도록 비커튼 슬롯과 교환(4발 이하)
	if plan.size() < 5 and not plan.is_empty() and CURTAIN_WILLOW_STYLES.has(str(plan[0].get("style", ""))):
		if not _can_launch_style_now(str(plan[0].get("style", ""))):
			for s_i: int in range(plan.size() - 1, 0, -1):
				if not CURTAIN_WILLOW_STYLES.has(str(plan[s_i].get("style", ""))):
					var tmp: Dictionary = plan[0]
					plan[0] = plan[s_i]
					plan[s_i] = tmp
					plan[0]["delay_after_prev"] = 0.0
					if float(plan[s_i].get("delay_after_prev", 0.0)) <= 0.0:
						plan[s_i]["delay_after_prev"] = _rng.randf_range(INTRA_CYCLE_DELAY_MIN_SEC, INTRA_CYCLE_DELAY_MAX_SEC)
					break

	_active_cycle_cues = plan
	_active_cycle_idx = 0
	_slot_wait_sec = maxf(0.0, initial_delay_sec)
	_show_phase = ShowPhase.LAUNCHING_CYCLE

	var cycle_styles: Array[String] = []
	var curtain_slots: Array[int] = []
	for ci: int in range(plan.size()):
		var st_c: String = str(plan[ci].get("style", ""))
		cycle_styles.append(st_c)
		if CURTAIN_WILLOW_STYLES.has(st_c):
			curtain_slots.append(ci)
	_cycle_history.append({
		"start_t": _state_elapsed,
		"first_launch_t": -1.0,
		"last_launch_t": -1.0,
		"shell_count": plan.size(),
		"launched_count": 0,
		"stopped_by_show_end": false,
		"styles": cycle_styles,
		"curtain_count": curtain_slots.size(),
		"curtain_slots": curtain_slots,
	})
	return true


func _can_launch_style_now(style: String) -> bool:
	if _vfx == null or not is_instance_valid(_vfx):
		return false
	if _vfx.has_method("get_diagnostics"):
		var vd: Dictionary = _vfx.call("get_diagnostics") as Dictionary
		if int(vd.get("active_shells", 0)) >= int(vd.get("max_shells", 3)):
			return false
	if CURTAIN_WILLOW_STYLES.has(style):
		if _vfx.has_method("get_active_willow_group_count") and _vfx.has_method("get_max_concurrent_willows"):
			if int(_vfx.call("get_active_willow_group_count")) >= int(_vfx.call("get_max_concurrent_willows")):
				return false
	elif style == "crackle_bloom":
		if _vfx.has_method("get_active_crackle_count") and _vfx.has_method("get_max_concurrent_crackles"):
			if int(_vfx.call("get_active_crackle_count")) >= int(_vfx.call("get_max_concurrent_crackles")):
				return false
	return true


func _is_vfx_busy() -> bool:
	var vfx_active: bool = _vfx != null and is_instance_valid(_vfx) and _vfx.has_method("is_busy") and bool(_vfx.call("is_busy"))
	return vfx_active or _has_pending_ssot_audio()


func _has_pending_ssot_audio() -> bool:
	if is_indoor_blocked():
		return false
	for ev: Dictionary in _timeline_events:
		if not bool(ev.get("pop_played", true)):
			return true
		if bool(ev.get("has_sparkle", false)) and float(ev.get("sparkle_audio_t", -1.0)) > 0.0 and not bool(ev.get("sparkle_played", true)):
			return true
	return false


func _tick_show(delta: float) -> void:
	_state_elapsed += delta
	# 직관 30초 무취소 완주 시: 직관 해제 직후 위로·응원 2컷 안내 대화창 1회 노출 + 세션 플래그 기록, 잔여 570초 백그라운드 연속
	if _is_viewing_active:
		_direct_view_elapsed_sec += delta
		if _direct_view_auto_exit_enabled and _direct_view_elapsed_sec >= DIRECT_VIEW_DURATION_SEC:
			var run_source_30s: String = _active_run_source if not _active_run_source.is_empty() else ("debug_f6" if _is_debug_session else "real_event")
			_exit_direct_viewing(true)
			_trigger_closing_dialogue_once(run_source_30s, "direct_30s")
	var vfx_busy: bool = _is_vfx_busy()

	# 600.0초(10분) 이후에는 신규 발사·신규 사이클·추가 정적 대기만 멈추고, 이미 발사된 셸은 자연 소멸(SHOW_DRAINING)
	if _state_elapsed >= SHOW_TOTAL_SEC and _show_phase != ShowPhase.SHOW_DRAINING:
		if _show_phase == ShowPhase.LAUNCHING_CYCLE and not _cycle_history.is_empty():
			var last_c: Dictionary = _cycle_history[_cycle_history.size() - 1]
			if int(last_c.get("launched_count", 0)) <= 0:
				_cycle_history.pop_back()
			elif _active_cycle_idx < _active_cycle_cues.size():
				last_c["stopped_by_show_end"] = true
		_active_cycle_cues.clear()
		_active_cycle_idx = 0
		_slot_wait_sec = 0.0
		_inter_cycle_wait_sec = 0.0
		_pause_remaining_sec = 0.0
		_pause_settle_elapsed = 0.0
		_pause_settle_clear_elapsed = 0.0
		_show_phase = ShowPhase.SHOW_DRAINING

	match _show_phase:
		ShowPhase.LAUNCHING_CYCLE:
			if _slot_wait_sec > 0.0:
				_slot_wait_sec = maxf(0.0, _slot_wait_sec - delta)
			if _slot_wait_sec <= 0.0 and _active_cycle_idx < _active_cycle_cues.size():
				var cue: Dictionary = _active_cycle_cues[_active_cycle_idx]
				var st: String = str(cue.get("style", "pop1"))
				if _can_launch_style_now(st):
					if _launch_cue(cue):
						_last_launch_x = float(cue.get("x", 0.0))
						_last_launch_elapsed_sec = _state_elapsed
						_total_launched_shells += 1
						_launched_style_counts[st] = int(_launched_style_counts.get(st, 0)) + 1
						if not _cycle_history.is_empty():
							var cur_c: Dictionary = _cycle_history[_cycle_history.size() - 1]
							if float(cur_c.get("first_launch_t", -1.0)) < 0.0:
								cur_c["first_launch_t"] = _state_elapsed
							cur_c["last_launch_t"] = _state_elapsed
							cur_c["launched_count"] = int(cur_c.get("launched_count", 0)) + 1
						_active_cycle_idx += 1
						if _active_cycle_idx < _active_cycle_cues.size():
							_slot_wait_sec = float(_active_cycle_cues[_active_cycle_idx].get("delay_after_prev", 1.2))
						else:
							_on_cycle_launches_completed()
		ShowPhase.INTER_CYCLE_GAP:
			_inter_cycle_wait_sec = maxf(0.0, _inter_cycle_wait_sec - delta)
			if _inter_cycle_wait_sec <= 0.0:
				_start_next_cycle(0.0)
		ShowPhase.PAUSE_SETTLE:
			# 정적 진입 전 직전 셸 잔광·예약 오디오가 과도하게 겹치지 않도록 정리 간격 대기
			_pause_settle_elapsed += delta
			if not vfx_busy:
				_pause_settle_clear_elapsed += delta
			else:
				_pause_settle_clear_elapsed = 0.0
			if _pause_settle_clear_elapsed >= PAUSE_SETTLE_BUFFER_SEC or _pause_settle_elapsed >= PAUSE_SETTLE_MAX_WAIT_SEC:
				_pause_remaining_sec = _pause_target_sec
				_pause_active_start_t = _state_elapsed
				_show_phase = ShowPhase.PAUSE_SILENCE
		ShowPhase.PAUSE_SILENCE:
			_pause_remaining_sec = maxf(0.0, _pause_remaining_sec - delta)
			if _pause_remaining_sec <= 0.0:
				_pause_history.append({
					"trigger_streak": _pending_pause_trigger_streak,
					"duration_sec": _pause_target_sec,
					"start_t": _pause_active_start_t,
					"end_t": _state_elapsed,
					"vfx_was_quiet": not vfx_busy,
				})
				_start_next_cycle(0.0)
		ShowPhase.SHOW_DRAINING:
			if _state_elapsed >= SHOW_TOTAL_SEC and not vfx_busy:
				_on_fireworks_show_completed()
		_:
			_start_next_cycle(0.0)


static func resolve_closing_locale(raw_locale: String = "") -> String:
	var cleaned: String = raw_locale.strip_edges()
	if cleaned.is_empty():
		return "en"
	var norm: String = RegionCountryHelper.normalize_language(cleaned)
	if norm in ["ko", "en", "ja", "zh"]:
		return norm
	return "en"


static func get_localized_closing_messages(raw_locale: String = "") -> PackedStringArray:
	var lang: String = resolve_closing_locale(raw_locale)
	var out := PackedStringArray()
	for entry: Dictionary in CLOSING_MESSAGES_I18N:
		var msg: String = str(entry.get(lang, ""))
		if msg.is_empty():
			msg = str(entry.get("en", ""))
		if msg.is_empty():
			msg = str(entry.get("ko", ""))
		out.append(msg)
	return out


func _build_closing_dialogue_lines(lang_override: String = "") -> Array[Dictionary]:
	var raw_lang: String = lang_override
	if raw_lang.is_empty() and is_instance_valid(LocaleManager):
		raw_lang = str(LocaleManager.get_language())
	var msgs: PackedStringArray = get_localized_closing_messages(raw_lang)
	var lines: Array[Dictionary] = []
	for i: int in range(CLOSING_MESSAGES_I18N.size()):
		var entry: Dictionary = CLOSING_MESSAGES_I18N[i]
		var fallback_ko: String = str(entry.get("ko", ""))
		var resolved: String = msgs[i] if i < msgs.size() else fallback_ko
		lines.append({
			"speaker_id": "system",
			"speaker_name": "안내",
			"style": "system",
			"text": resolved,
			"_raw_text": fallback_ko,
			"text_i18n": entry.duplicate(true),
		})
	return lines


func cancel_closing_dialogue_if_active() -> void:
	_cancel_closing_dialogue_if_active()


func _cancel_closing_dialogue_if_active() -> void:
	if is_instance_valid(DialogueManager) and DialogueManager.is_dialogue_active():
		if DialogueManager.get_active_dialogue_id() == CLOSING_DIALOGUE_ID:
			DialogueManager.cancel_dialogue()


func _on_fireworks_show_completed() -> void:
	var run_source: String = _active_run_source if not _active_run_source.is_empty() else ("debug_f6" if _is_debug_session else "real_event")
	var can_trigger: bool = is_fireworks_session_active() and (not _closing_dialogue_triggered_for_run)
	stop_event_and_restore(true)
	if can_trigger:
		_trigger_closing_dialogue_once(run_source, "show_600s")


func _trigger_closing_dialogue_once(source_tag: String = "", stage_tag: String = "") -> bool:
	if _closing_dialogue_triggered_for_run:
		return false
	if is_indoor_blocked():
		return false
	var active_world: Node3D = _active_zone_node if (_active_zone_node != null and is_instance_valid(_active_zone_node)) else _town
	if active_world == null or not is_instance_valid(active_world) or not active_world.is_visible_in_tree():
		return false
	if not is_instance_valid(DialogueManager):
		return false
	if DialogueManager.is_dialogue_active():
		return false
	var lines: Array[Dictionary] = _build_closing_dialogue_lines()
	if lines.is_empty():
		return false
	_closing_dialogue_triggered_for_run = true
	var opened: bool = DialogueManager.start_inline_dialogue(
		CLOSING_DIALOGUE_ID,
		lines,
		{
			"interaction_source": "new_year_fireworks_closing",
			"fireworks_source": source_tag if not source_tag.is_empty() else _active_run_source,
			"fireworks_stage": stage_tag,
		},
		[]
	)
	if opened:
		_closing_dialogue_trigger_count += 1
		_closing_dialogue_last_source = source_tag if not source_tag.is_empty() else _active_run_source
		_closing_dialogue_trigger_stage = stage_tag
		return true
	_closing_dialogue_triggered_for_run = false
	return false


func _on_cycle_launches_completed() -> void:
	_active_cycle_cues.clear()
	_active_cycle_idx = 0
	_slot_wait_sec = 0.0
	var decision: Dictionary = decide_post_cycle_pause(_rng)
	if bool(decision.get("should_pause", false)):
		_pending_pause_trigger_streak = int(decision.get("trigger_streak", 1))
		_pause_target_sec = float(decision.get("duration_sec", 1.5))
		_pause_remaining_sec = 0.0
		_pause_settle_elapsed = 0.0
		_pause_settle_clear_elapsed = 0.0
		_show_phase = ShowPhase.PAUSE_SETTLE
	else:
		_inter_cycle_wait_sec = _rng.randf_range(INTER_CYCLE_BEAT_MIN_SEC, INTER_CYCLE_BEAT_MAX_SEC)
		_show_phase = ShowPhase.INTER_CYCLE_GAP


func _launch_cue(cue: Dictionary) -> bool:
	var cx: float = float(cue.get("x", 0.0))
	var dz_rel: float = float(cue.get("z", CENTRAL_MOUNTAIN_WORLD_ANCHOR.z)) - CENTRAL_MOUNTAIN_WORLD_ANCHOR.z
	var cy: float = float(cue.get("y", 22.0))
	var anchor_world: Vector3 = get_central_mountain_world_pos()
	var launch_pos := Vector3(anchor_world.x + cx * 0.84, anchor_world.y + 4.8, anchor_world.z + dz_rel - 1.2)
	var apex_pos := Vector3(anchor_world.x + cx, anchor_world.y + cy, anchor_world.z + dz_rel)
	_last_launch_world_pos = launch_pos
	_last_apex_world_pos = apex_pos
	var style: String = str(cue.get("style", "pop1"))
	var palette: String = str(cue.get("palette", "vivid_orange_coral"))
	var ascent_s: float = clampf(float(cue.get("ascent", 0.96)), 0.55, 1.55)
	var has_sparkle: bool = bool(cue.get("sparkle", false)) and SPARKLE_WHITELIST_STYLES.has(style)

	# 단일 SSOT 타임라인 이벤트 등록 (오디오·VFX가 동일한 firework_id, launch_t, burst_t, pattern_type 참조)
	var fw_id: int = _next_firework_id
	_next_firework_id += 1
	_timeline_events_created += 1
	var listener_pos: Vector3 = _get_active_listener_origin()
	var launch_dist: float = launch_pos.distance_to(listener_pos)
	var apex_dist: float = apex_pos.distance_to(listener_pos)
	var launch_t: float = _state_elapsed
	var burst_t: float = launch_t + ascent_s
	var pop_delay: float = FireworksVfxScript.compute_pop_delay_sec(apex_dist, apex_pos.y)
	var pop_audio_t: float = burst_t + pop_delay
	var sparkle_audio_t: float = (pop_audio_t + FireworksVfxScript.compute_sparkle_after_pop_sec(apex_dist, style)) if has_sparkle else -1.0

	var ssot_ev: Dictionary = {
		"firework_id": fw_id,
		"launch_t": launch_t,
		"burst_t": burst_t,
		"pop_audio_t": pop_audio_t,
		"sparkle_audio_t": sparkle_audio_t,
		"pattern_type": style,
		"palette": palette,
		"launch_pos": launch_pos,
		"apex_pos": apex_pos,
		"mountain_anchor_world": anchor_world,
		"launch_dist": launch_dist,
		"apex_dist": apex_dist,
		"ascent_s": ascent_s,
		"has_sparkle": has_sparkle,
		"whistle_played": _is_viewing_active,
		"pop_played": _is_viewing_active,
		"sparkle_played": _is_viewing_active,
		"vfx_spawned": false,
		"spawn_mode": "pending",
	}
	_timeline_events.append(ssot_ev)

	# 실내/광산 차단 중에는 오디오·VFX 모두 스폰하지 않고 타임라인만 유지
	if is_indoor_blocked():
		ssot_ev["whistle_played"] = true
		ssot_ev["pop_played"] = true
		ssot_ev["sparkle_played"] = true
		return true

	# 백그라운드 구간: SSOT 타임라인이 launch_t에 맞춰 whistle 오디오 즉시 재생 (VFX 중복 재생 0)
	if not _is_viewing_active:
		if _audio_pool != null and is_instance_valid(_audio_pool) and _audio_pool.has_method("play_firework_sound"):
			_audio_pool.call("play_firework_sound", "whistle", launch_dist, 0.0)
		ssot_ev["whistle_played"] = true

	# 카메라 미오픈·하늘 미주시 구간: VFX 미스폰 + 최근 MAX_LINGER_SEC 유효 버스트용 링 버퍼에만 기록
	if not _vfx_gated_visible:
		_push_event_to_ring_buffer(ssot_ev)
		return true

	# 하늘 주시/직관 중이라도 프레임당 스폰 상한(MAX_VISUAL_SPAWNS_PER_FRAME)을 초과하면 링 버퍼로 지연해 스터터 방지
	if _visual_spawns_this_frame >= MAX_VISUAL_SPAWNS_PER_FRAME:
		_push_event_to_ring_buffer(ssot_ev)
		return true

	var ok_now: bool = _spawn_synced_ascent_shell(ssot_ev, "direct")
	if ok_now:
		_apply_audio_reactive_vfx_modulation(style)
	return ok_now


func _spawn_synced_ascent_shell(ssot_ev: Dictionary, mode_tag: String) -> bool:
	if _vfx == null or not is_instance_valid(_vfx) or not _vfx.has_method("launch_shell"):
		return false
	var style: String = str(ssot_ev.get("pattern_type", "pop1"))
	var launch_pos: Vector3 = ssot_ev.get("launch_pos", CENTRAL_MOUNTAIN_WORLD_ANCHOR + Vector3(0.0, 4.8, -1.2)) as Vector3
	var apex_pos: Vector3 = ssot_ev.get("apex_pos", CENTRAL_MOUNTAIN_WORLD_ANCHOR + Vector3(0.0, 22.0, 0.0)) as Vector3
	var palette: String = str(ssot_ev.get("palette", "vivid_orange_coral"))
	var ascent_s: float = clampf(float(ssot_ev.get("ascent_s", 0.96)), 0.55, 1.55)
	var has_sparkle: bool = bool(ssot_ev.get("has_sparkle", false))
	var launch_t: float = float(ssot_ev.get("launch_t", _state_elapsed))
	var burst_t: float = float(ssot_ev.get("burst_t", launch_t + ascent_s))

	var ok: bool = bool(_vfx.call("launch_shell", style, launch_pos, apex_pos, palette, ascent_s, has_sparkle))
	if not ok:
		return false

	# SSOT launch_t / burst_t 진행도에 맞춰 상승 경과·위치·트레일 스냅 -> 정확한 burst_t 박자에 폭발
	var shells_raw: Variant = _vfx.get("_shells")
	if shells_raw is Array and not (shells_raw as Array).is_empty():
		var sh_list: Array = shells_raw as Array
		var sh: Dictionary = sh_list[sh_list.size() - 1] as Dictionary
		var dur: float = maxf(0.10, ascent_s)
		var synced_elapsed: float = clampf(_state_elapsed - launch_t, 0.0, maxf(0.0, dur - 0.04))
		sh["duration"] = dur
		sh["elapsed"] = synced_elapsed
		if synced_elapsed > 0.001:
			var t_prog: float = clampf(synced_elapsed / dur, 0.0, 1.0)
			var ease_t: float = 1.0 - pow(1.0 - t_prog, 1.70)
			var cur_pos: Vector3 = launch_pos.lerp(apex_pos, ease_t)
			cur_pos.x += sin(t_prog * PI) * 0.42
			var prev_t: float = maxf(0.0, t_prog - 0.08)
			var prev_pos: Vector3 = launch_pos.lerp(apex_pos, 1.0 - pow(1.0 - prev_t, 1.70))
			prev_pos.x += sin(prev_t * PI) * 0.42
			sh["pos"] = cur_pos
			sh["trail"] = [cur_pos, prev_pos]
		var predicted_burst_t: float = _state_elapsed + (dur - synced_elapsed)
		_last_vfx_sync_beat_error_sec = absf(predicted_burst_t - burst_t)

	ssot_ev["vfx_spawned"] = true
	ssot_ev["spawn_mode"] = mode_tag
	_visual_spawns_this_frame += 1
	return true


## burst_t 경과 후 MAX_LINGER_SEC 이내에 하늘을 올려다본 경우: 상승 재시작 없이 즉시 개화·잔광 상태로 스냅
func _spawn_lingering_burst_snap(ssot_ev: Dictionary, linger_age_sec: float) -> bool:
	if _vfx == null or not is_instance_valid(_vfx) or not _vfx.has_method("_detonate_shell"):
		return false
	var style: String = str(ssot_ev.get("pattern_type", "pop1"))
	if style in ["pop3_2", "curtain_cascade"]:
		if _vfx.has_method("get_active_willow_group_count") and _vfx.has_method("get_max_concurrent_willows"):
			if int(_vfx.call("get_active_willow_group_count")) >= int(_vfx.call("get_max_concurrent_willows")):
				return false
	elif style == "crackle_bloom":
		if _vfx.has_method("get_active_crackle_count") and _vfx.has_method("get_max_concurrent_crackles"):
			if int(_vfx.call("get_active_crackle_count")) >= int(_vfx.call("get_max_concurrent_crackles")):
				return false

	if _vfx.has_method("_build_render_meshes"):
		_vfx.call("_build_render_meshes")
	if _vfx.has_method("_ensure_flash_lights"):
		_vfx.call("_ensure_flash_lights")

	var pal_id: String = str(ssot_ev.get("palette", "vivid_orange_coral"))
	var pal: Dictionary = FireworksVfxScript.PALETTES.get(pal_id, FireworksVfxScript.PALETTES["vivid_orange_coral"]) as Dictionary
	var willow_gid: int = 0
	var crackle_gid: int = 0
	if style in ["pop3_2", "curtain_cascade"]:
		willow_gid = int(_vfx.get("_next_willow_group_id"))
		_vfx.set("_next_willow_group_id", willow_gid + 1)
	elif style == "crackle_bloom":
		crackle_gid = int(_vfx.get("_next_crackle_group_id"))
		_vfx.set("_next_crackle_group_id", crackle_gid + 1)
	var sid: int = int(_vfx.get("_next_shell_id"))
	_vfx.set("_next_shell_id", sid + 1)

	var apex_pos: Vector3 = ssot_ev.get("apex_pos", CENTRAL_MOUNTAIN_WORLD_ANCHOR + Vector3(0.0, 22.0, 0.0)) as Vector3
	var strands_before: int = (_vfx.get("_strands") as Array).size() if (_vfx.get("_strands") is Array) else 0
	var snap_sh: Dictionary = {
		"shell_id": sid,
		"style": style,
		"apex": apex_pos,
		"palette": pal,
		"has_sparkle_burst": bool(ssot_ev.get("has_sparkle", false)),
		"willow_group_id": willow_gid,
		"crackle_group_id": crackle_gid,
	}
	_vfx.call("_detonate_shell", snap_sh)
	_apply_audio_reactive_vfx_modulation(style, strands_before)

	# 경과 시간(linger_age_sec)만큼 소량 전진시켜 개화·잔광 위상에 자연스럽게 스냅
	var advance_total: float = clampf(linger_age_sec * 0.30, 0.04, 0.36)
	var remain: float = advance_total
	while remain > 0.005:
		var chunk: float = minf(remain, 0.06)
		_vfx.call("step", chunk)
		remain -= chunk

	_last_vfx_sync_beat_error_sec = 0.0
	ssot_ev["vfx_spawned"] = true
	ssot_ev["spawn_mode"] = "burst_snap"
	_visual_spawns_this_frame += 1
	return true


func _push_event_to_ring_buffer(ssot_ev: Dictionary) -> void:
	if _sky_cue_ring_buffer.size() < RING_BUFFER_CAPACITY:
		_sky_cue_ring_buffer.append(ssot_ev)
	else:
		_sky_cue_ring_buffer[_ring_buffer_write_idx % RING_BUFFER_CAPACITY] = ssot_ev
	_ring_buffer_write_idx = (_ring_buffer_write_idx + 1) % RING_BUFFER_CAPACITY
	_ring_buffer_total_enqueued += 1


func _prune_expired_ring_buffer_entries() -> void:
	if _sky_cue_ring_buffer.is_empty():
		return
	var i: int = _sky_cue_ring_buffer.size() - 1
	while i >= 0:
		var rec: Dictionary = _sky_cue_ring_buffer[i]
		var burst_t: float = float(rec.get("burst_t", -999.0))
		if bool(rec.get("vfx_spawned", false)) or (_state_elapsed > burst_t + MAX_LINGER_SEC):
			if not bool(rec.get("vfx_spawned", false)):
				_ring_buffer_expired_count += 1
			_sky_cue_ring_buffer.remove_at(i)
		i -= 1


func _drain_ring_buffer_if_sky_visible() -> void:
	_prune_expired_ring_buffer_entries()
	if not _vfx_gated_visible or is_indoor_blocked() or _sky_cue_ring_buffer.is_empty():
		return
	while _visual_spawns_this_frame < MAX_VISUAL_SPAWNS_PER_FRAME and not _sky_cue_ring_buffer.is_empty():
		# MAX_LINGER_SEC 내 유효 이벤트 중 최신 1건만 프레임당 스폰 상한(<=1) 내에서 꺼내 과거 버스트 폭주/스터터 방지
		var best_idx: int = -1
		var best_burst_t: float = -1.0
		for i: int in range(_sky_cue_ring_buffer.size()):
			var rec: Dictionary = _sky_cue_ring_buffer[i]
			var bt: float = float(rec.get("burst_t", -999.0))
			if _state_elapsed > bt + MAX_LINGER_SEC:
				continue
			if bt >= best_burst_t:
				best_burst_t = bt
				best_idx = i
		if best_idx < 0:
			_sky_cue_ring_buffer.clear()
			return
		var picked: Dictionary = _sky_cue_ring_buffer[best_idx]
		_sky_cue_ring_buffer.remove_at(best_idx)
		var bt_picked: float = float(picked.get("burst_t", _state_elapsed))
		var spawned: bool = false
		if _state_elapsed < bt_picked:
			spawned = _spawn_synced_ascent_shell(picked, "ascent_sync")
			if spawned:
				_apply_audio_reactive_vfx_modulation(str(picked.get("pattern_type", "pop1")))
				_ring_buffer_ascent_sync_count += 1
		else:
			var linger_age: float = maxf(0.0, _state_elapsed - bt_picked)
			spawned = _spawn_lingering_burst_snap(picked, linger_age)
			if spawned:
				_ring_buffer_burst_snap_count += 1
		if spawned:
			_ring_buffer_total_drained += 1
		else:
			break


func _tick_ssot_timeline_audio() -> void:
	if _timeline_events.is_empty():
		return
	var blocked: bool = is_indoor_blocked()
	var i: int = _timeline_events.size() - 1
	while i >= 0:
		var ev: Dictionary = _timeline_events[i]
		if not _is_viewing_active and not blocked:
			var style: String = str(ev.get("pattern_type", "pop1"))
			var apex_dist: float = float(ev.get("apex_dist", 44.0))
			if not bool(ev.get("whistle_played", false)) and _state_elapsed >= float(ev.get("launch_t", 0.0)):
				if _audio_pool != null and is_instance_valid(_audio_pool) and _audio_pool.has_method("play_firework_sound"):
					_audio_pool.call("play_firework_sound", "whistle", float(ev.get("launch_dist", 44.0)), 0.0)
				ev["whistle_played"] = true
			if not bool(ev.get("pop_played", false)) and _state_elapsed >= float(ev.get("pop_audio_t", 0.0)):
				var pop_vol_off: float = 0.6 if style in ["pop2", "pop2_2", "pop3_2", "curtain_cascade", "crackle_bloom"] else 0.0
				if _audio_pool != null and is_instance_valid(_audio_pool) and _audio_pool.has_method("play_firework_sound"):
					_audio_pool.call("play_firework_sound", "pop", apex_dist, pop_vol_off)
				ev["pop_played"] = true
				if _vfx_gated_visible:
					_apply_audio_reactive_vfx_modulation(style)
			if bool(ev.get("has_sparkle", false)) and float(ev.get("sparkle_audio_t", -1.0)) > 0.0 and not bool(ev.get("sparkle_played", false)):
				if _state_elapsed >= float(ev.get("sparkle_audio_t", 0.0)):
					var sp_vol_off: float = 0.4 if style == "crackle_bloom" else 0.0
					if _audio_pool != null and is_instance_valid(_audio_pool) and _audio_pool.has_method("play_firework_sound"):
						_audio_pool.call("play_firework_sound", "sparkle", apex_dist, sp_vol_off)
					ev["sparkle_played"] = true
		elif blocked:
			ev["whistle_played"] = true
			ev["pop_played"] = true
			ev["sparkle_played"] = true

		var expire_t: float = maxf(float(ev.get("burst_t", 0.0)) + MAX_LINGER_SEC + 1.5, float(ev.get("sparkle_audio_t", -1.0)) + 0.5)
		var audio_done: bool = bool(ev.get("pop_played", true)) and ((not bool(ev.get("has_sparkle", false))) or bool(ev.get("sparkle_played", true)))
		if _state_elapsed > expire_t and audio_done:
			_timeline_events.remove_at(i)
		i -= 1


func _sample_sfx_bus_level_norm() -> float:
	var sfx_idx: int = AudioServer.get_bus_index(&"SFX")
	var peak_db: float = -80.0
	if sfx_idx >= 0:
		var ch_cnt: int = AudioServer.get_bus_channels(sfx_idx)
		if ch_cnt > 0:
			peak_db = maxf(
				AudioServer.get_bus_peak_volume_left_db(sfx_idx, 0),
				AudioServer.get_bus_peak_volume_right_db(sfx_idx, 0)
			)
	# 헤드리스/더미 오디오 드라이버(peak=-200/-80 dB)에서는 현재 불꽃 슬롯 실효 dB 기반 폴백으로 일관된 강도 산출
	if peak_db <= -75.0:
		peak_db = clampf(_last_active_slot_db, -24.0, 4.5)
	_last_audio_bus_level_norm = clampf((peak_db + 20.0) / 24.0, 0.0, 1.0)
	return _last_audio_bus_level_norm


## 사운드 패턴 가중치 + SFX 버스 레벨에 따라 발광(flash/brightness) 및 확산 강도(속도)를 안전 상한 내 연동
func _apply_audio_reactive_vfx_modulation(pattern_type: String, strand_start_idx: int = -1) -> float:
	var pat_w: float = float(PATTERN_INTENSITY_WEIGHTS.get(pattern_type, 1.04))
	var bus_norm: float = _sample_sfx_bus_level_norm()
	var intensity: float = clampf(pat_w * lerpf(0.92, 1.14, bus_norm), 0.90, 1.32)
	_last_audio_reactive_intensity = intensity
	if _vfx == null or not is_instance_valid(_vfx) or not _vfx_gated_visible:
		return intensity

	var flash_lights_raw: Variant = _vfx.get("_flash_lights")
	var max_flash_e: float = float(_vfx.call("get_max_flash_energy")) * 1.15 if _vfx.has_method("get_max_flash_energy") else 1.75
	if flash_lights_raw is Array:
		for fl_v: Variant in (flash_lights_raw as Array):
			if fl_v is OmniLight3D and is_instance_valid(fl_v) and (fl_v as OmniLight3D).visible:
				var fl := fl_v as OmniLight3D
				fl.light_energy = clampf(fl.light_energy * clampf(intensity, 0.95, 1.15), 0.0, max_flash_e)

	if strand_start_idx >= 0:
		var strands_raw: Variant = _vfx.get("_strands")
		if strands_raw is Array:
			var strands_arr: Array = strands_raw as Array
			var spread_scale: float = lerpf(0.96, 1.10, bus_norm)
			var is_willow_pat: bool = pattern_type in ["pop3_2", "curtain_cascade"]
			for si: int in range(strand_start_idx, strands_arr.size()):
				var st: Dictionary = strands_arr[si] as Dictionary
				st["brightness_gain"] = clampf(float(st.get("brightness_gain", 1.10)) * lerpf(0.96, 1.12, bus_norm), 0.95, 1.24)
				if not is_willow_pat and st.get("vel") is Vector3:
					st["vel"] = (st["vel"] as Vector3) * spread_scale
	return intensity


func _get_active_player() -> Node:
	if _active_zone_node != null and is_instance_valid(_active_zone_node) and _active_zone_node.is_visible_in_tree():
		var zp: Node = _active_zone_node.get("_player") as Node
		if zp == null:
			zp = _active_zone_node.get_node_or_null("Player3D")
		if zp != null and is_instance_valid(zp):
			return zp
	if _town != null and is_instance_valid(_town):
		var tp: Node = _town.get("_player") as Node
		if tp == null:
			tp = _town.get_node_or_null("Player3D")
		if tp != null and is_instance_valid(tp):
			return tp
	return null


func _get_active_sky_sample_points() -> Array[Vector3]:
	return PhotoCameraPitchController3D.build_mountain_sky_sample_points(
		get_central_mountain_world_pos(),
		SKY_SPAWN_LOCAL_OFFSETS
	)


func _get_active_listener_origin() -> Vector3:
	var cam: Camera3D = _resolve_active_camera()
	if cam != null and is_instance_valid(cam) and cam.is_inside_tree():
		return cam.global_position
	return FIREWORKS_CAM_POS


func _resolve_active_camera() -> Camera3D:
	var player: Node = _get_active_player()
	if player != null and is_instance_valid(player):
		var pcam: Variant = player.get("_camera")
		if pcam is Camera3D and is_instance_valid(pcam):
			return pcam as Camera3D
		var child_cam: Camera3D = player.get_node_or_null("Camera3D") as Camera3D
		if child_cam != null and is_instance_valid(child_cam):
			return child_cam
	if is_inside_tree():
		var vp: Viewport = get_viewport()
		if vp != null:
			return vp.get_camera_3d()
	return null


func _evaluate_camera_sky_visibility() -> bool:
	if is_indoor_blocked():
		return false
	if _is_viewing_active:
		return true
	var player: Node = _get_active_player()
	if player == null or not is_instance_valid(player):
		return false
	return PhotoCameraPitchController3D.is_outdoor_camera_looking_at_mountain_sky(
		player,
		get_central_mountain_world_pos(),
		SKY_SPAWN_LOCAL_OFFSETS,
		3.0
	)


func _update_sky_visibility_and_vfx_gate(delta: float) -> void:
	if is_indoor_blocked():
		_camera_looking_at_sky = false
		_vfx_gated_visible = false
		_sky_audio_target_offset_db = BACKGROUND_AUDIO_ATTEN_DB
		if _vfx != null and is_instance_valid(_vfx):
			if _vfx.visible:
				_vfx.visible = false
			if _vfx.has_method("is_busy") and bool(_vfx.call("is_busy")) and _vfx.has_method("clear_all"):
				_vfx.call("clear_all")
		if _audio_pool != null and is_instance_valid(_audio_pool) and _audio_pool.has_method("get_active_playing_count"):
			if int(_audio_pool.call("get_active_playing_count")) > 0 and _audio_pool.has_method("stop_all"):
				_audio_pool.call("stop_all")
		return
	_camera_looking_at_sky = _evaluate_camera_sky_visibility()
	_vfx_gated_visible = _is_viewing_active or _camera_looking_at_sky
	if _vfx != null and is_instance_valid(_vfx):
		if _vfx.visible != _vfx_gated_visible:
			_vfx.visible = _vfx_gated_visible
	_sky_audio_target_offset_db = 0.0 if _vfx_gated_visible else BACKGROUND_AUDIO_ATTEN_DB
	var smooth_alpha: float = clampf(SKY_AUDIO_SMOOTH_RATE * maxf(0.0, delta), 0.0, 1.0)
	_sky_audio_offset_db = lerpf(_sky_audio_offset_db, _sky_audio_target_offset_db, smooth_alpha)
	if absf(_sky_audio_offset_db - _sky_audio_target_offset_db) < 0.02:
		_sky_audio_offset_db = _sky_audio_target_offset_db


func _get_joya_bell_duck_state() -> Dictionary:
	var result: Dictionary = {"ducked": false, "factor": 0.0, "ducked_players": []}
	if _town == null or not is_instance_valid(_town):
		return result
	var jp_ev: Node = _town.call("get_new_year_jp_event") as Node if _town.has_method("get_new_year_jp_event") else _town.get_node_or_null("NewYearJpEvent3D")
	if jp_ev == null or not is_instance_valid(jp_ev):
		return result
	var bell: Node = jp_ev.get("_joya_bell") as Node
	if bell == null or not is_instance_valid(bell):
		return result
	var bell_audio: Node = bell.get("_audio") as Node
	if bell_audio == null or not is_instance_valid(bell_audio):
		return result
	var ducked: bool = bool(bell_audio.call("is_ducked")) if bell_audio.has_method("is_ducked") else false
	var factor: float = float(bell_audio.call("get_duck_factor")) if bell_audio.has_method("get_duck_factor") else 0.0
	var tracked_arr: Array = []
	var raw_ducked: Variant = bell_audio.get("_ducked_fireworks_players")
	if raw_ducked is Array:
		for entry: Variant in (raw_ducked as Array):
			if entry is Dictionary:
				var p_ref: Variant = (entry as Dictionary).get("player")
				if p_ref is AudioStreamPlayer and is_instance_valid(p_ref):
					tracked_arr.append(p_ref)
	result["ducked"] = ducked
	result["factor"] = factor
	result["ducked_players"] = tracked_arr
	return result


## 불꽃 오디오 풀 슬롯별 기준치(base_db) 보존 + 하늘 시야 dB 감쇠/복귀 스무딩 적용
## - 제야의 종(bell.wav/bell2.wav) 더킹 활성 시 기존 더킹 대상 플레이어 제어권을 양보(충돌 0)하고,
##   더킹 중 신규 재생된 슬롯에도 종 더킹 오프셋(-36 * factor)을 중첩 적용합니다.
func _sync_fireworks_audio_attenuation() -> void:
	if _audio_pool == null or not is_instance_valid(_audio_pool):
		return
	var players_raw: Variant = _audio_pool.get("_pool_players")
	var meta_raw: Variant = _audio_pool.get("_pool_meta")
	if not (players_raw is Array) or not (meta_raw is Array):
		return
	var players: Array = players_raw as Array
	var metas: Array = meta_raw as Array
	var duck_state: Dictionary = _get_joya_bell_duck_state()
	var bell_ducked: bool = bool(duck_state.get("ducked", false))
	var bell_factor: float = float(duck_state.get("factor", 0.0))
	var bell_owned_players: Array = duck_state.get("ducked_players", []) as Array
	_bell_ducking_active_last = bell_ducked

	var count: int = mini(players.size(), metas.size())
	for i: int in range(count):
		var p: AudioStreamPlayer = players[i] as AudioStreamPlayer
		if p == null or not is_instance_valid(p):
			continue
		var meta: Dictionary = metas[i] as Dictionary
		var smsec: int = int(meta.get("started_msec", 0))
		if not p.playing or smsec <= 0:
			continue
		var prev_rec: Dictionary = _slot_audio_track.get(i, {}) as Dictionary
		var prev_applied_db: float = float(prev_rec.get("last_applied_db", -999.0))
		var is_new_play: bool = (
			int(prev_rec.get("started_msec", -1)) != smsec
			or (not bell_ducked and prev_applied_db > -900.0 and absf(p.volume_db - prev_applied_db) > 0.05)
		)
		var base_db: float = float(prev_rec.get("base_db", p.volume_db))
		if is_new_play:
			base_db = p.volume_db
			_slot_audio_track[i] = {
				"started_msec": smsec,
				"base_db": base_db,
				"last_applied_db": base_db,
				"kind": str(meta.get("kind", "")),
			}
		if bell_ducked:
			# 이미 제야의 종 더킹이 제어 중인 슬롯은 절대 덮어쓰지 않음 (bell/bell2 더킹 우선)
			if bell_owned_players.has(p):
				if is_new_play:
					var duck_db: float = maxf(-80.0, base_db + _sky_audio_offset_db - 36.0 * bell_factor)
					p.volume_db = duck_db
					(_slot_audio_track[i] as Dictionary)["last_applied_db"] = duck_db
				continue
			var duck_new_db: float = maxf(-80.0, base_db + _sky_audio_offset_db - 36.0 * bell_factor)
			p.volume_db = duck_new_db
			(_slot_audio_track[i] as Dictionary)["last_applied_db"] = duck_new_db
		else:
			var next_db: float = clampf(base_db + _sky_audio_offset_db, -80.0, 6.0)
			p.volume_db = next_db
			(_slot_audio_track[i] as Dictionary)["last_applied_db"] = next_db
			_last_active_slot_db = maxf(_last_active_slot_db, next_db)


func _show_countdown_overlay(sec_num: int) -> void:
	_last_countdown_int = sec_num
	if _audio_pool != null and is_instance_valid(_audio_pool) and _audio_pool.has_method("play_countdown_tick"):
		_audio_pool.call("play_countdown_tick", sec_num)
	if _overlay_layer == null or not is_instance_valid(_overlay_layer):
		return
	_refresh_localized_ui()
	_overlay_layer.visible = true
	if _banner_box != null:
		_banner_box.visible = false
	if _countdown_box != null:
		_countdown_box.visible = true
	if _countdown_number_label != null:
		_countdown_number_label.text = str(sec_num)
		_countdown_number_label.pivot_offset = _countdown_number_label.size * 0.5
		if _countdown_tween != null and _countdown_tween.is_valid():
			_countdown_tween.kill()
		_countdown_number_label.modulate = Color(1.0, 1.0, 1.0, 0.25)
		_countdown_number_label.scale = Vector2(1.22, 1.22)
		_countdown_tween = create_tween()
		_countdown_tween.set_parallel(true)
		_countdown_tween.tween_property(_countdown_number_label, "modulate:a", 1.0, 0.24).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		_countdown_tween.tween_property(_countdown_number_label, "scale", Vector2.ONE, 0.30).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _show_new_year_banner() -> void:
	if _overlay_layer == null or not is_instance_valid(_overlay_layer):
		return
	_refresh_localized_ui()
	_overlay_layer.visible = true
	if _countdown_box != null:
		_countdown_box.visible = false
	if _banner_box != null:
		_banner_box.visible = true
		_banner_box.modulate = Color(1.0, 1.0, 1.0, 0.0)
		if _banner_tween != null and _banner_tween.is_valid():
			_banner_tween.kill()
		_banner_tween = create_tween()
		_banner_tween.tween_property(_banner_box, "modulate:a", 1.0, BANNER_FADE_IN_SEC).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
		_banner_tween.tween_interval(BANNER_HOLD_SEC)
		_banner_tween.tween_property(_banner_box, "modulate:a", 0.0, BANNER_FADE_OUT_SEC).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
		_banner_tween.tween_callback(_finish_banner_fade_hidden)


func _hide_overlay() -> void:
	if _overlay_layer != null and is_instance_valid(_overlay_layer):
		_overlay_layer.visible = false
	if _countdown_box != null and is_instance_valid(_countdown_box):
		_countdown_box.visible = false
	if _banner_box != null and is_instance_valid(_banner_box):
		_banner_box.visible = false


static func compute_gather_slot(character_id: String) -> Dictionary:
	var idx: int = GATHER_ORDER.find(character_id)
	if idx < 0:
		return {}
	# 치이카와를 정남단(90°) 중앙에 배치하고 8명이 원형(45° 간격)으로 모여 산(-Z) 방향을 바라보도록 정렬
	var angle_deg: float = 90.0 + float(idx) * 45.0
	var rad: float = deg_to_rad(angle_deg)
	var pos := Vector3(
		GATHER_CENTER.x + cos(rad) * GATHER_RADIUS,
		GATHER_CENTER.y,
		GATHER_CENTER.z + sin(rad) * GATHER_RADIUS
	)
	var mountain_yaw: float = atan2(MOUNTAIN_LOOK_TARGET.x - pos.x, MOUNTAIN_LOOK_TARGET.z - pos.z)
	return {
		"index": idx,
		"character_id": character_id,
		"angle_deg": angle_deg,
		"position": pos,
		"yaw": mountain_yaw,
	}


func _capture_clock_snapshot() -> void:
	_clock_snapshot = {
		"had_clock_override": _simulated_new_year_clock,
		"saved_debug_month": GameManager.debug_date_override_month,
		"saved_debug_day": GameManager.debug_date_override_day,
		"saved_debug_period": GameManager.debug_time_override_period,
		"saved_custom_hour": int(GameManager.get("_debug_override_custom_hour")),
		"saved_custom_minute": int(GameManager.get("_debug_override_custom_minute")),
		"saved_custom_second": int(GameManager.get("_debug_override_custom_second")) if GameManager.get("_debug_override_custom_second") != null else 0,
	}


func _restore_clock_snapshot(restore_lighting: bool) -> void:
	var csnap: Dictionary = _clock_snapshot.duplicate(true)
	_clock_snapshot.clear()
	if bool(csnap.get("had_clock_override", false)):
		var saved_m: int = int(csnap.get("saved_debug_month", 0))
		var saved_d: int = int(csnap.get("saved_debug_day", 0))
		if saved_m > 0 or saved_d > 0:
			GameManager.set_debug_date_override(saved_m, saved_d, false)
		else:
			GameManager.clear_debug_date_override(false)
		var saved_h: int = int(csnap.get("saved_custom_hour", -1))
		var saved_min: int = int(csnap.get("saved_custom_minute", 0))
		var saved_sec: int = int(csnap.get("saved_custom_second", 0))
		var saved_period: String = str(csnap.get("saved_debug_period", ""))
		if saved_h >= 0:
			if GameManager.has_method("set_debug_clock_hms"):
				GameManager.call("set_debug_clock_hms", saved_h, saved_min, saved_sec)
			else:
				GameManager.set_debug_clock_hm(saved_h, saved_min)
		else:
			GameManager.set_debug_time_override(saved_period)
	if has_node("/root/BgmManager") and BgmManager.has_method("set_hourly_transition_suspended"):
		BgmManager.call("set_hourly_transition_suspended", false, "new_year_fireworks")
	if restore_lighting and _town != null and is_instance_valid(_town) and _town.has_method("_update_realtime_lighting"):
		_town.call("_update_realtime_lighting", 1.0)


func _capture_and_enter_gathering_state() -> void:
	if _town == null or not is_instance_valid(_town):
		return

	if _town.has_method("pause_all_relationship_strolls"):
		_town.call("pause_all_relationship_strolls", "new_year_fireworks")
	if _town.has_method("cancel_all_relationship_strolls"):
		_town.call("cancel_all_relationship_strolls")
	if _town.has_method("cancel_planting_mode"):
		_town.call("cancel_planting_mode", true)
	if _town.has_method("is_town_edit_mode_active") and bool(_town.call("is_town_edit_mode_active")):
		if _town.has_method("set_town_edit_mode"):
			_town.call("set_town_edit_mode", false)

	var point_click: Node = _town.get("_point_click") as Node
	if point_click != null and is_instance_valid(point_click) and point_click.has_method("reset_click_state"):
		point_click.call("reset_click_state")

	var player: Node3D = _town.get("_player") as Node3D
	var npcs_root: Node = _town.get("_npcs_root") as Node

	var npc_snaps: Dictionary = {}
	if npcs_root != null and is_instance_valid(npcs_root):
		for ch: Node in npcs_root.get_children():
			if ch is Node3D:
				var cid: String = str(ch.get("character_id"))
				if not cid.is_empty():
					npc_snaps[cid] = {
						"visible": (ch as Node3D).visible,
						"position": (ch as Node3D).global_position,
						"rotation_y": (ch as Node3D).rotation.y,
						"ai_state": str(ch.call("get_ai_state")) if ch.has_method("get_ai_state") else "",
					}

	var player_yaw: float = 0.0
	if player != null and is_instance_valid(player):
		var mr: Variant = player.get("_model_root")
		if mr is Node3D:
			player_yaw = (mr as Node3D).rotation.y

	_snapshot = {
		"player_pos": player.global_position if (player != null and is_instance_valid(player)) else Vector3(0.0, 0.05, 5.4),
		"player_yaw": player_yaw,
		"player_movement_enabled": bool(player.get("movement_enabled")) if (player != null and is_instance_valid(player)) else true,
		"npcs": npc_snaps,
	}

	# 8인 원형 집결 + 지면 높이 샘플링 고정 + 전원 북쪽 산 방향 바라보기
	for cid: String in GATHER_ORDER:
		var slot: Dictionary = compute_gather_slot(cid)
		if slot.is_empty():
			continue
		var raw_pos: Vector3 = slot["position"] as Vector3
		var pos := Vector3(raw_pos.x, _sample_ground_y(raw_pos.x, raw_pos.z, raw_pos.y), raw_pos.z)
		var yaw: float = float(slot["yaw"])
		if cid == "chiikawa":
			if player != null and is_instance_valid(player):
				if player.has_method("set_cutscene_pose"):
					player.call("set_cutscene_pose", pos, yaw)
				elif player.has_method("teleport_to"):
					player.call("teleport_to", pos, yaw)
		else:
			var npc: Node3D = _find_npc_by_id(npcs_root, cid)
			if npc != null and is_instance_valid(npc):
				if npc.has_method("enter_cutscene_override"):
					npc.call("enter_cutscene_override", pos, yaw)
				else:
					npc.visible = true
					npc.global_position = pos
					npc.rotation.y = yaw

	# 카메라 전환: 하늘 약 70%, 광장/NPC 약 30%
	if player != null and is_instance_valid(player) and player.has_method("set_cutscene_camera_override"):
		player.call("set_cutscene_camera_override", true, FIREWORKS_CAM_POS, FIREWORKS_CAM_LOOK, FIREWORKS_CAM_FOV)


func _restore_gathering_state(restore_normal: bool) -> void:
	var snap: Dictionary = _snapshot.duplicate(true)
	_snapshot.clear()

	if _town == null or not is_instance_valid(_town):
		return

	var npcs_root: Node = _town.get("_npcs_root") as Node
	var npc_snaps: Dictionary = snap.get("npcs", {})
	if npcs_root != null and is_instance_valid(npcs_root):
		for ch: Node in npcs_root.get_children():
			if not (ch is Node3D):
				continue
			var npc := ch as Node3D
			var cid: String = str(npc.get("character_id"))
			if npc.has_method("exit_cutscene_override"):
				npc.call("exit_cutscene_override")
			if restore_normal and npc_snaps.has(cid):
				var nsnap: Dictionary = npc_snaps[cid]
				var was_vis: bool = bool(nsnap.get("visible", true))
				npc.visible = was_vis
				if was_vis:
					npc.global_position = nsnap.get("position", npc.global_position)
					npc.rotation.y = float(nsnap.get("rotation_y", 0.0))
			if restore_normal and npc.has_method("sync_from_world_state"):
				npc.call("sync_from_world_state")

	var player: Node3D = _town.get("_player") as Node3D
	if player != null and is_instance_valid(player):
		if player.has_method("set_cutscene_camera_override"):
			player.call("set_cutscene_camera_override", false)
		var dlg_active_now: bool = has_node("/root/DialogueManager") and DialogueManager.is_dialogue_active()
		var restore_move: bool = restore_normal and not dlg_active_now
		if player.has_method("clear_cutscene_pose"):
			player.call("clear_cutscene_pose", restore_move)
		if restore_normal:
			var raw_prev: Vector3 = snap.get("player_pos", Vector3(0.0, 0.062, 5.4))
			var prev_pos := Vector3(raw_prev.x, _sample_ground_y(raw_prev.x, raw_prev.z, maxf(0.05, raw_prev.y)), raw_prev.z)
			var prev_yaw: float = float(snap.get("player_yaw", 0.0))
			if player.has_method("teleport_to"):
				player.call("teleport_to", prev_pos, prev_yaw)
			if player.has_method("set_movement_enabled"):
				player.call("set_movement_enabled", restore_move)
			if player.has_method("recover_stale_input_locks"):
				player.call("recover_stale_input_locks")

	var point_click: Node = _town.get("_point_click") as Node
	if point_click != null and is_instance_valid(point_click) and point_click.has_method("reset_click_state"):
		point_click.call("reset_click_state")
	if restore_normal:
		if _town.has_method("activate_yard_camera"):
			_town.call("activate_yard_camera")
		if _town.has_method("_update_realtime_lighting"):
			_town.call("_update_realtime_lighting", 1.0)
	if _town.has_method("resume_all_relationship_strolls"):
		_town.call("resume_all_relationship_strolls", "new_year_fireworks")


func _start_group_clap_motion(duration_sec: float = CLAP_DURATION_SEC) -> void:
	if _town == null or not is_instance_valid(_town):
		return
	_clap_active = true
	_clap_remaining_sec = maxf(0.1, duration_sec)
	var player: Node3D = _town.get("_player") as Node3D
	if player != null and is_instance_valid(player):
		_ensure_actor_clap_animation(player)
		if player.has_method("set_emotion"):
			player.call("set_emotion", "joy", duration_sec + 0.3)
		if player.has_method("set_cutscene_anim_override"):
			player.call("set_cutscene_anim_override", CLAP_ANIM_NAME)
	var npcs_root: Node = _town.get("_npcs_root") as Node
	if npcs_root != null and is_instance_valid(npcs_root):
		for ch: Node in npcs_root.get_children():
			if ch is Node3D and not str(ch.get("character_id")).is_empty():
				_ensure_actor_clap_animation(ch as Node3D)
				if ch.has_method("set_emotion"):
					ch.call("set_emotion", "joy", duration_sec + 0.3)
				if ch.has_method("set_cutscene_anim_override"):
					ch.call("set_cutscene_anim_override", CLAP_ANIM_NAME)


func _stop_group_clap_motion() -> void:
	var was_active: bool = _clap_active
	_clap_active = false
	_clap_remaining_sec = 0.0
	if not was_active or _town == null or not is_instance_valid(_town):
		return
	var player: Node3D = _town.get("_player") as Node3D
	if player != null and is_instance_valid(player) and player.has_method("set_cutscene_anim_override"):
		player.call("set_cutscene_anim_override", "")
	var npcs_root: Node = _town.get("_npcs_root") as Node
	if npcs_root != null and is_instance_valid(npcs_root):
		for ch: Node in npcs_root.get_children():
			if ch is Node3D and ch.has_method("set_cutscene_anim_override"):
				ch.call("set_cutscene_anim_override", "")


static func _ensure_actor_clap_animation(actor: Node3D) -> bool:
	if actor == null or not is_instance_valid(actor):
		return false
	var anim_player: AnimationPlayer = actor.get("_anim_player") as AnimationPlayer
	if anim_player == null or not is_instance_valid(anim_player):
		return false
	if anim_player.has_animation(CLAP_ANIM_NAME):
		return true
	var root_node: Node = anim_player.get_node_or_null(anim_player.root_node)
	if root_node == null:
		root_node = anim_player.get_parent()
	if root_node == null:
		return false
	var skel: Skeleton3D = _find_skeleton_recursive(root_node)
	if skel == null:
		return false
	var skel_path: String = str(root_node.get_path_to(skel))
	var arm_l_idx: int = _find_bone_any(skel, PackedStringArray(["Arm_L_2", "Arm_L"]))
	var arm_r_idx: int = _find_bone_any(skel, PackedStringArray(["Arm_R_2", "Arm_R"]))
	var head_idx: int = _find_bone_any(skel, PackedStringArray(["Head"]))
	var body_idx: int = _find_bone_any(skel, PackedStringArray(["Body", "Torso", "Spine"]))

	var anim := Animation.new()
	var dur: float = 0.60 # 초당 ~3.3회 경쾌한 박수 루프 (Y좌표 이동 없음 -> 지면 Y고정과 완전 공존)
	anim.length = dur
	anim.loop_mode = Animation.LOOP_LINEAR

	var tr_arm_l: int = _add_rot_track(anim, skel_path, skel.get_bone_name(arm_l_idx)) if arm_l_idx >= 0 else -1
	var tr_arm_r: int = _add_rot_track(anim, skel_path, skel.get_bone_name(arm_r_idx)) if arm_r_idx >= 0 else -1
	var tr_head: int = _add_rot_track(anim, skel_path, skel.get_bone_name(head_idx)) if head_idx >= 0 else -1
	var tr_body: int = _add_rot_track(anim, skel_path, skel.get_bone_name(body_idx)) if body_idx >= 0 else -1

	var arm_l_rest: Basis = skel.get_bone_rest(arm_l_idx).basis if arm_l_idx >= 0 else Basis.IDENTITY
	var arm_r_rest: Basis = skel.get_bone_rest(arm_r_idx).basis if arm_r_idx >= 0 else Basis.IDENTITY
	var head_rest: Basis = skel.get_bone_rest(head_idx).basis if head_idx >= 0 else Basis.IDENTITY
	var body_rest: Basis = skel.get_bone_rest(body_idx).basis if body_idx >= 0 else Basis.IDENTITY

	var steps: int = 12
	for s: int in range(steps + 1):
		var u: float = float(s) / float(steps)
		var t: float = u * dur
		# 0.60초 주기당 2회 박수 (sin^2 펄스로 손이 모이는 타점 강조)
		var clap_pulse: float = pow(absf(sin(u * TAU)), 1.35)
		var yaw_in: float = lerpf(8.0, 38.0, clap_pulse)
		var fwd_x: float = lerpf(-48.0, -64.0, clap_pulse)
		var drop_z: float = lerpf(24.0, 14.0, clap_pulse)

		if tr_arm_l >= 0:
			var dl := Basis(Vector3.UP, deg_to_rad(-yaw_in)) * Basis(Vector3.RIGHT, deg_to_rad(fwd_x)) * Basis(Vector3.BACK, deg_to_rad(drop_z))
			anim.rotation_track_insert_key(tr_arm_l, t, (dl * arm_l_rest).orthonormalized().get_rotation_quaternion())
		if tr_arm_r >= 0:
			var dr := Basis(Vector3.UP, deg_to_rad(yaw_in)) * Basis(Vector3.RIGHT, deg_to_rad(fwd_x)) * Basis(Vector3.BACK, deg_to_rad(-drop_z))
			anim.rotation_track_insert_key(tr_arm_r, t, (dr * arm_r_rest).orthonormalized().get_rotation_quaternion())
		if tr_head >= 0:
			var dh := Basis(Vector3.RIGHT, deg_to_rad(-3.5 + clap_pulse * 5.0))
			anim.rotation_track_insert_key(tr_head, t, (dh * head_rest).orthonormalized().get_rotation_quaternion())
		if tr_body >= 0:
			var db := Basis(Vector3.BACK, deg_to_rad(sin(u * TAU) * 2.5))
			anim.rotation_track_insert_key(tr_body, t, (db * body_rest).orthonormalized().get_rotation_quaternion())

	var lib: AnimationLibrary = anim_player.get_animation_library("") if anim_player.has_animation_library("") else null
	if lib == null:
		lib = AnimationLibrary.new()
		anim_player.add_animation_library("", lib)
	if lib.has_animation(CLAP_ANIM_NAME):
		lib.remove_animation(CLAP_ANIM_NAME)
	lib.add_animation(CLAP_ANIM_NAME, anim)
	return true


static func _find_skeleton_recursive(node: Node) -> Skeleton3D:
	if node is Skeleton3D:
		return node as Skeleton3D
	for ch: Node in node.get_children():
		var found: Skeleton3D = _find_skeleton_recursive(ch)
		if found != null:
			return found
	return null


static func _find_bone_any(skel: Skeleton3D, names: PackedStringArray) -> int:
	for nm: String in names:
		var idx: int = skel.find_bone(nm)
		if idx >= 0:
			return idx
	return -1


static func _add_rot_track(anim: Animation, skel_path: String, bone_name: String) -> int:
	var tr: int = anim.add_track(Animation.TYPE_ROTATION_3D)
	anim.track_set_path(tr, NodePath("%s:%s" % [skel_path, bone_name]))
	anim.track_set_interpolation_type(tr, Animation.INTERPOLATION_LINEAR)
	return tr


func _play_group_cheer_reaction() -> void:
	if _town == null or not is_instance_valid(_town):
		return
	var player: Node3D = _town.get("_player") as Node3D
	if player != null and is_instance_valid(player) and player.has_method("play_cutscene_speaker_reaction"):
		player.call("play_cutscene_speaker_reaction", "joy")
	var npcs_root: Node = _town.get("_npcs_root") as Node
	if npcs_root != null and is_instance_valid(npcs_root):
		for ch: Node in npcs_root.get_children():
			if ch is Node3D and ch.has_method("play_cutscene_speaker_reaction"):
				ch.call("play_cutscene_speaker_reaction", "joy")


func _sample_ground_y(world_x: float, world_z: float, fallback_y: float = GATHER_CENTER.y) -> float:
	if _town != null and is_instance_valid(_town) and _town.is_inside_tree():
		var w3d: World3D = _town.get_world_3d()
		if w3d != null:
			var space_state: PhysicsDirectSpaceState3D = w3d.direct_space_state
			if space_state != null:
				var q := PhysicsRayQueryParameters3D.create(
					Vector3(world_x, 3.0, world_z),
					Vector3(world_x, -2.0, world_z),
					9 # Layer 1(지형/구조물) | Layer 8(바닥)
				)
				q.collide_with_areas = false
				q.collide_with_bodies = true
				var hit: Dictionary = space_state.intersect_ray(q)
				if not hit.is_empty():
					var hy: float = float((hit["position"] as Vector3).y)
					if hy >= -0.05 and hy <= 0.45:
						var min_y: float = fallback_y if Vector2(world_x, world_z).length() <= 5.20 else 0.02
						return maxf(hy, min_y)
	return clampf(fallback_y, 0.02, 0.45)


static func _find_npc_by_id(npcs_root: Node, cid: String) -> Node3D:
	if npcs_root == null or not is_instance_valid(npcs_root):
		return null
	for ch: Node in npcs_root.get_children():
		if ch is Node3D and str(ch.get("character_id")) == cid:
			return ch as Node3D
	return null


static func get_camera_framing_metrics() -> Dictionary:
	var dir: Vector3 = (FIREWORKS_CAM_LOOK - FIREWORKS_CAM_POS).normalized()
	var horiz: float = maxf(0.001, Vector2(dir.x, dir.z).length())
	var center_pitch_deg: float = rad_to_deg(atan2(dir.y, horiz))
	var half_fov: float = FIREWORKS_CAM_FOV * 0.5
	var bottom_pitch_deg: float = center_pitch_deg - half_fov
	var horizon_bottom_ratio: float = clampf((0.0 - bottom_pitch_deg) / FIREWORKS_CAM_FOV, 0.0, 1.0)
	var sky_ratio: float = 1.0 - horizon_bottom_ratio
	return {
		"cam_pos": FIREWORKS_CAM_POS,
		"cam_look": FIREWORKS_CAM_LOOK,
		"fov_deg": FIREWORKS_CAM_FOV,
		"center_pitch_deg": center_pitch_deg,
		"horizon_bottom_ratio": horizon_bottom_ratio,
		"sky_ratio": sky_ratio,
	}


func _get_show_phase_name() -> String:
	match _show_phase:
		ShowPhase.LAUNCHING_CYCLE:
			return "LAUNCHING_CYCLE"
		ShowPhase.INTER_CYCLE_GAP:
			return "INTER_CYCLE_GAP"
		ShowPhase.PAUSE_SETTLE:
			return "PAUSE_SETTLE"
		ShowPhase.PAUSE_SILENCE:
			return "PAUSE_SILENCE"
		ShowPhase.SHOW_DRAINING:
			return "SHOW_DRAINING"
		_:
			return "IDLE"


func get_diagnostics() -> Dictionary:
	return {
		"state": get_state_name(),
		"show_phase": _get_show_phase_name(),
		"is_running": is_event_running(),
		"is_viewing_active": _is_viewing_active,
		"is_fireworks_session_active": is_fireworks_session_active(),
		"is_background_active": is_background_active(),
		"is_debug_session": _is_debug_session,
		"countdown_remaining": _countdown_remaining,
		"clap_active": _clap_active,
		"clap_remaining_sec": _clap_remaining_sec,
		"banner_visible": _banner_box != null and is_instance_valid(_banner_box) and _banner_box.visible,
		"banner_alpha": _banner_box.modulate.a if (_banner_box != null and is_instance_valid(_banner_box)) else 0.0,
		"has_bell_button": _overlay_root != null and is_instance_valid(_overlay_root) and _overlay_root.get_node_or_null("ManualBellButton") != null,
		"box_active": _box != null and is_instance_valid(_box) and bool(_box.call("is_event_active")),
		"box_pos": _box.global_position if (_box != null and is_instance_valid(_box) and _box.is_inside_tree()) else (_box.position if (_box != null and is_instance_valid(_box)) else PLAZA_BOX_POS),
		"box_gate_state": get_box_time_gate_state(),
		"last_box_gate_state": _last_box_gate_state,
		"last_box_gate_message": _last_box_gate_message,
		"countdown_armed_for_eve": _countdown_armed_for_eve,
		"box_prompt_visible": is_box_prompt_visible(),
		"box_prompt_text": get_box_prompt_text(),
		"show_total_sec": SHOW_TOTAL_SEC,
		"direct_view_duration_sec": DIRECT_VIEW_DURATION_SEC,
		"background_duration_sec": SHOW_TOTAL_SEC - DIRECT_VIEW_DURATION_SEC,
		"direct_view_elapsed_sec": _direct_view_elapsed_sec,
		"direct_view_remaining_sec": maxf(0.0, DIRECT_VIEW_DURATION_SEC - _direct_view_elapsed_sec) if (_is_viewing_active and _direct_view_auto_exit_enabled) else 0.0,
		"show_elapsed_sec": _state_elapsed if _state == EventState.FIREWORKS_SHOW else 0.0,
		"show_remaining_sec": maxf(0.0, SHOW_TOTAL_SEC - _state_elapsed) if _state == EventState.FIREWORKS_SHOW else 0.0,
		"camera_looking_at_sky": _camera_looking_at_sky,
		"indoor_blocked": is_indoor_blocked(),
		"active_zone_id": _active_zone_id,
		"persistent_host_active": _persistent_host_active,
		"mountain_anchor_world": get_central_mountain_world_pos(),
		"mountain_anchor_count": _count_mountain_anchors(),
		"last_launch_world_pos": _last_launch_world_pos,
		"last_apex_world_pos": _last_apex_world_pos,
		"instance_id": get_instance_id(),
		"vfx_visible": _vfx != null and is_instance_valid(_vfx) and _vfx.visible,
		"vfx_visible_in_tree": _vfx != null and is_instance_valid(_vfx) and _vfx.is_visible_in_tree(),
		"sky_audio_offset_db": _sky_audio_offset_db,
		"sky_audio_target_offset_db": _sky_audio_target_offset_db,
		"background_audio_atten_db": BACKGROUND_AUDIO_ATTEN_DB,
		"bell_ducking_active": _bell_ducking_active_last,
		"ssot_timeline_count": _timeline_events.size(),
		"ssot_timeline_created": _timeline_events_created,
		"max_linger_sec": MAX_LINGER_SEC,
		"ring_buffer_size": _sky_cue_ring_buffer.size(),
		"ring_buffer_capacity": RING_BUFFER_CAPACITY,
		"ring_buffer_total_enqueued": _ring_buffer_total_enqueued,
		"ring_buffer_total_drained": _ring_buffer_total_drained,
		"ring_buffer_expired_count": _ring_buffer_expired_count,
		"ring_buffer_ascent_sync_count": _ring_buffer_ascent_sync_count,
		"ring_buffer_burst_snap_count": _ring_buffer_burst_snap_count,
		"max_visual_spawns_per_frame_cap": MAX_VISUAL_SPAWNS_PER_FRAME,
		"max_visual_spawns_per_frame_observed": _max_visual_spawns_per_frame_observed,
		"last_vfx_sync_beat_error_sec": _last_vfx_sync_beat_error_sec,
		"last_audio_bus_level_norm": _last_audio_bus_level_norm,
		"last_audio_reactive_intensity": _last_audio_reactive_intensity,
		"bg_pending_audio_count": _timeline_events.size(),
		"active_run_source": _active_run_source,
		"pause_duration_min_sec": PAUSE_DURATION_MIN_SEC,
		"pause_duration_max_sec": PAUSE_DURATION_MAX_SEC,
		"closing_dialogue_triggered_for_run": _closing_dialogue_triggered_for_run,
		"closing_dialogue_trigger_count": _closing_dialogue_trigger_count,
		"closing_dialogue_last_source": _closing_dialogue_last_source,
		"closing_dialogue_trigger_stage": _closing_dialogue_trigger_stage,
		"total_launched_shells": _total_launched_shells,
		"last_launch_elapsed_sec": _last_launch_elapsed_sec,
		"non_pause_streak": _non_pause_streak,
		"max_streak_observed": _max_streak_observed,
		"pause_remaining_sec": _pause_remaining_sec,
		"pause_settle_elapsed": _pause_settle_elapsed,
		"active_cycle_remaining": maxi(0, _active_cycle_cues.size() - _active_cycle_idx),
		"cycle_history": _cycle_history.duplicate(true),
		"pause_history": _pause_history.duplicate(true),
		"launched_style_counts": _launched_style_counts.duplicate(true),
		"camera_framing": get_camera_framing_metrics(),
		"audio": _audio_pool.call("get_diagnostics") if (_audio_pool != null and is_instance_valid(_audio_pool) and _audio_pool.is_inside_tree() and _audio_pool.has_method("get_diagnostics")) else {},
		"vfx": _vfx.call("get_diagnostics") if (_vfx != null and is_instance_valid(_vfx) and _vfx.has_method("get_diagnostics")) else {},
	}
