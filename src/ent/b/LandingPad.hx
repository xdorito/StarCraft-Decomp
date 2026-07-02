// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.LandingPad extends ent.b.BaseBuilding {
  var landedShip: ent.Ship;
  static var __clid: Int;

  static function __constructor__(base: ent.b.LandingPad, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // getClass@15771
    if (getClass(this) == ent.b.$LandingPad) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.LandingPad) {
    if (__this.landedShip == null) {
    } else {
      if (__this.landedShip. == null) {
        __this.landedShip. = __this.landedShip;
      }
    }
    __ctx.input(__this.landedShip);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.LandingPad) {
    // set_landedShip@10589
  }

  function setDeployInfo(_: other) {
    // setDeployInfo@5725
    this.setDeployInfo(info);
    if (this.landedShip != null) {
      // unlinkFromLandingPad@9054
      this.landedShip.unlinkFromLandingPad(this);
    }
  }

  function checkLanding(_: ent.Ship): Bool {
    // allowAccess@5711
    if (!this.allowAccess(ship.lastUser)) {
      return false;
    }
    if (ship != null) {
    }
    if (this.landedShip != null) {
      if (this.landedShip != ship) {
        return false;
      }
    }
    switch (ship.status.constructorIndex) {
      default:
        return false;
      case 2:
        var b = ship.status.1;
        if (b != this) {
          return false;
        }
    }
    return true;
  }

  function activate() {
    // activate@5370
    this.activate();
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getService@12765
    // closure : <none>@28335
    // landPad@16907
    get_value(st.$State.CURRENT_MODE).0.state.getService(st.service.$ShipPersona).landPad(this, (b: Bool) -> {
      if (b) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        // exit@13508
        get_value(st.$State.CURRENT_MODE).0.shipCtrl.exit(null);
      }
    });
  }

  function removeShip() {
    // set_landedShip@10589
  }

  function update(_: Float) {
    // update@5643
    this.update(dt);
  }

  function abandon() {
    if (this.landedShip != null) {
      // unlinkFromLandingPad@9054
      this.landedShip.unlinkFromLandingPad(this);
    }
    // abandon@5775
    this.abandon();
  }

  function dismantle(onDone: st.Player, _: Function) {
    if (this.landedShip != null) {
      // unlinkFromLandingPad@9054
      this.landedShip.unlinkFromLandingPad(this);
    }
    // dismantle@5770
    this.dismantle(p, onDone);
  }

  function getCLID(): Int {
    return ent.b.$LandingPad.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5777
    this.serialize(__ctx);
    // doSerialize@10596
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5778
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$LandingPad.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (this.landedShip != null) {
      // markReferences@9119
      this.landedShip.markReferences(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5780
    this.clearReferences(mark);
    if (this.landedShip != null) {
      if (this.landedShip.__mark && -2147483648 != 0) {
        // set_landedShip@10589
      } else {
        // clearReferences@9120
        this.landedShip.clearReferences(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@10597
    doUnserialize(__ctx, this);
  }

  function __net_mark_landedShip(_: ent.Ship): ent.Ship {
    if (this.landedShip != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function set_landedShip(_: ent.Ship): ent.Ship {
    if (this.landedShip != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.landedShip = v;
    return v;
  }

  function get_networkPropLandedShip(): Int {
    return 12;
  }

  function networkSetBitCond(_: Int) {
    if (b == 12) {
      // networkSetBit@5031
      this.networkSetBit(12);
    } else {
      // networkSetBitCond@5789
      this.networkSetBitCond(b);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
    if (b1 && 4096 != 0) {
      if (this.landedShip == null) {
      } else {
        if (this.landedShip. == null) {
          this.landedShip. = this.landedShip;
        }
      }
      ctx.input(this.landedShip);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // set_landedShip@10589
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 4096;
    return mask;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (12 > id) {
      // networkGetName@5797
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    if (id == 12) {
      return "landedShip";
    }
    return null;
  }
}

static function <none>(b: Bool) {
  if (b) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // exit@13508
    get_value(st.$State.CURRENT_MODE).0.shipCtrl.exit(null);
  }
}

