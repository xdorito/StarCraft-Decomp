// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.seq.$StationDockingSequence extends hl.Class {

  dynamic function __constructor__(station: ent.Ship, access: ent.b.Station, fromMat: other, _: other) {
    this.transition = [unknown enum variant];
    this.station = station;
    this.access = access;
    this.persona = ship.lastUser.persona;
    this.instanceID = ship.instanceID;
    this.fromMat = fromMat;
    // __constructor__@9444
    __constructor__(this, ship);
  }
}

// <failed to decompile class ent.ux.seq.StationDockingSequence>

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

