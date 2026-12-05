extends ScrollContainer

@export var task_vbox_container: VBoxContainer

func _init() -> void:
	SignalBus.refresh_ui.connect(_on_refresh_ui)

func _on_refresh_ui() -> void:
	var all_tasks: Array[Task] = InfoGetter.get_save_data().tasks_save_data.all_tasks

	var task_vbox_container_children: Array[Node] = task_vbox_container.get_children()

	if all_tasks.size() != task_vbox_container_children.size():
		var packed_task_scene: PackedScene = _get_task_scene_preload()

		while all_tasks.size() > task_vbox_container_children.size():
			var task_scene: Node = packed_task_scene.instantiate()
			task_vbox_container.add_child(task_scene)
			task_vbox_container_children.append(task_scene)

		while all_tasks.size() < task_vbox_container_children.size():
			task_vbox_container_children[0].queue_free()
			task_vbox_container_children.pop_at(0)

	for i in all_tasks.size():
		task_vbox_container_children[i].refresh(all_tasks[i].task_id)


func _get_task_scene_preload() -> PackedScene:
	return load(Constants.PATH_TO_TASK_ENTRY_SCENE)
