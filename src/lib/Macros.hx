// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$LandingPad extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$LandingPad) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.b.LandingPad) {
    if (__this.landedShip == null) {
    } else {
      if (__this.landedShip. == null) {
        __this.landedShip. = __this.landedShip;
      }
    }
    __ctx.input(__this.landedShip);
  }

  dynamic function doUnserialize(__this: ent.b.LandingPad) {
    // set_landedShip@10589
  }
}

class st.service.$ShipPersona extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__() {
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$ShipPersona) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

// <failed to decompile class st.service.Teleport>

class st.service.$SpecialAction extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__() {
    // __constructor__@12875
    __constructor__(this);
    // getClass@15771
    if (getClass(this) == st.service.$SpecialAction) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.$Pylon extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$Pylon) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.$PowerTransmitter extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$PowerTransmitter) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.b.PowerTransmitter) {
    // set_target@26041
    reg10++;
    __ctx.inPos = reg10;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_isImport@26044
    // getInt@5133
    // set_amount@26047
  }

  dynamic function doSerialize(__this: ent.b.PowerTransmitter) {
    if (__this.target == null) {
    } else {
      if (__this.target. == null) {
        __this.target. = __this.target;
      }
    }
    __ctx.input(__this.target);
    // addBool@5126
    __ctx.addBool(__this.isImport);
    // addInt@5121
    __ctx.addInt(__this.amount);
  }
}

class ent.b.$MainBaseBuilding extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@26338
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$MainBaseBuilding) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

