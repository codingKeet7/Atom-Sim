class_name Atom

extends Node2D

var Electron = preload("res://Electron.tscn")

@export_range(0, 182) var protons: int
@export var electrons: Array[Node2D]
@export var neutrons: int

var currentAtom: String

func checkAtomStatus(electrons: int = electrons.size(), protons: int = protons):
	var Atom_Dict = { 1 : "H", 2 : "He", 3 : "Li", 4 : "Be", 5 : "B", 6 : "C", 7 : "N", 8 : "O", 9 : "F", 10 : "Ne"}
	
	if protons in Atom_Dict:
		currentAtom = Atom_Dict[protons]
		var charge : int
		if electrons == protons + 1:
			charge = 1
		elif electrons == protons + 2:
			charge = 2
		elif electrons == protons - 1:
			charge = -1
		elif electrons == protons - 2:
			charge = -2
		else:
			charge = 0
		currentAtom += str(charge)
	else:
		currentAtom += "nothing"
	
	print("You have created " + currentAtom + ". You atom has " + " orbits")

func _input(event):
	if event.is_action_pressed("Add_Electron"):
		add_electron()
		print(str(electrons.size()) + " e")
		checkAtomStatus()
		
	if event.is_action_pressed("Add_Proton"):
		protons += 1
		print(str(protons) + " p")
		checkAtomStatus()
		
	if event.is_action_pressed("Add_Neutron"):
		neutrons += 1
		print(str(neutrons) + " n")
		#checkAtomStatus()
		
	if event.is_action("Remove"):
		if event.is_action_pressed("Add_Electron"):
			var e = electrons.size() - 1
			electrons.erase(e)
			e.queue_free()
			print(str(electrons.size()) + " e")
			checkAtomStatus()
			
		if event.is_action_pressed("Add_Proton"):
			protons -= 1
			print(str(protons) + " p")
			checkAtomStatus()
			
		if event.is_action_pressed("Add_Neutron"):
			neutrons -= 1
			print(str(neutrons) + " n")
			#checkAtomStatus()

func add_electron():
	var e = Electron.instantiate()
	add_child(e)
	if electrons.size() < 1:
		e.centerPos = position
	else: e.centerPos = electrons[0].centerPos * 2 - electrons[0].position
	
	e.orbitRad = 100
	e.position = Vector2(e.centerPos.x + .5 * e.orbitRad, e.centerPos.y)
	electrons.append(e)
