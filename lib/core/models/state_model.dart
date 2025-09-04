enum StateModel {
  active,
  inactive,
  deleted;

  factory StateModel.fromString(String value) {
    return StateModel.values.firstWhere(
      (element) => element.name == value,
      orElse: () => StateModel.active,
    );
  }
}
