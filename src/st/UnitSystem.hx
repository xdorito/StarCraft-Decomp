// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.UnitSystem extends st.State {
  static var __clid: Int;

  static function __constructor__(unit: st.UnitSystem, _: ent.Unit) {
    // __constructor__@5334
    __constructor__(this, unit);
    // getClass@15771
    if (getClass(this) == st.$UnitSystem) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_unit(): ent.Unit {
    return this.parentState;
  }

  function onCdbReload() {
    // onCdbReload@5067
    this.onCdbReload();
    this.onModelChanged();
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    return this.parentState.(mode, prop, client);
  }

  function onModelChanged() {
    throw null
  }

  function getCLID(): Int {
    return st.$UnitSystem.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

class st.$UnitSystem extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: ent.Unit) {
    // __constructor__@5334
    __constructor__(this, unit);
    // getClass@15771
    if (getClass(this) == st.$UnitSystem) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

