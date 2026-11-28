extends Node2D

# Improved top-down street prototype
# Blue units = Police/Army, Red = Gangs
# Left-click select, F = find cover, Right-click = move

var units = []
var selected = null
var covers = []

func _ready():
	var bg = ColorRect.new()
	bg.color = Color(0.18, 0.18, 0.18)
	bg.size = Vector2(1200, 700)
	add_child(bg)
	
	_add_cover(Vector2(200, 200), 90, 45, Color(0.4, 0.4, 0.4))
	_add_cover(Vector2(480, 240), 70, 35, Color(0.3, 0.3, 0.3))
	_add_cover(Vector2(780, 170), 110, 55, Color(0.45, 0.45, 0.45))
	_add_cover(Vector2(320, 440), 80, 40, Color(0.35, 0.35, 0.35))
	_add_cover(Vector2(620, 490), 100, 45, Color(0.4, 0.4, 0.4))
	
	_spawn_unit(Vector2(140, 390), Color.BLUE, "P1")
	_spawn_unit(Vector2(170, 420), Color.BLUE, "P2")
	_spawn_unit(Vector2(880, 290), Color.RED, "G1")
	_spawn_unit(Vector2(910, 330), Color.RED, "G2")

func _add_cover(pos: Vector2, w: float, h: float, col: Color):
	var rect = ColorRect.new()
	rect.position = pos
	rect.size = Vector2(w, h)
	rect.color = col
	add_child(rect)
	covers.append({"pos": pos + Vector2(w/2, h/2), "size": Vector2(w, h)})

func _spawn_unit(pos: Vector2, col: Color, label: String):
	var unit = ColorRect.new()
	unit.position = pos
	unit.size = Vector2(22, 22)
	unit.color = col
	add_child(unit)
	var lbl = Label.new()
	lbl.text = label
	lbl.position = pos + Vector2(2, 2)
	lbl.add_theme_font_size_override("font_size", 10)
	add_child(lbl)
	units.append({"node": unit, "label": lbl, "pos": pos, "team": col})

func _input(event):
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			_select_at(get_global_mouse_position())
		elif event.button_index == MOUSE_BUTTON_RIGHT and selected:
			_move_to(get_global_mouse_position())
	if event is InputEventKey and event.pressed and event.keycode == KEY_F and selected:
		_find_cover()

func _select_at(pos: Vector2):
	selected = null
	for u in units:
		u.node.color = u.team
		if u.node.get_rect().has_point(pos - u.node.position):
			selected = u
			u.node.color = Color.CYAN if u.team == Color.BLUE else Color.PINK

func _move_to(target: Vector2):
	if selected:
		selected.node.position = target
		selected.label.position = target + Vector2(2, 2)
		selected.pos = target

func _find_cover():
	if not selected:
		return
	var best = null
	var best_dist = INF
	for c in covers:
		var d = selected.pos.distance_to(c.pos)
		if d < best_dist and d < 350:
			best_dist = d
			best = c.pos
	if best:
		var dest = best - Vector2(11, 11)
		selected.node.position = dest
		selected.label.position = dest + Vector2(2, 2)
		selected.pos = dest
