// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$ConnectorPreview extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: st.ItemBase) {
    this.databaseFlags = this.databaseFlags || 1;
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@6705
    __constructor__(this, null, null, it);
    // getClass@15771
    if (getClass(this) == ent.b.$ConnectorPreview) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.ConnectorPreview extends ent.b.Connector {
  static var __clid: Int;

  static function __constructor__(it: ent.b.ConnectorPreview, _: st.ItemBase) {
    this.databaseFlags = this.databaseFlags || 1;
    this.databaseFlags = this.databaseFlags || 2;
    // __constructor__@6705
    __constructor__(this, null, null, it);
    // getClass@15771
    if (getClass(this) == ent.b.$ConnectorPreview) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function initInteractive() {}

  function isInWorld(): Bool {
    return true;
  }

  function getCLID(): Int {
    return ent.b.$ConnectorPreview.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@6640
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@6641
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@6642
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@6626
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

