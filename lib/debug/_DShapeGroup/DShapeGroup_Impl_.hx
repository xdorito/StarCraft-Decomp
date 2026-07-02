// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.debug._DShapeGroup.DShapeGroup_Impl_ {
  static var Default: Int;
  static var DockFlightPath: Int;
  static var ShuttleFlightPath: Int;
  static var ResInteract: Int;
  static var DropPosition: Int;
  static var ShipArrows: Int;
  static var ShipDustFX: Int;
  static var PlanetPoles: Int;
  static var DroneSystem: Int;
  static var SolarPanel: Int;
  static var Enemy: Int;
  static var Landing: Int;
  static var Count: Int;

  static function getName(this: Int): <none> {
    switch (this) {
      default:
        return "UNKNOWN";
        return "Default";
        return "Dock Flight Path";
        return "Shuttle Flight Path";
        return "Res Interact";
        return "Drop Position";
        return "Ship Arrows";
        return "Ship Dust FX";
        return "Planet Poles";
        return "Drone System";
        return "Solar Panel";
        return "Enemy";
        return "Landing";
    }
  }
}

