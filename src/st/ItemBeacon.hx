// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$BeaconKind extends hl.Enum {
  var BAbandonedBase: other;
  var BMarkedPosition: other;

  dynamic function BDeposits(): other {
    return BDeposits(reg0);
  }

  dynamic function BInstance(): other {
    return BInstance(reg0);
  }

  dynamic function BResourceDetected(): other {
    return BResourceDetected(reg0);
  }
}

class st.$ItemBeacon extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(target: other, pos: ent.SpaceObject, _: other) {
    // __constructor__@6702
    __constructor__(this, "BeaconKey");
    // random@386
    this.uid = random(9999);
    // set_kind@7311
    this.target = target;
    if (pos != null) {
      this.x = pos.x;
      this.y = pos.y;
      this.z = pos.z;
    }
  }
}

class st.ItemBeacon extends st.ItemBase {
  var uid: Int;
  var kind: other;
  var target: ent.SpaceObject;
  var customName: <none>;
  var x: Float;
  var y: Float;
  var z: Float;
  static var __clid: Int;

  static function __constructor__(kind: st.ItemBeacon, target: other, pos: ent.SpaceObject, _: other) {
    // __constructor__@6702
    __constructor__(this, "BeaconKey");
    // random@386
    this.uid = random(9999);
    // set_kind@7311
    this.target = target;
    if (pos != null) {
      this.x = pos.x;
      this.y = pos.y;
      this.z = pos.z;
    }
  }

  function set_kind(_: other): other {
    if (k != null) {
    }
    this.kind = [unknown enum variant];
    return this.kind;
  }

  function hasLocation(): Bool {
    if (this.x == 0) {
      if (this.y == 0) {
      }
    }
    if (this.z == 0) {
    }
    return true;
  }

  function getSystemPosition(): h3d.VectorImpl {
    if (this.kind == null) {
      return new h3d.VectorImpl@664(0, 0, 0);
    }
    // hasLocation@7312
    if (this.hasLocation()) {
      return new h3d.VectorImpl@664(this.x, this.y, this.z);
    }
    return new h3d.VectorImpl@664(this.target.x, this.target.y, this.target.z);
  }

  function serialize(_: hxbit.Serializer) {
    if (this.target != null) {
      if (this.target.__host == null) {
        this["target"] = null;
      }
    }
    // serialize@6692
    this.serialize(ctx);
    // addInt@5121
    ctx.addInt(this.uid);
    // set@533
    ctx.usedEnums.set("st.BeaconKind", true);
    // doSerialize@25831
    doSerialize(ctx, this.kind);
    if (this.target == null) {
    } else {
      if (this.target. == null) {
        this.target. = this.target;
      }
    }
    ctx.input(this.target);
    // addString@5139
    ctx.addString(this.customName);
    // addFloat@5124
    ctx.addFloat(this.x);
    // addFloat@5124
    ctx.addFloat(this.y);
    // addFloat@5124
    ctx.addFloat(this.z);
  }

  function getName(): <none> {
    if (this.target == null) {
      if (this.kind != [unknown enum variant]) {
        // getName@6675
        return this.getName();
      }
    }
    if (this.customName != null) {
      return this.customName;
    }
    var txt = $Texts.ui_beacon;
    switch (this.kind.constructorIndex) {
      case 0:
        var id = this.kind.0;
        // get@809
        if (get(id) != null) {
        }
        // isInstanceComplete@11397
        if ($Game._inst.me.progress.isInstanceComplete(null)) {
          // __add__@21
          // __add__@21
        }
        var type = txt.instance;
      case 1:
        var rl = this.kind.0;
        type = txt.deposits({count: rl.length});
      case 2:
        type = txt.position;
      case 3:
        var r = this.kind.0;
        // get@1271
        if (get(r) != null) {
        }
        // formatResource@20773
        type = formatResource(null, null);
      case 4:
        type = txt.abandoned_base;
    }
    return txt.format({type: type, uid: this.uid});
  }

  function isSame(_: st.ItemBase): Bool {
    // isSame@6648
    if (!this.isSame(other)) {
      return false;
    }
    // check@14
    other = if (st.$ItemBeacon.check(other)) {
      other;
    } else {
      null;
    };
    if (other.target == this.target) {
    }
    if (other.uid != this.uid) {
      return false;
    }
    if (other.kind.constructorIndex == this.kind.constructorIndex) {
    }
    return false;
  }

  function getDisplayProps(_: other): hl.types.ArrayObj {
    // getDisplayProps@6663
    var props = this.getDisplayProps(context);
    if (context == [unknown enum variant]) {
      if (this.target != null) {
        // isDiscovered@11312
        var known = $Game._inst.me.progress.isDiscovered(this.target.<field45>());
        // getName@11646
        // push@64
        if (known) {
        } else {
          // getIdentifier@5549
        }
        // push@64
        if (this.kind.constructorIndex == 1) {
          var rl = this.kind.0;
          while (rl.length > 0) {
            if (rl.length <= 0) {
              var r = 0;
            }
            r = rl.bytes[0 << 3];
            0++;
            // get@1271
            if (get(r) != null) {
            }
            // formatResource@20773
            // push@64
          }
        }
      }
    }
    return props;
  }

  function getDeploy(): other {
    switch (this.kind.constructorIndex) {
      default:
        return null;
        // get@532
        return $Data.item.byId.get("Beacon");
        // get@532
        return $Data.item.byId.get("Beacon");
    }
  }

  function getCLID(): Int {
    return st.$ItemBeacon.__clid;
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@6693
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.kind != null) {
      // doMarkReferences@25832
      doMarkReferences(this.kind, mark, from);
    }
    if (this.target != null) {
      this.target.__bits1(mark, from);
    }
  }

  function clearReferences(_: Int) {
    // doClearReferences@25833
    var _e = doClearReferences(this.kind, mark);
    if (_e != this.kind) {
      // set_kind@7311
    }
    if (this.target != null) {
      if (this.target.__mark && -2147483648 != 0) {
        this.target = null;
      } else {
        this.target.__bits2(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@6697
    this.unserialize(__ctx);
    // getInt@5133
    this.uid = __ctx.getInt();
    // doUnserialize@25834
    var __e = doUnserialize(__ctx);
    // set_kind@7311
    this.target = __ctx.usedStructs(ent.$SpaceObject, ent.$SpaceObject.__clid);
    // getString@5142
    this.customName = __ctx.getString();
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    this.x = __ctx.input.getFloat(__ctx.inPos);
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    this.y = __ctx.input.getFloat(__ctx.inPos);
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    this.z = __ctx.input.getFloat(__ctx.inPos);
  }
}

