extends AnimatedSprite2D
class_name CombatantAnimationPlayer

var _idle_animation: String = "idle"

func bind(appearance: CombatantSpriteResource) -> void:
	if appearance == null:
		return
	sprite_frames = appearance.sprite_frames
	_idle_animation = appearance.idle_animation
	
	animation_finished.connect(_on_animation_finished)
	play(_idle_animation)

func play_card_animation(anim_name: String) -> void:
	if sprite_frames and sprite_frames.has_animation(anim_name):
		print(anim_name)
		play(anim_name)
	else:
		push_error("no sprite frame or animation")
		return

func _on_animation_finished() -> void:
	if animation == _idle_animation:
		return
	if sprite_frames.get_animation_loop(animation):
		return
	play(_idle_animation)
