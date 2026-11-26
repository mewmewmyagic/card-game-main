class_name Card
extends Resource


enum TargetType {
	SELF,
	ENEMY,
	ALL_ENEMY,
	ALLY,
	ALL_ALLY,
	ALL
}

enum CardType {
	ATTACK,
	DEFENSE
}

enum AfterPlayType {
	DISCARD,
	EXHAUST
}


@export_group("Card Information")
@export var card_name: String = "no name"
@export var card_art: Texture2D = preload("res://icon.svg")
@export_multiline var card_description_template: String = "no desc"

@export_group("Combat Properties")
@export var card_type: CardType = CardType.ATTACK
@export var target_type: TargetType = TargetType.ENEMY
@export var stamina_cost: int = 0
@export var recovery_cost: int = 0

@export_group("Effects")
@export var effects: Array[CardEffect] = []

@export_group("Card Lifecycle")
@export var after_play_type: AfterPlayType = AfterPlayType.DISCARD


func _to_string() -> String:
	return "%s (%d) (%d)" % [
		card_name,
		stamina_cost,
		recovery_cost
	]
	
func get_description() -> String:
	var values: Dictionary = {}
	
	for effect in effects:
		values.merge(effect.get_description_values(), true)
		
	var result: String= card_description_template
	
	for name in values:
		var placeholder = "{%s}" % name
		
		result = result.replace(placeholder, str(values[name]))
		
	return result
