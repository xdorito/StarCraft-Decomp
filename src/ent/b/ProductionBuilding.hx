// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$ProductionBuilding extends hl.Class {
  var SYNC_TIME: Int;
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.b.ProductionBuilding) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_lastSyncTime@21468
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_progressTime@21481
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_started@21484
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    this.productionTime = -1;
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$ProductionBuilding) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.b.ProductionBuilding) {
    // addFloat@5124
    __ctx.addFloat(__this.lastSyncTime);
    // addFloat@5124
    __ctx.addFloat(__this.progressTime);
    // addBool@5126
    __ctx.addBool(__this.started);
  }
}

