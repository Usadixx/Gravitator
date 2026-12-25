extends RichTextLabel

func _ready() -> void:
	text = "You died " + str(Counter.deathcount) + " times!"
