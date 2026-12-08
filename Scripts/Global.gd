extends Node

enum MOVES {WALK, JUMP, SHOOT, TURN_AROUND}

var points_dict := { MOVES.WALK : 1, MOVES.JUMP: 1, MOVES.SHOOT: 2, MOVES.TURN_AROUND: 1}

var move_list: Array[MOVES] = [MOVES.WALK, MOVES.JUMP]
var move_size = 2

func add_move(move: MOVES):
	if move_list.size() + 1 > move_size:
		return
	move_list.append(move)

func edit_move(index: int, move: MOVES):
	move_list[index] = move

func remove_move(index: int):
	move_list.pop_at(index)
