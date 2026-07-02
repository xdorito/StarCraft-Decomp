// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.ux.$UXObject extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: ent.Entity) {
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@8824
    __constructor__(this, parent, parent.<field45>());
    // getClass@15771
    if (getClass(this) == ent.ux.$UXObject) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.ux.UXObject extends ent.MovingObject {
  static var __clid: Int;

  static function __constructor__(parent: ent.ux.UXObject, _: ent.Entity) {
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@8824
    __constructor__(this, parent, parent.<field45>());
    // getClass@15771
    if (getClass(this) == ent.ux.$UXObject) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function clientAuthority(_: st.Player): Bool {
    return true;
  }

  function clientRegularUpdate(_: Float) {
    // clientRegularUpdate@5389
    this.clientRegularUpdate(dt);
    // check@14
    if (ent.$Entity.check(this.parentState)) {
    }
    if (!null.y()) {
      // remove@5078
      this.remove();
    }
  }

  function getCLID(): Int {
    return ent.ux.$UXObject.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@8814
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@8815
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@8816
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@8775
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

