// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$Shipyard extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@10598
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$Shipyard) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.Shipyard extends ent.b.LandingPad {
  static var __clid: Int;

  static function __constructor__(base: ent.b.Shipyard, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@10598
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$Shipyard) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function checkCanDismantle(_: st.Player): other {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null.abandonedTime <= 0) {
      if (this.landedShip != null) {
        // isValid@9050
        if (!this.landedShip.isValid()) {
          // getName@5656
          return InvalidAction("Dismantle", "InvalidShipDocked", {name: this.getName()});
        }
      }
    }
    // checkCanDismantle@5767
    return this.checkCanDismantle(p);
  }

  function allowMove(_: st.Player): Bool {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null.abandonedTime <= 0) {
      if (this.landedShip != null) {
        // isValid@9050
        if (!this.landedShip.isValid()) {
          return false;
        }
      }
    }
    // allowMove@5765
    return this.allowMove(p);
  }

  function getCLID(): Int {
    return ent.b.$Shipyard.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@10592
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@10593
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@10594
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@10585
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

