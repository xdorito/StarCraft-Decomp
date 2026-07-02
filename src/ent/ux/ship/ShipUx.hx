// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.ship.ShipUx extends lib.GameAccess {
  var ship: ent.Ship;

  static function __constructor__(ship: ent.ux.ship.ShipUx, _: ent.Ship) {
    this.ship = ship;
    this.init();
  }

  function get_obj(): h3d.scene.Object {
    return this.ship.obj;
  }

  function init() {}

  function update(_: Float) {}
}

class ent.ux.ship.$ShipUx extends hl.Class {

  dynamic function __constructor__(_: ent.Ship) {
    this.ship = ship;
    this.init();
  }
}

