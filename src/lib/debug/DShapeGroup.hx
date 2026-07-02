// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.debug._DShapeGroup.$DShapeGroup_Impl_ extends hl.Class {
  var Default: Int;
  var DockFlightPath: Int;
  var ShuttleFlightPath: Int;
  var ResInteract: Int;
  var DropPosition: Int;
  var ShipArrows: Int;
  var ShipDustFX: Int;
  var PlanetPoles: Int;
  var DroneSystem: Int;
  var SolarPanel: Int;
  var Enemy: Int;
  var Landing: Int;
  var Count: Int;

  dynamic function getName(): <none> {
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

