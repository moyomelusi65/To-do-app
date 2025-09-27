class Tasks {
  List<String> _tasks;
  Tasks(this._tasks);

  bool _isValidIndex(int index) {
    return index >= 0 && index < _tasks.length;
  }

  void addTask(String newTask) {
    _tasks.add(newTask);
  }

  bool deleteTask(int index) {
    if (_isValidIndex(index)) {
      _tasks.removeAt(index);
      return true;
    }
    return false;
  }

  bool editTask(int index, String newTask) {
    if (_isValidIndex(index)) {
      _tasks[index] = newTask;
      return true;
    }
    return false;
  }

  // Getters for safe access
  List<String> get tasks => List.unmodifiable(_tasks);
  int get length => _tasks.length;
  bool get isEmpty => _tasks.isEmpty;
}
