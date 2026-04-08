class_name HealthComponent extends Node

# signals
signal hp_gained(amt : int) ## healed(by how much)
signal hp_filled(amt : int) ## fully healed(by how much)
signal hp_lost(amt : int) ## hurt(damage taken)
signal hp_drained(amt : int) ## killed(damage taken)
signal resisted ## no change

# exports
@export var currentHP : int = 3
@export var maxHP : int = 3
@export var resistance : int = 0

# Add amt to currentHP, clamped. DOES NOT ACCOUNT FOR RESISTANCE
func add_health(amt : int):
	if amt == 0: # no change
		resisted.emit()
		return

	currentHP = clamp(currentHP + amt, 0, maxHP) # add or subtract hp up to max or down to 0
	if currentHP == 0:
		hp_drained.emit(amt)
	elif amt < 0:
		hp_lost.emit(amt)
	elif currentHP == maxHP:
		hp_filled.emit(amt)
	else: # amt > 0
		hp_gained.emit(amt)

func heal(amt : int):
	add_health(amt)

func take_damage(amt : int):
	amt = clamp(amt - resistance, 0, amt)
	add_health(-amt)

func take_damage_ignore_resistance(amt : int):
	add_health(-amt)
