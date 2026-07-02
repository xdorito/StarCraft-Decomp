// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.$Weapon extends hl.Class {

  dynamic function __constructor__(unit: <none>, attachment: ent.Unit, eid: h3d.scene.Object, _: Int) {
    this.burstTimer = 0;
    // get@25496
    this.template = get(kind);
    // __constructor__@23420
    __constructor__(this, kind, unit, attachment, eid);
    if (this.isActive()) {
    }
    if (this.unit.firing) {
    }
    this.prevFiring = false;
  }
}

// <failed to decompile class ent.ux.Weapon>

