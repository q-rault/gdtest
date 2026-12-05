class_name ScoreService
extends RefCounted
# Talks to a backend in the game; tests replace it with a double.


func save_score(player_name: String, score: int) -> bool:
	push_error("ScoreService.save_score: no backend in tests")
	return false


func high_score() -> int:
	return 0
