// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.e.$Torchlight extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.e.Torchlight) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_batteryLevel@27446
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_isActive@27430
  }

  dynamic function __constructor__(parent: <none>, _: ent.Building) {
    this.isActive = false;
    this.batteryLevel = 1;
    // __constructor__@10548
    __constructor__(this, kind, parent);
    // getClass@15771
    if (getClass(this) == ent.e.$Torchlight) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.e.Torchlight) {
    // addFloat@5124
    __ctx.addFloat(__this.batteryLevel);
    // addBool@5126
    __ctx.addBool(__this.isActive);
  }
}

class ent.e.Torchlight extends ent.Element {
  var batteryLevel: Float;
  var isActive: Bool;
  var light: h3d.scene.pbr.SpotLight;
  var lightPowerRef: Float;
  var lightPower: Float;
  var lightSfx: shiro.audio.SoundObject;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.e.Torchlight) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_batteryLevel@27446
    reg6++;
    __ctx.inPos = reg6;
    // get@351
    if (__ctx.input.get(__ctx.inPos) != 0) {
    }
    // set_isActive@27430
  }

  static function __constructor__(kind: ent.e.Torchlight, parent: <none>, _: ent.Building) {
    this.isActive = false;
    this.batteryLevel = 1;
    // __constructor__@10548
    __constructor__(this, kind, parent);
    // getClass@15771
    if (getClass(this) == ent.e.$Torchlight) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.e.Torchlight) {
    // addFloat@5124
    __ctx.addFloat(__this.batteryLevel);
    // addBool@5126
    __ctx.addBool(__this.isActive);
  }

  function set_status(_: other): other {
    // set_status@9694
    s = this.set_status(s);
    switch (this.status.constructorIndex) {
      case 0:
        // set_isActive@27430
      case 2:
        // set_isActive@27430
    }
    return s;
  }

  function set_isActive(_: Bool): Bool {
    if (this.isActive != b) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.isActive = b;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (this.obj != null) {
        // check@14
        if (h3d.scene.pbr.$SpotLight.check(this.obj.cullingCollider("light"))) {
        }
        this.light = null;
        if (this.light != null) {
          if (this.isActive) {
            this.light.flags = this.light.flags || 2;
          } else {
            this.light.flags = this.light.flags && 2 ^ -1;
          }
        }
        if (this.light != null) {
        }
        this.lightPower = null;
        this.lightPowerRef = null;
      }
      if (this.isActive) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        } else {
          // thrown@23
          throw thrown("Can't access game on server")
        }
        if (null == null) {
        } else {
          // closure : <none>@28417
        }
        // getWindow@13701
        if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.elt.$TorchlightBattery, null.<none>) == null) {
        }
      } else {
        if (this.status == [unknown enum variant]) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          if (null == null) {
          } else {
            // closure : <none>@28417
          }
          // getWindow@13701
          if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.elt.$TorchlightBattery, null.<none>) != null) {
            if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.elt.$TorchlightBattery, null.<none>) != null) {
              if (get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.elt.$TorchlightBattery, null.<none>).parent != null) {
                get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.elt.$TorchlightBattery, null.<none>).parent.visible(get_value(st.$State.CURRENT_MODE).0.ui.getWindow(ui.win.elt.$TorchlightBattery, null.<none>));
              }
            }
          }
        }
      }
      if (this.isActive) {
      }
      // playSfx@5433
      if (this.isActive) {
        // playSfx@5433
        this.lightSfx = this.playSfx("Torchlight_State", null, null);
      } else {
        if (this.lightSfx != null) {
          // release@8228
          this.lightSfx.release();
        }
      }
    }
    return b;
  }

  function consumeBattery__impl(_: Float) {
    // set_batteryLevel@27446
    // set_isActive@27430
  }

  function fillBattery__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(15)) {
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // set_batteryLevel@27446
      // set_isActive@27430
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // playSfx@5433
    }
  }

  function isLowBattery(): Bool {
    return false;
  }

  function updateLightFx(_: Float) {
    if (this.light != null) {
    }
    // isLowBattery@27433
    if (!this.isLowBattery()) {
      this.lightPower = this.lightPowerRef;
    } else {
      this.lightPower = 0.1 + random() * 0.4;
      // playSfx@5433
      this.lightPower = this.lightPower + this.lightPowerRef - this.lightPower * 3 * dt;
    }
    this.light.power = this.lightPower;
  }

  function canDrop(): Bool {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // isInDarkness@10099
    return !get_value(st.$State.CURRENT_MODE).0.me.persona.isInDarkness();
  }

  function update(_: Float) {
    // update@9709
    this.update(dt);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // hasModal@13700
    if (get_value(st.$State.CURRENT_MODE).0.ui.hasModal()) {
      return;
    }
    if (this.isActive) {
      // consumeBattery@27451
      this.consumeBattery($Const.TorchlightBatteryDrainSpeed * dt);
      // updateLightFx@27434
      this.updateLightFx(dt);
      if (this.lightSfx != null) {
        // set@533
        new haxe.ds.StringMap@137().set("BatteryValue", this.batteryLevel);
        // setParams@8257
        this.lightSfx.setParams(new haxe.ds.StringMap@137());
      }
    }
  }

  function onRemove() {
    // onRemove@5431
    this.onRemove();
    if (this.lightSfx != null) {
      // release@8228
      this.lightSfx.release();
    }
  }

  function getCLID(): Int {
    return ent.e.$Torchlight.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@9740
    this.serialize(__ctx);
    // doSerialize@27459
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@9741
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.e.$Torchlight.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@9742
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@9743
    this.clearReferences(mark);
  }

  function unserializeInit() {
    // unserializeInit@9744
    this.unserializeInit();
    // set_batteryLevel@27446
    // set_isActive@27430
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@9745
    this.unserialize(__ctx);
    // doUnserialize@27460
    doUnserialize(__ctx, this);
  }

  function __net_mark_batteryLevel(_: Float): Float {
    if (this.batteryLevel != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function set_batteryLevel(_: Float): Float {
    if (this.batteryLevel != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.batteryLevel = v;
    return v;
  }

  function get_networkPropBatteryLevel(): Int {
    return 12;
  }

  function __net_mark_isActive(_: Bool): Bool {
    if (this.isActive != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function get_networkPropIsActive(): Int {
    return 13;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@9757
        this.networkSetBitCond(b);
      case 12:
        // networkSetBit@5031
        this.networkSetBit(12);
      case 13:
        // networkSetBit@5031
        this.networkSetBit(13);
    }
  }

  function consumeBattery(_: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@9678
      if (!this.networkAllow(1, 14, this.__host.self.ownerObject)) {
        // networkGetName@27458
        var fieldName = this.networkGetName(14, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 14);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 14, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(v);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 14, null));
      }
      return;
    }
    // consumeBattery__impl@27431
    this.consumeBattery__impl(v);
  }

  function fillBattery() {
    if (this.__host != null) {
      if (!this.__host.isAuth) {
        // networkAllow@9678
        if (!this.networkAllow(0, 15, this.__host.self.ownerObject)) {
          // networkGetName@27458
          var fieldName = this.networkGetName(15, true);
          // __add__@21
          // __add__@21
          this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
          return;
        }
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 15);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 15, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 15, null));
      }
      if (!this.__host.isAuth) {
        return;
      }
    }
    // fillBattery__impl@27432
    this.fillBattery__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@9771
    this.networkFlush(ctx);
    if (b1 && 4096 != 0) {
      // addFloat@5124
      ctx.addFloat(this.batteryLevel);
    }
    if (b1 && 8192 != 0) {
      // addBool@5126
      ctx.addBool(this.isActive);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@9772
    this.networkSync(ctx);
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_batteryLevel@27446
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      if (ctx.input.get(ctx.inPos) != 0) {
      }
      // set_isActive@27430
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@9773
    var mask = this.getVisibilityMask(groups) || 12288;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (14 > __id) {
      // networkRPC@9774
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var v = null;
        // getFloat@358
        v = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@9678
          }
        }
        if (!this.networkAllow(1, 14, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // consumeBattery__impl@27431
        this.consumeBattery__impl(v);
      case 15:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@9678
            if (!this.networkAllow(0, 15, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (this. == null) {
              this. = this;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(this, 15);
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              0++;
              if (this.__host.targetClient != null) {
                if (this.__host.targetClient != this.__host.clients.array[0]) {
                  continue;
                }
              }
              if (this. == null) {
                this. = this;
              }
              // beginRPC@5263
              if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 15, null)) {
                continue;
              }
              // endRPC@5264
              this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 15, null));
            }
          }
        }
        // fillBattery__impl@27432
        this.fillBattery__impl();
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@9775
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    return schema;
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
      // networkGetName@9776
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "batteryLevel";
        return "isActive";
        return "consumeBattery";
        return "fillBattery";
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

