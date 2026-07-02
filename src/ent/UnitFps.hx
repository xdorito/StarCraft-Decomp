// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.UnitFps extends ent.MovingObject {
  var damages: Float;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.UnitFps) {
    // addFloat@5124
    __ctx.addFloat(__this.damages);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.UnitFps) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_damages@10019
  }

  static function __constructor__(parentState: ent.UnitFps, startSystem: shiro.db.State, _: ent.System) {
    // __constructor__@8824
    __constructor__(this, parentState, startSystem);
    // getClass@15771
    if (getClass(this) == ent.$UnitFps) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_killed(): Bool {
    if (this.damages == this.getMaxHealth()) {
    }
    return false;
  }

  function getMaxHealth(): Float {
    return 1;
  }

  function getHitDamages(): Float {
    return 0;
  }

  function takeDamages__impl(_: Float) {
    // get_killed@10002
    if (!this.get_killed()) {
    }
    // set_damages@10019
    // onTakeDamages@10024
    this.onTakeDamages();
    // clientOnTakeDamages@10027
    this.clientOnTakeDamages();
    var health = this.getMaxHealth();
    // set_damages@10019
    // onDeath@10026
    this.onDeath();
  }

  function healDamages__impl(playFx: Float, _: other) {
    if (playFx == null) {
    }
    if (this.damages == 0) {
      return;
    }
    // set_damages@10019
    // set_damages@10019
    // onHealDamages@10025
    this.onHealDamages();
    if (true) {
      // clientOnHealDamages@10028
      this.clientOnHealDamages();
    }
  }

  function onTakeDamages__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(11)) {
      return;
    }
  }

  function onHealDamages__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(12)) {
      return;
    }
  }

  function onDeath__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(13)) {
      return;
    }
  }

  function clientOnTakeDamages__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(14)) {
      return;
    }
  }

  function clientOnHealDamages__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(15)) {
      return;
    }
  }

  function getCLID(): Int {
    return ent.$UnitFps.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@8773
    this.serialize(__ctx);
    // doSerialize@10035
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@8774
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.$UnitFps.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@8775
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@8776
    this.clearReferences(mark);
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@8778
    this.unserialize(__ctx);
    // doUnserialize@10036
    doUnserialize(__ctx, this);
  }

  function __net_mark_damages(_: Float): Float {
    if (this.damages != v) {
      // networkSetBit@5031
      this.networkSetBit(19);
    }
    return v;
  }

  function set_damages(_: Float): Float {
    if (this.damages != v) {
      // networkSetBit@5031
      this.networkSetBit(19);
    }
    this.damages = v;
    return v;
  }

  function get_networkPropDamages(): Int {
    return 19;
  }

  function networkSetBitCond(_: Int) {
    if (b == 19) {
      // networkSetBit@5031
      this.networkSetBit(19);
    } else {
      // networkSetBitCond@8805
      this.networkSetBitCond(b);
    }
  }

  function takeDamages(_: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      if (!this.networkAllow(1, 9, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(9, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 9);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(v);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, null));
      }
      return;
    }
    this.takeDamages__impl(v);
  }

  function healDamages(playFx: Float, _: other) {
    if (playFx == null) {
    }
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      if (!this.networkAllow(1, 10, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(10, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 10);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 10, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(v);
        if (true == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addByte@5118
        this.__host.clients.array[0].ctx.addByte(1);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(true);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 10, null));
      }
      return;
    }
    // healDamages__impl@10006
    this.healDamages__impl(v, true);
  }

  function onTakeDamages() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 11);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 11, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 11, null));
        }
        return;
      }
    }
    this.onTakeDamages__impl();
  }

  function onHealDamages() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 12);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 12, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 12, null));
        }
        return;
      }
    }
    // onHealDamages__impl@10008
    this.onHealDamages__impl();
  }

  function onDeath() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 13);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 13, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 13, null));
        }
        return;
      }
    }
    this.onDeath__impl();
  }

  function clientOnTakeDamages() {
    if (this.__host == null) {
      return;
    }
    if (this.__host.isAuth) {
      if (reg1. == null) {
        reg1. = reg1;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(reg1, 14);
      this.__host.totalSentBytes();
      this.__host.isDispatching = true;
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        reg11++;
        if (this.(2, 14, this.__host.clients.array[0].ownerObject)) {
          if (this.__host.clients.array[0] == null) {
            if (this.__host.isAuth) {
            }
          }
          this.__host.ctx = this.__host.clients.array[0].ctx;
          this.__host.targetClient = this.__host.clients.array[0];
          if (this == null) {
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 <= beginRPC(this.__host, this.__host.ctx, this, 14, null)) {
            // endRPC@5264
            this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 14, null));
            if (!this.__host.isAuth) {
              // flushSend@5284
              this.__host.flushSend();
            }
          }
        }
      }
      this.__host.isDispatching = false;
      if (this.__host.targetClient == null) {
        if (this.__host.isAuth) {
        }
      }
      this.__host.ctx = this.__host.targetClient.ctx;
      this.__host.targetClient = this.__host.targetClient;
      if (this.networkAllow(2, 14, this.__host.self.ownerObject)) {
        this.clientOnTakeDamages__impl();
      }
    } else {
      if (!this.networkAllow(6, 14, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(14, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (reg1. == null) {
        reg1. = reg1;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(reg1, 14);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (reg1. == null) {
          reg1. = reg1;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, reg1, 14, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, reg1, 14, null));
      }
    }
  }

  function clientOnHealDamages() {
    if (this.__host == null) {
      return;
    }
    if (this.__host.isAuth) {
      if (reg1. == null) {
        reg1. = reg1;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(reg1, 15);
      this.__host.totalSentBytes();
      this.__host.isDispatching = true;
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        reg11++;
        if (this.(2, 15, this.__host.clients.array[0].ownerObject)) {
          if (this.__host.clients.array[0] == null) {
            if (this.__host.isAuth) {
            }
          }
          this.__host.ctx = this.__host.clients.array[0].ctx;
          this.__host.targetClient = this.__host.clients.array[0];
          if (this == null) {
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 <= beginRPC(this.__host, this.__host.ctx, this, 15, null)) {
            // endRPC@5264
            this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 15, null));
            if (!this.__host.isAuth) {
              // flushSend@5284
              this.__host.flushSend();
            }
          }
        }
      }
      this.__host.isDispatching = false;
      if (this.__host.targetClient == null) {
        if (this.__host.isAuth) {
        }
      }
      this.__host.ctx = this.__host.targetClient.ctx;
      this.__host.targetClient = this.__host.targetClient;
      if (this.networkAllow(2, 15, this.__host.self.ownerObject)) {
        this.clientOnHealDamages__impl();
      }
    } else {
      if (!this.networkAllow(6, 15, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(15, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (reg1. == null) {
        reg1. = reg1;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(reg1, 15);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (reg1. == null) {
          reg1. = reg1;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, reg1, 15, null)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, reg1, 15, null));
      }
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@8814
    this.networkFlush(ctx);
    if (b1 && 524288 != 0) {
      // addFloat@5124
      ctx.addFloat(this.damages);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@8815
    this.networkSync(ctx);
    if (this.__bits1 && 524288 != 0) {
      this.__host.isSyncingProperty = 19;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_damages@10019
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@8816
    var mask = this.getVisibilityMask(groups) || 524288;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (9 > __id) {
      // networkRPC@8818
      return reg4.networkRPC(__ctx, __id, __clientResult);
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
          }
        }
        if (!this.networkAllow(1, 9, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        this.takeDamages__impl(v);
      case 10:
        v = null;
        var playFx = null;
        // getFloat@358
        v = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        reg7++;
        __ctx.inPos = reg7;
        // get@351
        playFx = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          reg7++;
          __ctx.inPos = reg7;
          // get@351
          if (__ctx.input.get(__ctx.inPos) != 0) {
          }
          false;
        };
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
          }
        }
        if (!this.networkAllow(1, 10, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // healDamages__impl@10006
        reg4.healDamages__impl(v, playFx);
      case 11:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        this.onTakeDamages__impl();
      case 12:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        // onHealDamages__impl@10008
        reg4.onHealDamages__impl();
      case 13:
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            return false;
          }
        }
        this.onDeath__impl();
      case 14:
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
            if (!this.networkAllow(0, 14, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 14);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg7++;
              if (this.(2, 14, this.__host.clients.array[0].ownerObject)) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 14, null)) {
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 14, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
            if (!this.networkAllow(2, 14, this.__host.self.ownerObject)) {
              return true;
            }
          }
        }
        this.clientOnTakeDamages__impl();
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
            if (!this.networkAllow(0, 15, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 15);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg7++;
              if (this.(2, 15, this.__host.clients.array[0].ownerObject)) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 15, null)) {
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 15, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
            if (!this.networkAllow(2, 15, this.__host.self.ownerObject)) {
              return true;
            }
          }
        }
        this.clientOnHealDamages__impl();
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@8819
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PNull([unknown enum variant]);
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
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
    if (19 > id) {
      // networkGetName@8820
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "damages";
        return "takeDamages";
        return "healDamages";
        return "onTakeDamages";
        return "onHealDamages";
        return "onDeath";
        return "clientOnTakeDamages";
        return "clientOnHealDamages";
    }
  }
}

class ent.$UnitFps extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.UnitFps) {
    // addFloat@5124
    __ctx.addFloat(__this.damages);
  }

  dynamic function doUnserialize(__this: ent.UnitFps) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_damages@10019
  }

  dynamic function __constructor__(startSystem: shiro.db.State, _: ent.System) {
    // __constructor__@8824
    __constructor__(this, parentState, startSystem);
    // getClass@15771
    if (getClass(this) == ent.$UnitFps) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

