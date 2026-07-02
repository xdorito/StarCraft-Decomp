// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.MainBaseBuilding extends ent.b.Warehouse {
  static var __clid: Int;

  static function __constructor__(base: ent.b.MainBaseBuilding, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@26338
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$MainBaseBuilding) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function checkCanDismantle(_: st.Player): other {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (null) {
    }
    if (!false) {
      // getName@5656
      return InvalidAction("Dismantle", "ErrorAbandon", {name: this.getName()});
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    var count = null.buildings.array.length;
    if (count > 1) {
      // getName@5656
      return InvalidAction("Dismantle", "ErrorBuildings", {count: count - 1, name: this.getName()});
    }
    return null;
  }

  function hasInteraction(): Bool {
    return false;
  }

  function getCLID(): Int {
    return ent.b.$MainBaseBuilding.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@26332
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@26333
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@26334
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@26325
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

