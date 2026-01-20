class PowerDataModel {
  final PowerStats yesterday;
  final PowerStats today;

  PowerDataModel({required this.yesterday, required this.today});
}

class PowerStats {
  final String acPower;
  final String netEnergy;
  final String specificYield;

  PowerStats({
    required this.acPower,
    required this.netEnergy,
    required this.specificYield,
  });
}
