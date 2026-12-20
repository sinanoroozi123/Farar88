
extends Node2D

var player := Vector2(250, 560)
var target := Vector2(250, 560)
var enemy := Vector2(1100, 500)

var heater_on := false
var tea_drunk := false
var lost := false
var message := "به خانه ایرانی خوش آمدی!"

var speed := 260.0
var enemy_speed := 115.0

const HEATER := Rect2(1060, 390, 150, 180)
const TEA := Rect2(170, 420, 100, 100)

func _ready():
    queue_redraw()

func _process(delta):
    if lost:
        queue_redraw()
        return

    if player.distance_to(target) > 5:
        player = player.move_toward(target, speed * delta)

    if heater_on:
        enemy = enemy.move_toward(player, enemy_speed * delta)

    if heater_on and enemy.distance_to(player) < 48:
        lost = true
        message = "باختی! پزشکیان به تو کاپشن پوشاند!"

    queue_redraw()

func _input(event):
    if event is InputEventScreenTouch and event.pressed:
        handle_click(event.position)

    elif event is InputEventMouseButton and event.pressed:
        if event.button_index == MOUSE_BUTTON_LEFT:
            handle_click(event.position)

func handle_click(pos: Vector2):
    if lost:
        return

    if HEATER.has_point(pos):
        if not heater_on:
            heater_on = true
            message = "وای! پزشکیان وارد خانه شد!"
        return

    if TEA.has_point(pos):
        if not tea_drunk:
            tea_drunk = true
            message = "چای داغ را نوشیدی!"
        return

    target = pos
    message = "فرار کن! مراقب باش!"

func draw_room():
    draw_rect(Rect2(0, 0, 1280, 720), Color("#e8c99e"))
    
    # دیوارها
    draw_rect(Rect2(0, 0, 1280, 100), Color("#b77c52"))
    draw_rect(Rect2(0, 100, 1280, 12), Color("#71452f"))

    # پنجره
    draw_rect(Rect2(70, 130, 260, 180), Color("#6aabc2"))
    draw_rect(Rect2(190, 130, 10, 180), Color("#754a30"))
    draw_rect(Rect2(70, 215, 260, 10), Color("#754a30"))

    # فرش ایرانی
    draw_rect(Rect2(300, 360, 650, 290), Color("#9c202c"))
    draw_rect(Rect2(320, 380, 610, 250), Color("#e4b85d"))
    draw_rect(Rect2(345, 405, 560, 200), Color("#a62938"))
    draw_rect(Rect2(375, 435, 500, 140), Color("#d6a64f"))
    draw_rect(Rect2(395, 455, 460, 100), Color("#9c202c"))

    # نقش‌های ساده فرش
    for i in range(8):
        draw_circle(Vector2(420 + i * 58, 505), 12, Color("#f1d58a"))

    # بخاری
    draw_rect(HEATER, Color("#34383c"))
    draw_rect(Rect2(1080, 410, 110, 125), Color("#17191c"))
    draw_rect(Rect2(1095, 430, 80, 85), Color("#e18a35"))
    draw_circle(Vector2(1135, 470), 25, Color("#ffcf57"))
    draw_string(ThemeDB.fallback_font, Vector2(1070, 590),
        "بخاری", HORIZONTAL_ALIGNMENT_LEFT, -1, 25, Color.BLACK)

    # چای
    draw_circle(Vector2(220, 485), 45, Color("#70432d"))
    draw_circle(Vector2(220, 480), 34, Color("#f1dfbd"))
    draw_circle(Vector2(220, 480), 24, Color("#8b4321"))
    draw_string(ThemeDB.fallback_font, Vector2(165, 550),
        "چای", HORIZONTAL_ALIGNMENT_LEFT, -1, 25, Color.BLACK)

func draw_player():
    draw_circle(player, 23, Color("#f0c49b"))
    draw_rect(Rect2(player.x - 19, player.y + 20, 38, 65),
        Color("#287ca5"))
    draw_line(player + Vector2(-10, 80),
        player + Vector2(-18, 110), Color.BLACK, 8)
    draw_line(player + Vector2(10, 80),
        player + Vector2(18, 110), Color.BLACK, 8)

func draw_enemy():
    # شخصیت کارتونی پزشکیان
    draw_circle(enemy, 25, Color("#d7a47e"))
    draw_rect(Rect2(enemy.x - 24, enemy.y - 5, 48, 12),
        Color("#777777"))
    draw_rect(Rect2(enemy.x - 22, enemy.y + 23, 44, 75),
        Color("#343b46"))
    draw_line(enemy + Vector2(-10, 95),
        enemy + Vector2(-18, 125), Color.BLACK, 9)
    draw_line(enemy + Vector2(10, 95),
        enemy + Vector2(18, 125), Color.BLACK, 9)
    draw_string(ThemeDB.fallback_font,
        enemy + Vector2(-55, -40), "پزشکیان",
        HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color.BLACK)

func _draw():
    draw_room()
    draw_player()

    if heater_on:
        draw_enemy()

    draw_rect(Rect2(0, 0, 1280, 65), Color("#272727"))
    draw_string(ThemeDB.fallback_font, Vector2(25, 42),
        message, HORIZONTAL_ALIGNMENT_LEFT, 1200, 27, Color.WHITE)

    if lost:
        draw_rect(Rect2(250, 250, 780, 200),
            Color("#7d1717"))
        draw_string(ThemeDB.fallback_font,
            Vector2(350, 330), "شکست خوردی!",
            HORIZONTAL_ALIGNMENT_LEFT, 650, 55, Color.WHITE)
        draw_string(ThemeDB.fallback_font,
            Vector2(350, 390), "پزشکیان به تو کاپشن پوشاند!",
            HORIZONTAL_ALIGNMENT_LEFT, 650, 32, Color.WHITE)
