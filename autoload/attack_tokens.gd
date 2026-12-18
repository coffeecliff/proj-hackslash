extends Node
## Fichas de ataque: só alguns inimigos atacam ao mesmo tempo; os outros cercam e esperam.

var max_melee := 2

var _holders := []


func request(who: Node) -> bool:
	_holders = _holders.filter(func(holder): return is_instance_valid(holder))
	if _holders.has(who):
		return true
	if _holders.size() >= max_melee:
		return false
	_holders.append(who)
	return true


func release(who: Node) -> void:
	_holders.erase(who)


func clear() -> void:
	_holders.clear()
