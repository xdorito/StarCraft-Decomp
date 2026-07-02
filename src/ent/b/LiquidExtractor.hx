// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$LiquidExtractor extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@23154
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$LiquidExtractor) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.LiquidExtractor extends ent.b.Extractor {
  static var __clid: Int;

  static function __constructor__(base: ent.b.LiquidExtractor, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@23154
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$LiquidExtractor) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function produce() {
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // get_item@23123
    // getKind@6667
    // storeFluid@17182
    null.storeFluid(this.get_item().getKind(), 1);
  }

  function canWork(): Bool {
    // canWork@23133
    if (!this.canWork()) {
      return false;
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState)) {
    }
    // get_item@23123
    // getKind@6667
    // getRemainingFluidCapacity@17184
    var rem = null.getRemainingFluidCapacity(this.get_item().getKind());
    if (rem > 0) {
    }
    return false;
  }

  function getCLID(): Int {
    return ent.b.$LiquidExtractor.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@23148
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@23149
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@23150
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@23137
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

