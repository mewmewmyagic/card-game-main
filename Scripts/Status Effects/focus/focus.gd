extends StatusEffect
class_name FocusStatusEffect

func on_effect_applied() -> void:
	self.stack_changed.connect(update_modifier)
	parent.card_played.connect(_decide)
	
func on_effect_removed() -> void:
	parent.modifier_manager.remove(self.id)
	
	self.stack_changed.disconnect(update_modifier)
	parent.card_played.disconnect(_decide)
	self.remove_requested.emit()
	
func _decide(c: Card) -> void:
	if (c.card_type == Card.CardType.ATTACK):
		self.queue_status_action()

func update_modifier() -> void:
	parent.modifier_manager.add(DamageModifier.new(self.id, ModifierBase.Type.dmg_dealt, ModifierBase.Operation.PERCENT, stack/10.0, DamageType.Type.PHYSICAL))

func proc_status_effect() -> void:
	add_count(-1)
