class Task {
  final String name;
  final String discrbtion;
  bool isDone;

  Task({required this.name, required this.discrbtion, this.isDone = false});

  void Changeddone() {
    isDone = !isDone;
  }
}
