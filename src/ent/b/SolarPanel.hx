// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$SolarPanel extends hl.Class {
  var __clid: Int;

  dynamic function doSerialize(__this: ent.b.SolarPanel) {
    // addFloat@5124
    __ctx.addFloat(__this.baseRotation);
    // addFloat@5124
    __ctx.addFloat(__this.armRotation);
    // addFloat@5124
    __ctx.addFloat(__this.baseRotationSpeed);
    // addFloat@5124
    __ctx.addFloat(__this.armRotationSpeed);
    // addFloat@5124
    __ctx.addFloat(__this.incomingLight);
    // addFloat@5124
    __ctx.addFloat(__this.lightEfficiency);
  }

  dynamic function doUnserialize(__this: ent.b.SolarPanel) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_baseRotation@27127
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_armRotation@27130
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_baseRotationSpeed@27133
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_armRotationSpeed@27136
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_incomingLight@27139
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_lightEfficiency@27142
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // set_baseRotation@27127
    // set_armRotation@27130
    // set_baseRotationSpeed@27133
    // set_armRotationSpeed@27136
    // calculateEfficiency@27110
    // set_lightEfficiency@27142
    // getClass@15771
    if (getClass(this) == ent.b.$SolarPanel) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.SolarPanel extends ent.b.BaseBuilding {
  var baseRotation: Float;
  var armRotation: Float;
  var baseRotationSpeed: Float;
  var armRotationSpeed: Float;
  var incomingLight: Float;
  var lightEfficiency: Float;
  var currentPowerProduction: Float;
  var currentBaseRotation: Float;
  var currentArmRotation: Float;
  var lateBaseRotationSpeed: Float;
  var lateArmRotationSpeed: Float;
  var wasMoving: Bool;
  var lastBaseRotationSpeed: Float;
  var lastArmRotationSpeed: Float;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.SolarPanel) {
    // addFloat@5124
    __ctx.addFloat(__this.baseRotation);
    // addFloat@5124
    __ctx.addFloat(__this.armRotation);
    // addFloat@5124
    __ctx.addFloat(__this.baseRotationSpeed);
    // addFloat@5124
    __ctx.addFloat(__this.armRotationSpeed);
    // addFloat@5124
    __ctx.addFloat(__this.incomingLight);
    // addFloat@5124
    __ctx.addFloat(__this.lightEfficiency);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.SolarPanel) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_baseRotation@27127
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_armRotation@27130
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_baseRotationSpeed@27133
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_armRotationSpeed@27136
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_incomingLight@27139
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_lightEfficiency@27142
  }

  static function __constructor__(base: ent.b.SolarPanel, kind: ent.SpaceBase, _: <none>) {
    // __constructor__@5800
    __constructor__(this, base, kind);
    // set_baseRotation@27127
    // set_armRotation@27130
    // set_baseRotationSpeed@27133
    // set_armRotationSpeed@27136
    // calculateEfficiency@27110
    // set_lightEfficiency@27142
    // getClass@15771
    if (getClass(this) == ent.b.$SolarPanel) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function hasInteraction(): Bool {
    return true;
  }

  function activate() {
    // activate@5370
    this.activate();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    get_value(st.$State.CURRENT_MODE).0.ctrl.debugBox(new ui.input.persona.SolarPanelOrientation@21037(this));
  }

  function setDeployInfo(_: other) {
    // setDeployInfo@5725
    this.setDeployInfo(info);
    // set_incomingLight@27139
    // calculateEfficiency@27110
    // set_lightEfficiency@27142
  }

  function getPowerProduction(): Float {
    // math_pow@620
    // getAttribute@5722
    return this.lightEfficiency * math_pow(this.incomingLight / $Const.SolarPanelOptimalLight, $Const.SolarPanelOptimalLightPower) * this.getAttribute("EnergyOffer");
  }

  function syncRotations() {
    if (this.obj != null) {
      var base = this.obj.cullingCollider("Base_Rotate");
      if (base != null) {
        // setRotation@3948
        base.setRotation(0, 0, $Const.SolarPanelBaseOffset + this.currentBaseRotation * 3.141592653589793 / 180);
      }
      var arm1 = this.obj.cullingCollider("Bras_A_003");
      if (arm1 != null) {
        // setRotation@3948
        arm1.setRotation($Const.SolarPanelArmOffset + this.currentArmRotation * 3.141592653589793 / 180, 0, 0);
      }
      var arm2 = this.obj.cullingCollider("Bras_A_004");
      if (arm2 != null) {
        // setRotation@3948
        arm2.setRotation($Const.SolarPanelArmOffset + this.currentArmRotation * 3.141592653589793 / 180, 0, 0);
      }
    }
  }

  function calculatePowerProduction(_: Float): Float {
    // math_pow@620
    // getAttribute@5722
    return efficiency * math_pow(this.incomingLight / $Const.SolarPanelOptimalLight, $Const.SolarPanelOptimalLightPower) * this.getAttribute("EnergyOffer");
  }

  function calculateEfficiency(): Float {
    if (this.planet != null) {
      // getPanelDirection@27111
      var panelDir = this.getPanelDirection();
      // getLightDotFromDir@7223
      var lightDot = this.planet.getLightDotFromDir(panelDir);
      var minDot = $Const.SolarPanelMinLightDot;
    }
    // math_pow@620
    return math_pow(0 / 1 - minDot, $Const.SolarPanelDotPower);
    return 0;
  }

  function getPanelDirection(): h3d.VectorImpl {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        var armRot = this.armRotation;
        var baseRot = this.baseRotation;
      case 1:
        armRot = this.currentArmRotation;
        baseRot = this.currentBaseRotation;
    }
    // getRotation@5721
    var buildingRotation = this.getRotation();
    var qBase = new h3d.Quat@656(null, null, null, null);
    qBase = new h3d.Quat@656(0, armRot * 3.141592653589793 / 180, baseRot * 3.141592653589793 / 180);
    // multiply@4352
    qBase.multiply(buildingRotation, qBase);
    return new h3d.VectorImpl@664(2 * qBase.x * qBase.z + qBase.y * qBase.w, 2 * qBase.y * qBase.z - qBase.x * qBase.w, 1 - 2 * qBase.x * qBase.x + qBase.y * qBase.y);
  }

  function setBaseRotationSpeed__impl(_: Float) {
    // getPlayer@5073
    // allowConfig@5712
    if (!this.allowConfig(this.getPlayer())) {
      return;
    }
    var clampedSpeed = -1;
    clampedSpeed = 1;
    clampedSpeed = wantedSpeed;
    // set_baseRotationSpeed@27133
  }

  function setArmRotationSpeed__impl(_: Float) {
    // getPlayer@5073
    // allowConfig@5712
    if (!this.allowConfig(this.getPlayer())) {
      return;
    }
    var clampedSpeed = -1;
    clampedSpeed = 1;
    clampedSpeed = wantedSpeed;
    // set_armRotationSpeed@27136
  }

  function setRotation__impl(armRotation: Float, _: Float) {
    // getPlayer@5073
    // allowConfig@5712
    if (!this.allowConfig(this.getPlayer())) {
      return;
    }
    // set_baseRotation@27127
    // set_armRotation@27130
    // calculateEfficiency@27110
    // set_lightEfficiency@27142
  }

  function initObject() {
    // initObject@5640
    this.initObject();
    // syncRotations@27108
    this.syncRotations();
  }

  function postInit(): Bool {
    // postInit@5372
    this.currentArmRotation = this.armRotation;
    this.currentBaseRotation = this.baseRotation;
    // syncRotations@27108
    this.syncRotations();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // calculateEfficiency@27110
      // set_lightEfficiency@27142
    }
    // math_pow@620
    // getAttribute@5722
    this.currentPowerProduction = this.lightEfficiency * math_pow(this.incomingLight / $Const.SolarPanelOptimalLight, $Const.SolarPanelOptimalLightPower) * this.getAttribute("EnergyOffer");
    return true;
  }

  function update(_: Float) {
    // update@5643
    this.update(dt);
    var hasModification = false;
    // math_pow@620
    this.lateBaseRotationSpeed = this.lateBaseRotationSpeed + 1 - math_pow(1 - $Const.SolarPanelRotationSpeedLag, dt * hxd.$Timer.wantedFPS) * this.baseRotationSpeed - this.lateBaseRotationSpeed;
    // isNearlyZero@17607
    if (!isNearlyZero(this.lateBaseRotationSpeed, 0.1)) {
      this.currentBaseRotation = this.currentBaseRotation + this.lateBaseRotationSpeed * dt;
      hasModification = true;
    }
    // math_pow@620
    this.lateArmRotationSpeed = this.lateArmRotationSpeed + 1 - math_pow(1 - $Const.SolarPanelRotationSpeedLag, dt * hxd.$Timer.wantedFPS) * this.armRotationSpeed - this.lateArmRotationSpeed;
    // isNearlyZero@17607
    if (!isNearlyZero(this.lateArmRotationSpeed, 0.1)) {
      this.currentArmRotation = this.currentArmRotation + this.lateArmRotationSpeed * dt;
      hasModification = true;
    }
    if (hasModification) {
      // calculateEfficiency@27110
      var curEfficiency = this.calculateEfficiency();
      // math_pow@620
    }
    // getAttribute@5722
    this.currentPowerProduction = curEfficiency * math_pow(this.incomingLight / $Const.SolarPanelOptimalLight, $Const.SolarPanelOptimalLightPower) * this.getAttribute("EnergyOffer");
    // syncRotations@27108
    this.syncRotations();
    if (this.baseRotationSpeed == 0) {
    }
    var moving = if (this.armRotationSpeed == 0) {
      false;
    } else {
      true;
    };
    if (this.wasMoving != moving) {
      if (moving) {
      }
      // playSfx@5433
      this.wasMoving = moving;
    }
    if (this.lastBaseRotationSpeed != this.baseRotationSpeed) {
      if (this.baseRotationSpeed != 0) {
        this.lastBaseRotationSpeed = this.baseRotationSpeed;
        // playSfx@5433
      }
    }
    if (this.lastArmRotationSpeed != this.armRotationSpeed) {
      if (this.armRotationSpeed != 0) {
        this.lastArmRotationSpeed = this.armRotationSpeed;
        // playSfx@5433
      }
    }
  }

  function addDebugHudInfo(_: ui.comp.hud.SpaceObjectHud): ui.comp.hud.SpaceObjectHud {
    // addDebugHudInfo@5720
    hud = this.addDebugHudInfo(hud);
    var debugText = new ui.comp.FmtText@1123(hud);
    // closure capture
    <construct0>().0 = debugText;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@28379
    // registerBind@8360
    hud.registerBind((_: other) -> {
      // getPowerProduction@27107
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
    });
    return hud;
  }

  function drawDebug() {
    // getRotation@5721
    var buildingRotation = this.getRotation();
    // getPanelDirection@27111
    var panelDir = this.getPanelDirection();
    // getLocalUp@5499
    var startPoint = new h3d.VectorImpl@664(this.x + this.getLocalUp().x * 3, this.y + this.getLocalUp().y * 3, this.z + this.getLocalUp().z * 3);
    // For@22501
    // drawSTID@22503
    drawSTID(this, "rot", Vector(startPoint, new h3d.VectorImpl@664(1 - 2 * buildingRotation.y * buildingRotation.y + buildingRotation.z * buildingRotation.z * 10, 2 * buildingRotation.x * buildingRotation.y + buildingRotation.z * buildingRotation.w * 10, 2 * buildingRotation.x * buildingRotation.z - buildingRotation.y * buildingRotation.w * 10), null), For(9));
    // For@22501
    // Blue@22492
    // drawSTID@22503
    drawSTID(this, "panel", Vector(startPoint, new h3d.VectorImpl@664(panelDir.x * 10, panelDir.y * 10, panelDir.z * 10), null), For(9).Blue());
  }

  function getCLID(): Int {
    return ent.b.$SolarPanel.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5777
    this.serialize(__ctx);
    // doSerialize@27154
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5778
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
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$SolarPanel.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5780
    this.clearReferences(mark);
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@27155
    doUnserialize(__ctx, this);
  }

  function __net_mark_baseRotation(_: Float): Float {
    if (this.baseRotation != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function set_baseRotation(_: Float): Float {
    if (this.baseRotation != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.baseRotation = v;
    return v;
  }

  function get_networkPropBaseRotation(): Int {
    return 12;
  }

  function __net_mark_armRotation(_: Float): Float {
    if (this.armRotation != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function set_armRotation(_: Float): Float {
    if (this.armRotation != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.armRotation = v;
    return v;
  }

  function get_networkPropArmRotation(): Int {
    return 13;
  }

  function __net_mark_baseRotationSpeed(_: Float): Float {
    if (this.baseRotationSpeed != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    return v;
  }

  function set_baseRotationSpeed(_: Float): Float {
    if (this.baseRotationSpeed != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.baseRotationSpeed = v;
    return v;
  }

  function get_networkPropBaseRotationSpeed(): Int {
    return 14;
  }

  function __net_mark_armRotationSpeed(_: Float): Float {
    if (this.armRotationSpeed != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    return v;
  }

  function set_armRotationSpeed(_: Float): Float {
    if (this.armRotationSpeed != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.armRotationSpeed = v;
    return v;
  }

  function get_networkPropArmRotationSpeed(): Int {
    return 15;
  }

  function __net_mark_incomingLight(_: Float): Float {
    if (this.incomingLight != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
    }
    return v;
  }

  function set_incomingLight(_: Float): Float {
    if (this.incomingLight != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
    }
    this.incomingLight = v;
    return v;
  }

  function get_networkPropIncomingLight(): Int {
    return 16;
  }

  function __net_mark_lightEfficiency(_: Float): Float {
    if (this.lightEfficiency != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    return v;
  }

  function set_lightEfficiency(_: Float): Float {
    if (this.lightEfficiency != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    this.lightEfficiency = v;
    return v;
  }

  function get_networkPropLightEfficiency(): Int {
    return 17;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5789
        this.networkSetBitCond(b);
      case 12:
        // networkSetBit@5031
        this.networkSetBit(12);
      case 13:
        // networkSetBit@5031
        this.networkSetBit(13);
      case 14:
        // networkSetBit@5031
        this.networkSetBit(14);
      case 15:
        // networkSetBit@5031
        this.networkSetBit(15);
      case 16:
        // networkSetBit@5031
        this.networkSetBit(16);
      case 17:
        // networkSetBit@5031
        this.networkSetBit(17);
    }
  }

  function setBaseRotationSpeed(_: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@27153
        var fieldName = this.networkGetName(6, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 6);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(wantedSpeed);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null));
      }
      return;
    }
    // setBaseRotationSpeed__impl@27112
    this.setBaseRotationSpeed__impl(wantedSpeed);
  }

  function setArmRotationSpeed(_: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@27153
        var fieldName = this.networkGetName(7, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 7);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(wantedSpeed);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null));
      }
      return;
    }
    // setArmRotationSpeed__impl@27113
    this.setArmRotationSpeed__impl(wantedSpeed);
  }

  function setRotation(armRotation: Float, _: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 8, this.__host.self.ownerObject)) {
        // networkGetName@27153
        var fieldName = this.networkGetName(8, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 8);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(baseRotation);
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(armRotation);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, null));
      }
      return;
    }
    // setRotation__impl@27114
    this.setRotation__impl(baseRotation, armRotation);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
    if (b1 && 4096 != 0) {
      // addFloat@5124
      ctx.addFloat(this.baseRotation);
    }
    if (b1 && 8192 != 0) {
      // addFloat@5124
      ctx.addFloat(this.armRotation);
    }
    if (b1 && 16384 != 0) {
      // addFloat@5124
      ctx.addFloat(this.baseRotationSpeed);
    }
    if (b1 && 32768 != 0) {
      // addFloat@5124
      ctx.addFloat(this.armRotationSpeed);
    }
    if (b1 && 65536 != 0) {
      // addFloat@5124
      ctx.addFloat(this.incomingLight);
    }
    if (b1 && 131072 != 0) {
      // addFloat@5124
      ctx.addFloat(this.lightEfficiency);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_baseRotation@27127
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_armRotation@27130
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_baseRotationSpeed@27133
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32768 != 0) {
      this.__host.isSyncingProperty = 15;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_armRotationSpeed@27136
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 65536 != 0) {
      this.__host.isSyncingProperty = 16;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_incomingLight@27139
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 131072 != 0) {
      this.__host.isSyncingProperty = 17;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_lightEfficiency@27142
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 258048;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (6 > __id) {
      // networkRPC@5795
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var wantedSpeed = null;
        // getFloat@358
        wantedSpeed = __ctx.input.getFloat(__ctx.inPos);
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setBaseRotationSpeed__impl@27112
        this.setBaseRotationSpeed__impl(wantedSpeed);
      case 7:
        wantedSpeed = null;
        // getFloat@358
        wantedSpeed = __ctx.input.getFloat(__ctx.inPos);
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 7, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setArmRotationSpeed__impl@27113
        this.setArmRotationSpeed__impl(wantedSpeed);
      case 8:
        var baseRotation = null;
        var armRotation = null;
        // getFloat@358
        baseRotation = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getFloat@358
        armRotation = __ctx.input.getFloat(__ctx.inPos);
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 8, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setRotation__impl@27114
        this.setRotation__impl(baseRotation, armRotation);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5796
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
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
      // networkGetName@5797
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "baseRotation";
        return "armRotation";
        return "baseRotationSpeed";
        return "armRotationSpeed";
        return "incomingLight";
        return "lightEfficiency";
        return "setBaseRotationSpeed";
        return "setArmRotationSpeed";
        return "setRotation";
    }
  }
}

static function <none>(_: other) {
  // getPowerProduction@27107
  // ftos@618
  // __alloc__@16
  // __add__@21
  // set_text@8414
}

