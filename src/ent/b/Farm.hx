// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$SupplementsStorage extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: ent.b.Farm) {
    if (farm == null) {
    } else {
      if (farm. == null) {
        farm. = farm;
      }
    }
    // __constructor__@7191
    __constructor__(this, [unknown enum variant], farm);
    // getClass@15771
    if (getClass(this) == ent.b.$SupplementsStorage) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.$Farm extends hl.Class {
  var ZONE_COUNT: Int;
  var __clid: Int;

  dynamic function calcDuration(): Int {
    // math_round@16697
    return math_round(d.min + random() * d.max - d.min * 60 * 60);
  }

  dynamic function toPlant(): other {
    while ($Data.farm.all.length > 0) {
      reg6++;
      if ($Data.farm.all.length <= 0) {
        var f = null;
      }
      f = $Data.farm.all.array[0];
      if (f.props.seed == kind) {
        return f;
      }
    }
    return null;
  }

  dynamic function doUnserialize(__this: ent.b.Farm) {
    // getInt@5133
    var v0 = __ctx.getInt();
    // set_tempSetting@21860
    // getInt@5133
    v0 = __ctx.getInt();
    // set_tempReal@21863
    // getInt@5133
    v0 = __ctx.getInt();
    // set_defaultTempSetting@21866
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_lastTempUpdateTime@21869
    // getInt@5133
    v0 = __ctx.getInt();
    // set_lightSetting@21872
    // getInt@5133
    v0 = __ctx.getInt();
    // set_lightReal@21875
    // getInt@5133
    v0 = __ctx.getInt();
    // set_defaultLightSetting@21878
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_lastLightUpdateTime@21881
    // set_storage@21884
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg18++;
        var e0 = __ctx.usedStructs(ent.b.$PlotZone, ent.b.$PlotZone.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_zones@21887
  }

  dynamic function findPlantOrigin(): <none> {
    while ($Data.farm.all.length > 0) {
      reg6++;
      if ($Data.farm.all.length <= 0) {
        var f = null;
      }
      f = $Data.farm.all.array[0];
      if (f.props.grownVariants == null) {
        continue;
      }
      while (f.props.grownVariants.length > 0) {
        reg7++;
        if (f.props.grownVariants.length <= 0) {
          var v = null;
        }
        v = f.props.grownVariants.array[0];
        if (v.plant == kind) {
          return f.id;
        }
      }
    }
    return null;
  }

  dynamic function doSerialize(__this: ent.b.Farm) {
    // addInt@5121
    __ctx.addInt(__this.tempSetting);
    // addInt@5121
    __ctx.addInt(__this.tempReal);
    // addInt@5121
    __ctx.addInt(__this.defaultTempSetting);
    // addFloat@5124
    __ctx.addFloat(__this.lastTempUpdateTime);
    // addInt@5121
    __ctx.addInt(__this.lightSetting);
    // addInt@5121
    __ctx.addInt(__this.lightReal);
    // addInt@5121
    __ctx.addInt(__this.defaultLightSetting);
    // addFloat@5124
    __ctx.addFloat(__this.lastLightUpdateTime);
    if (__this.storage == null) {
    } else {
      if (__this.storage. == null) {
        __this.storage. = __this.storage;
      }
    }
    __ctx.input(__this.storage);
    if (__this.zones == null) {
    }
    if (__this.zones.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.zones.array.length + 1);
      while (__this.zones.array.length > 0) {
        if (__this.zones.array.length <= 0) {
        }
        0++;
        if (__this.zones.array.array[0] == null) {
        }
        if (__this.zones.array.array[0]. == null) {
          __this.zones.array.array[0]. = __this.zones.array.array[0];
        }
        __ctx.input(__this.zones.array.array[0]);
      }
    }
  }

  dynamic function __constructor__(kind: ent.SpaceBase, _: <none>) {
    // alloc_array@333
    // <none>@334
    this.emptyWaterObjects = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.waterMeshes = <none>(alloc_array([missing expr], 0));
    this.tempRealCache = -1;
    this.tempSettingCache = -1;
    // __constructor__@5800
    __constructor__(this, base, kind);
    // set_storage@21884
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_zones@21887
    var i = 0;
    while (ent.b.$Farm.ZONE_COUNT > i) {
      i++;
      // push@64
      if (this.zones.obj != null) {
      }
    }
    // getClass@15771
    if (getClass(this) == ent.b.$Farm) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.b.Farm extends ent.b.BaseBuilding {
  var tempSetting: Int;
  var tempReal: Int;
  var defaultTempSetting: Int;
  var lastTempUpdateTime: Float;
  var lightSetting: Int;
  var lightReal: Int;
  var defaultLightSetting: Int;
  var lastLightUpdateTime: Float;
  var storage: ent.b.SupplementsStorage;
  var zones: hxbit.ArrayProxyData;
  var tempSettingCache: Int;
  var tempRealCache: Int;
  var tempConfig: other;
  var realConfig: other;
  var lastZoneGrowthUpdateTime: Float;
  var lastZoneConsumptionUpdateTime: Float;
  var prevLightReal: Int;
  var prevTempReal: Int;
  var shuttersAnim: h3d.anim.Animation;
  var uvLightsFx: gfx.FxHandler;
  var coldHeatFx: gfx.FxHandler;
  var warmHeatFx: gfx.FxHandler;
  var hotHeatFx: gfx.FxHandler;
  var settingsHoloFx: gfx.FxHandler;
  var waterMeshes: hl.types.ArrayObj;
  var emptyWaterObjects: hl.types.ArrayObj;
  var darkObj: h3d.scene.Object;
  static var ZONE_COUNT: Int;
  static var __clid: Int;

  static function calcDuration(d: other): Int {
    // math_round@16697
    return math_round(d.min + random() * d.max - d.min * 60 * 60);
  }

  static function toPlant(kind: <none>): other {
    while ($Data.farm.all.length > 0) {
      reg6++;
      if ($Data.farm.all.length <= 0) {
        var f = null;
      }
      f = $Data.farm.all.array[0];
      if (f.props.seed == kind) {
        return f;
      }
    }
    return null;
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.Farm) {
    // getInt@5133
    var v0 = __ctx.getInt();
    // set_tempSetting@21860
    // getInt@5133
    v0 = __ctx.getInt();
    // set_tempReal@21863
    // getInt@5133
    v0 = __ctx.getInt();
    // set_defaultTempSetting@21866
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_lastTempUpdateTime@21869
    // getInt@5133
    v0 = __ctx.getInt();
    // set_lightSetting@21872
    // getInt@5133
    v0 = __ctx.getInt();
    // set_lightReal@21875
    // getInt@5133
    v0 = __ctx.getInt();
    // set_defaultLightSetting@21878
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_lastLightUpdateTime@21881
    // set_storage@21884
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg18++;
        var e0 = __ctx.usedStructs(ent.b.$PlotZone, ent.b.$PlotZone.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_zones@21887
  }

  static function findPlantOrigin(kind: <none>): <none> {
    while ($Data.farm.all.length > 0) {
      reg6++;
      if ($Data.farm.all.length <= 0) {
        var f = null;
      }
      f = $Data.farm.all.array[0];
      if (f.props.grownVariants == null) {
        continue;
      }
      while (f.props.grownVariants.length > 0) {
        reg7++;
        if (f.props.grownVariants.length <= 0) {
          var v = null;
        }
        v = f.props.grownVariants.array[0];
        if (v.plant == kind) {
          return f.id;
        }
      }
    }
    return null;
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.Farm) {
    // addInt@5121
    __ctx.addInt(__this.tempSetting);
    // addInt@5121
    __ctx.addInt(__this.tempReal);
    // addInt@5121
    __ctx.addInt(__this.defaultTempSetting);
    // addFloat@5124
    __ctx.addFloat(__this.lastTempUpdateTime);
    // addInt@5121
    __ctx.addInt(__this.lightSetting);
    // addInt@5121
    __ctx.addInt(__this.lightReal);
    // addInt@5121
    __ctx.addInt(__this.defaultLightSetting);
    // addFloat@5124
    __ctx.addFloat(__this.lastLightUpdateTime);
    if (__this.storage == null) {
    } else {
      if (__this.storage. == null) {
        __this.storage. = __this.storage;
      }
    }
    __ctx.input(__this.storage);
    if (__this.zones == null) {
    }
    if (__this.zones.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.zones.array.length + 1);
      while (__this.zones.array.length > 0) {
        if (__this.zones.array.length <= 0) {
        }
        0++;
        if (__this.zones.array.array[0] == null) {
        }
        if (__this.zones.array.array[0]. == null) {
          __this.zones.array.array[0]. = __this.zones.array.array[0];
        }
        __ctx.input(__this.zones.array.array[0]);
      }
    }
  }

  static function __constructor__(base: ent.b.Farm, kind: ent.SpaceBase, _: <none>) {
    // alloc_array@333
    // <none>@334
    this.emptyWaterObjects = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.waterMeshes = <none>(alloc_array([missing expr], 0));
    this.tempRealCache = -1;
    this.tempSettingCache = -1;
    // __constructor__@5800
    __constructor__(this, base, kind);
    // set_storage@21884
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_zones@21887
    var i = 0;
    while (ent.b.$Farm.ZONE_COUNT > i) {
      i++;
      // push@64
      if (this.zones.obj != null) {
      }
    }
    // getClass@15771
    if (getClass(this) == ent.b.$Farm) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function patch(_: Function) {
    // patch@5077
    this.patch(afterInit);
    if (this.storage == null) {
      // set_storage@21884
    }
    if (this.zones == null) {
      // alloc_array@333
      // <none>@334
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_zones@21887
      var i = 0;
      while (ent.b.$Farm.ZONE_COUNT > i) {
        i++;
        // push@64
        if (this.zones.obj != null) {
        }
      }
    }
  }

  function init() {
    // init@5716
    this.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      this.lastZoneGrowthUpdateTime = get_value(st.$State.CURRENT_MODE).0.state.time;
      this.lastZoneConsumptionUpdateTime = get_value(st.$State.CURRENT_MODE).0.state.time;
      // set_lastTempUpdateTime@21869
      // set_lastLightUpdateTime@21881
      // closure : notifyZonesItemStored@21834
      this.storage.onItemStored = this.notifyZonesItemStored;
    }
  }

  function initObject() {
    // initObject@5640
    this.initObject();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // loadCache@11798
    // loadAnimation@13677
    var anim = get_value(st.$State.CURRENT_MODE).0.cache.loadAnimation(get_loader().loadCache("assets/Buildings/Bases/Hydroponic_Farm/Anim_ShutterOpen.fbx", hxd.res.$Model), null, null);
    anim.loop = false;
    anim.pause = true;
    this.shuttersAnim = this.obj.flags(anim);
    // closure : <none>@22949
    // findAll@3898
    this.waterMeshes = this.obj.findAll((o: h3d.scene.Object) -> {
      // check@14
      var m = if (h3d.scene.$Mesh.check(o)) {
        o;
      } else {
        null;
      };
      if (m != null) {
        if (m.name != null) {
          // startsWith@15800
          if (startsWith(m.name, "waterPolygon_Full")) {
            return m;
          }
        }
      }
      return null;
    }, null);
    // closure : <none>@22950
    // findAll@3898
    this.emptyWaterObjects = this.obj.findAll((o: h3d.scene.Object) -> {
      if (o.name != null) {
        // startsWith@15800
        if (startsWith(o.name, "Empty")) {
          return o;
        }
      }
      return null;
    }, null);
    if (this.zones == null) {
    }
    while (this.zones.array.length > 0) {
      if (this.zones.array.length <= 0) {
        var z = null;
      }
      z = this.zones.array.array[0];
      var i = 0;
      i++;
      // setLiquidVisuals@21851
      this.setLiquidVisuals(i, z.liquid);
    }
    this.darkObj = this.obj.cullingCollider("DarkToggle");
    // refreshLightVisuals@21847
    this.refreshLightVisuals(true);
    this.prevLightReal = this.lightReal;
    // refreshTemperatureVisuals@21850
    this.refreshTemperatureVisuals();
    this.prevTempReal = this.tempReal;
  }

  function getCustomInteraction(_: <none>): other {
    // canInteract@5762
    if (!this.canInteract()) {
      return null;
    }
    if (this.setup == null) {
      // initPrefab@5375
    }
    // loadElementInf@11745
    var elInf = this.setup.loadElementInf(kind, null);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // checkRequiredLevel@5763
    var error = this.checkRequiredLevel(get_value(st.$State.CURRENT_MODE).0.me);
    new dynobj@10325()["action"] = elInf.props.action;
    new dynobj@10325()["details"] = elInf.props.actionDetails;
    new dynobj@10325()["maxDistance"] = elInf.props.actionMaxDistance;
    // formatError@19029
    new dynobj@10325()["error"] = formatError(error);
    var interaction = new dynobj@10325();
    if (error == null) {
    }
    interaction.enabled = false;
    return interaction;
  }

  function setDeployInfo(_: other) {
    // setDeployInfo@5725
    this.setDeployInfo(info);
    // findTempConfigWithMinEnergy@21837
    // set_defaultTempSetting@21866
    // set_tempSetting@21860
    // set_tempReal@21863
    // set_defaultLightSetting@21878
    // set_lightSetting@21872
    // set_lightReal@21875
  }

  function onDisabled() {
    // onDisabled@5732
    this.onDisabled();
    // set_tempSetting@21860
    // set_tempReal@21863
    // set_lightSetting@21872
    // set_lightReal@21875
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // set_lastLightUpdateTime@21881
    // set_lastTempUpdateTime@21869
  }

  function getStatus(): other {
    // getStatus@5741
    var status = this.getStatus();
    if (status == [unknown enum variant]) {
      // isPowered@21824
      if (!this.isPowered()) {
        return [unknown enum variant];
      }
    }
    return status;
  }

  function isPowered(): Bool {
    if (this.network != null) {
      if (this.network != null) {
      }
      if (null != null) {
      }
      if (null == 1) {
      }
      return false;
    }
    return false;
  }

  function getPowerUsage(): Float {
    var baseEnergy = if (this.enabled) {
      // getAttribute@5722
      this.getAttribute("EnergyDemand");
    } else {
      0;
    };
    // get_tempConfig@21835
    if (this.get_tempConfig() != null) {
    }
    var tempEnergy = if ($Const.FarmEnergyScale * null != null) {
      $Const.FarmEnergyScale * null;
    } else {
      0;
    };
    var lightEnergy = if (this.lightSetting == 0) {
      $Const.FarmLightEnergy;
    } else {
      0;
    };
    return baseEnergy + tempEnergy + lightEnergy;
  }

  function getHeatProduction(): Float {
    // get_realConfig@21836
    if (this.get_realConfig() != null) {
    }
    if (null != null) {
      return null;
    }
    return 0;
  }

  function hasServerRegularUpdate(): Bool {
    return true;
  }

  function serverRegularUpdate(_: Float) {
    // serverRegularUpdate@5089
    this.serverRegularUpdate(dt);
    // isPowered@21824
    var powered = this.isPowered();
    if (powered) {
      if (this.tempReal != this.tempSetting) {
        // set_tempReal@21863
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // set_lastTempUpdateTime@21869
      }
      if (this.lightReal != this.lightSetting) {
        // set_lightReal@21875
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // set_lastLightUpdateTime@21881
      }
    } else {
      if (this.tempReal != this.defaultTempSetting) {
        // set_tempReal@21863
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // set_lastTempUpdateTime@21869
      }
      if (this.lightReal != this.defaultLightSetting) {
        // set_lightReal@21875
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // set_lastLightUpdateTime@21881
      }
    }
    var speed = 1;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    var time = get_value(st.$State.CURRENT_MODE).0.state.time;
    if (this.enabled) {
      var delta = if (powered) {
        1;
      } else {
        $Const.FarmZoneConsumptionUpdateRate / speed;
      };
      this.lastZoneConsumptionUpdateTime = time;
      if (this.zones == null) {
      }
      while (this.zones.array.length > 0) {
        reg7++;
        if (this.zones.array.length <= 0) {
          var z = null;
        }
        z = this.zones.array.array[0];
        // updateConsumption@21933
        z.updateConsumption(delta * speed);
      }
    }
    delta = 1;
    delta = $Const.FarmZoneGrowthUpdateRate / speed;
    this.lastZoneGrowthUpdateTime = time;
    if (this.zones == null) {
    }
    while (this.zones.array.length > 0) {
      reg7++;
      if (this.zones.array.length <= 0) {
        z = null;
      }
      z = this.zones.array.array[0];
      // updatePlots@21939
      z.updatePlots(delta * speed);
    }
  }

  function clientRegularUpdate(_: Float) {
    // clientRegularUpdate@5733
    this.clientRegularUpdate(dt);
    if (this.lightReal != this.prevLightReal) {
      this.prevLightReal = this.lightReal;
      // refreshLightVisuals@21847
      this.refreshLightVisuals(null);
    }
    if (this.tempReal != this.prevTempReal) {
      this.prevTempReal = this.tempReal;
      // refreshTemperatureVisuals@21850
      this.refreshTemperatureVisuals();
    }
    if (!this.enabled) {
      if (this.settingsHoloFx != null) {
        // remove@6022
        this.settingsHoloFx.remove(null);
      }
      this.settingsHoloFx = null;
    } else {
      if (this.settingsHoloFx == null) {
        if (!this.underConstruction) {
          // loadCache@11798
          // fromPrefabRes@21634
          new dynobj@10325()["loop"] = true;
          // playFx@5432
          this.settingsHoloFx = this.playFx(fromPrefabRes(get_loader().loadCache("assets/fx/Building/Hydroponic_Farm/Hologram_Farm.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
          // load@5997
          this.settingsHoloFx.load();
          // getParameters@6383
          var p = this.settingsHoloFx.fx.getParameters();
          while (p.hasNext()) {
            p = p.next();
            // setParameter@6019
            this.settingsHoloFx.setParameter(p, 0);
          }
        }
      }
    }
  }

  function update(_: Float) {
    // update@5643
    this.update(dt);
    if (this.settingsHoloFx != null) {
    }
    if (null != null) {
      // getParameters@6383
      var p = this.settingsHoloFx.fx.getParameters();
      while (p.hasNext()) {
        p = p.next();
        // toString@22951
        if (toString(this.tempReal) != p) {
          // toString@22952
        }
        if (toString(this.lightReal) == p) {
          var target = 1;
        }
        target = 0;
        // getParameter@6020
        if (target == 1) {
        }
        // math_pow@620
        var val = this.settingsHoloFx.getParameter(p) + 1 - math_pow(1 - 0.2, dt * hxd.$Timer.wantedFPS) * target - this.settingsHoloFx.getParameter(p);
        // setParameter@6019
        this.settingsHoloFx.setParameter(p, val);
      }
    }
  }

  function getStorageConfig(): hl.types.ArrayObj {
    // alloc_array@333
    // getName@5656
    new dynobj@10325()["name"] = this.getName();
    new dynobj@10325()["s"] = this.storage;
    new dynobj@10325()["allowInput"] = Tag("FarmSupplement");
    new dynobj@10325()["allowOutput"] = [unknown enum variant];
    alloc_array([missing expr], 1)[0] = new dynobj@10325();
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }

  function canTransfer(count: st.ItemBase, _: Int): Bool {
    if (count > 0) {
      // consumableCount@7141
      if (count > this.storage.consumableCount(item)) {
        return false;
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // storableCount@11290
      if (count > get_value(st.$State.CURRENT_MODE).0.me.storage.storableCount(item)) {
        return false;
      }
    } else {
      count = -count;
      // storableCount@21905
      if (count > this.storage.storableCount(item)) {
        return false;
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // consumableCount@7141
      if (count > get_value(st.$State.CURRENT_MODE).0.me.storage.consumableCount(item)) {
        return false;
      }
    }
    return true;
  }

  function transfer(count: st.ItemBase, _: Int) {
    if (count > 0) {
      // consumableCount@7141
      var l = this.storage.consumableCount(item);
      if (count > l) {
        count = l;
      }
      if (count == 0) {
        return;
      }
      // playerTake@5689
      playerTake(this, item, count, null, null);
    } else {
      count = -count;
      // storableCount@21905
      l = this.storage.storableCount(item);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // consumableCount@7141
      var r = get_value(st.$State.CURRENT_MODE).0.me.storage.consumableCount(item);
      if (l > r) {
        l = r;
      }
      if (count > l) {
        count = l;
      }
      if (count <= 0) {
        return;
      }
      // playerStore@5688
      playerStore(this, item, count, null, null);
    }
  }

  function notifyZonesItemStored(_: st.ItemBase) {
    if (this.zones == null) {
    }
    while (this.zones.array.length > 0) {
      reg7++;
      if (this.zones.array.length <= 0) {
        var z = null;
      }
      z = this.zones.array.array[0];
      // countActivePlots@21931
      if (z.countActivePlots() == 0) {
        continue;
      }
      // findConsumedSupplement@21936
      if (z.findConsumedSupplement(item) == null) {
        // consumeSupplement@21935
        z.consumeSupplement(item);
      }
    }
  }

  function get_tempConfig(): other {
    if (this.tempSettingCache != this.tempSetting) {
      // getTemperatureAttribute@7230
      // get@532
      if ($Data.attribute.byId.get(this.planet.getTemperatureAttribute()).props.farmValues.length <= this.tempSetting) {
      }
      this.tempConfig = $Data.attribute.byId.get(this.planet.getTemperatureAttribute()).props.farmValues.array[this.tempSetting];
      this.tempSettingCache = this.tempSetting;
    }
    return this.tempConfig;
  }

  function get_realConfig(): other {
    if (this.tempRealCache != this.tempReal) {
      // getTemperatureAttribute@7230
      // get@532
      if ($Data.attribute.byId.get(this.planet.getTemperatureAttribute()).props.farmValues.length <= this.tempReal) {
      }
      this.realConfig = $Data.attribute.byId.get(this.planet.getTemperatureAttribute()).props.farmValues.array[this.tempReal];
    }
    return this.realConfig;
  }

  function findTempConfigWithMinEnergy(): Int {
    var min = 99999;
    var temp = 0;
    // getTemperatureAttribute@7230
    // get@532
    var inf = $Data.attribute.byId.get(this.planet.getTemperatureAttribute());
    while (inf.props.farmValues.length > 0) {
      if (inf.props.farmValues.length <= 0) {
        var values = null;
      }
      values = inf.props.farmValues.array[0];
      var i = 0;
      i++;
      if (min > values.energy) {
        min = values.energy;
        temp = i;
      }
    }
    return temp;
  }

  function setTemperature__impl(_: Int) {
    // getPlayer@5073
    // allowConfig@5712
    if (!this.allowConfig(this.getPlayer())) {
      return;
    }
    // set_tempSetting@21860
  }

  function setLight__impl(_: Int) {
    // getPlayer@5073
    // allowConfig@5712
    if (!this.allowConfig(this.getPlayer())) {
      return;
    }
    if (this.defaultLightSetting == 2) {
      if (l == 1) {
        l = 2;
      }
    }
    // set_lightSetting@21872
  }

  function setLiquid__impl(liquid: Int, _: st.ItemBase): Bool {
    // getPlayer@5073
    // allowConfig@5712
    if (!this.allowConfig(this.getPlayer())) {
      return false;
    }
    var zone = if (this.zones.array.length <= zoneIdx) {
      null;
    } else {
      this.zones.array.array[zoneIdx];
    };
    if (zone == null) {
      return false;
    }
    if (liquid.inf(zone.liquid)) {
      return false;
    }
    // hasTag@6651
    if (!liquid.hasTag("FarmLiquid")) {
      return false;
    }
    // set_liquid@21957
    // set_consumedLiquid@21966
    // consumeLiquid@21934
    zone.consumeLiquid();
    return true;
  }

  function setSupplement__impl(sup: Int, _: st.ItemBase): Bool {
    // getPlayer@5073
    // allowConfig@5712
    if (!this.allowConfig(this.getPlayer())) {
      return false;
    }
    // hasTag@6651
    if (!sup.hasTag("FarmSupplement")) {
      return false;
    }
    var zone = if (this.zones.array.length <= zoneIdx) {
      null;
    } else {
      this.zones.array.array[zoneIdx];
    };
    if (zone == null) {
      return false;
    }
    // hasSupplement@21932
    if (zone.hasSupplement(sup)) {
      return false;
    }
    // push@64
    if (zone.supplements.obj != null) {
    }
    // findConsumedSupplement@21936
    if (zone.findConsumedSupplement(sup) == null) {
      // consumeSupplement@21935
      zone.consumeSupplement(sup);
    }
    return true;
  }

  function removeSupplement__impl(sup: Int, _: st.ItemBase): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // allowConfig@5712
    if (!this.allowConfig(p)) {
      return false;
    }
    // hasTag@6651
    if (!sup.hasTag("FarmSupplement")) {
      return false;
    }
    var zone = if (this.zones.array.length <= zoneIdx) {
      null;
    } else {
      this.zones.array.array[zoneIdx];
    };
    if (zone == null) {
      return false;
    }
    while (zone.supplements.array.length > 0) {
      reg13--;
      if (zone.supplements.array.length <= reg13) {
      }
      if (zone.supplements.array.array[reg13].inf(sup)) {
        // remove@74
        if (zone.supplements.array.remove(zone.supplements.array.array[reg13])) {
          if (zone.supplements.obj != null) {
          }
        }
      }
    }
    while (zone.consumedSupplements.array.length > 0) {
      reg13--;
      if (zone.consumedSupplements.array.length <= reg13) {
      }
      if (zone.consumedSupplements.array.array[reg13].item.inf(sup)) {
        // remove@74
        if (zone.consumedSupplements.array.remove(zone.consumedSupplements.array.array[reg13])) {
          if (zone.consumedSupplements.array.array[reg13] != null) {
            // unbindHost@21984
            zone.consumedSupplements.array.array[reg13].unbindHost();
          }
          if (zone.consumedSupplements.obj != null) {
          }
        }
      }
    }
    // refreshSupplementUpdateTime@21937
    zone.refreshSupplementUpdateTime(sup);
    return true;
  }

  function plantSeed__impl(row: Int, col: Int, seed: Int, _: st.ItemBase): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // allowConfig@5712
    if (!this.allowConfig(p)) {
      return false;
    }
    var zone = if (this.zones.array.length <= zoneIdx) {
      null;
    } else {
      this.zones.array.array[zoneIdx];
    };
    if (zone == null) {
      return false;
    }
    // getPlot@21928
    var plot = zone.getPlot(row, col);
    if (plot == null) {
      return false;
    }
    // get@2273
    if (get(plot.plant) != null) {
    }
    if (null != "EmptyPlot") {
      return false;
    }
    // tryConsume@7146
    if (!p.storage.tryConsume(seed, 1)) {
      return false;
    }
    // getKind@6667
    // toPlant@21912
    var pl = toPlant(seed.getKind());
    if (pl == null) {
      return false;
    }
    // countActivePlots@21931
    if (zone.countActivePlots() == 0) {
      // consumeLiquid@21934
      zone.consumeLiquid();
      if (zone.supplements == null) {
      }
      while (zone.supplements.array.length > 0) {
        reg25++;
        if (zone.supplements.array.length <= 0) {
          var s = null;
        }
        s = zone.supplements.array.array[0];
        // consumeSupplement@21935
        zone.consumeSupplement(s);
      }
    }
    // applyPlant@21941
    zone.applyPlant(plot, pl);
    return true;
  }

  function unrootPlant__impl(row: Int, col: Int, _: Int): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // allowConfig@5712
    if (!this.allowConfig(p)) {
      return false;
    }
    var zone = if (this.zones.array.length <= zoneIdx) {
      null;
    } else {
      this.zones.array.array[zoneIdx];
    };
    if (zone == null) {
      return false;
    }
    // getPlot@21928
    var plot = zone.getPlot(row, col);
    if (plot == null) {
      return false;
    }
    // get@532
    // applyPlant@21941
    zone.applyPlant(plot, $Data.farm.byId.get("EmptyPlot"));
    // get@2273
    if (get(plot.plant) != null) {
    }
    // event@6967
    p.event(FarmUnroot(null));
    return true;
  }

  function gatherPlant__impl(row: Int, col: Int, _: Int): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // allowConfig@5712
    if (!this.allowConfig(p)) {
      return false;
    }
    var zone = if (this.zones.array.length <= zoneIdx) {
      null;
    } else {
      this.zones.array.array[zoneIdx];
    };
    if (zone == null) {
      return false;
    }
    // getPlot@21928
    var plot = zone.getPlot(row, col);
    if (plot == null) {
      return false;
    }
    // get@2273
    var pinf = get(plot.plant);
    if (pinf.props.flags && 1 << 2 == 0) {
      return false;
    }
    // math_ceil@621
    var fruitQty = math_ceil(plot.progressFruit / plot.durationFruit);
    // math_ceil@621
    var extraQty = math_ceil(plot.progressExtra / plot.durationExtra);
    var items = _hx_new();
    if (fruitQty > 0) {
      if (pinf.fruit.item == null) {
      } else {
        // getCache@17608
      }
      // add@20254
      add(items, getCache(pinf.fruit.item), fruitQty);
    }
    if (extraQty > 0) {
      if (pinf.extra.item == null) {
      } else {
        // getCache@17608
      }
      // add@20254
      add(items, getCache(pinf.extra.item), extraQty);
    }
    if (p.storage == null) {
    } else {
      if (p.storage. == null) {
        p.storage. = p.storage;
      }
    }
    // storeAll@22109
    // notifyItems@6921
    p.notifyItems(items);
    // findPlantOrigin@21914
    var origin = findPlantOrigin(pinf.id);
    if (origin != null) {
      // discoverPlant@11367
      p.progress.discoverPlant(origin);
      // get@532
      var oInf = $Data.farm.byId.get(origin);
      while (oInf.enrichments.length > 0) {
        if (oInf.enrichments.length <= 0) {
          var e = null;
        }
        e = oInf.enrichments.array[0];
        reg38++;
        var idx = 0;
        var discover = false;
        // get_cond@2313
        switch (get_cond(e).constructorIndex) {
          case 0:
            var l = get_cond(e).0;
            // hasUniqueEffect@21947
            if (zone.hasUniqueEffect("FarmPlantSetLightToUV", row, col)) {
            }
            if (l && 1 << zone.parentState.lightReal != 0) {
              // get_value@15807
              if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
              }
              // thrown@23
              throw thrown("Can't access server on client")
            }
            if (false) {
              discover = true;
            }
          case 1:
            var t = get_cond(e).0;
            if (t && 1 << this.tempReal != 0) {
              // get_value@15807
              if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
              }
              // thrown@23
              throw thrown("Can't access server on client")
            }
            if (false) {
              discover = true;
            }
          case 2:
            var sup = get_cond(e).0;
            while (sup.length > 0) {
              reg46++;
              if (sup.length <= 0) {
                var s = null;
              }
              s = sup.array[0];
              if (s.item == null) {
              }
              // getCache@17608
              // hasSupplement@21932
              if (zone.hasSupplement(getCache(s.item))) {
                if (s.item == null) {
                }
                // getCache@17608
                // consumableCount@7141
                if (this.storage.consumableCount(getCache(s.item)) > 0) {
                }
              }
              if (false) {
                // get_value@15807
                if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
                }
                // thrown@23
                throw thrown("Can't access server on client")
                if (s.item == null) {
                }
                // getCache@17608
                // getSupplementUpdateTime@21938
              }
              if (false) {
                discover = true;
              }
            }
          case 3:
            var tag = get_cond(e).0;
            // get_cond@2313
            // isEnrichmentConditionValid@21945
            discover = zone.isEnrichmentConditionValid(get_cond(e), row, col);
        }
        if (discover) {
          // discoverPlantEnrichment@11368
          p.progress.discoverPlantEnrichment(oInf.id, idx, null);
        }
      }
    }
    // get@532
    // applyPlant@21941
    zone.applyPlant(plot, $Data.farm.byId.get("EmptyPlot"));
    // event@6967
    p.event(FarmGather(pinf.id));
    return true;
  }

  function adminSetPlant__impl(row: Int, col: Int, kind: Int, _: <none>): Bool {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    var zone = if (this.zones.array.length <= zoneIdx) {
      null;
    } else {
      this.zones.array.array[zoneIdx];
    };
    if (zone == null) {
      return false;
    }
    // getPlot@21928
    var plot = zone.getPlot(row, col);
    if (plot == null) {
      return false;
    }
    // get@532
    var inf = $Data.farm.byId.get(kind);
    // applyPlant@21941
    zone.applyPlant(plot, inf);
    return true;
  }

  function refreshLightVisuals(_: other) {
    immediate = if (immediate == null) {
      false;
    } else {
      immediate;
    };
    switch (this.lightReal) {
      case 0:
        // closeShutters@21849
        this.closeShutters(immediate);
        if (this.uvLightsFx == null) {
          // loadCache@11798
          // fromPrefabRes@21634
          new dynobj@10325()["lifeStates"] = true;
          // playFx@5432
          this.uvLightsFx = this.playFx(fromPrefabRes(get_loader().loadCache("prefabs/resources/FarmPlants/FarmUV.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
        }
        if (this.darkObj != null) {
          this.darkObj.flags = this.darkObj.flags || 2;
        }
      case 1:
        // openShutters@21848
        this.openShutters(reg5);
        if (this.uvLightsFx != null) {
          // remove@6022
          this.uvLightsFx.remove(null);
        }
        this.uvLightsFx = null;
        if (this.darkObj != null) {
          this.darkObj.flags = this.darkObj.flags && 2 ^ -1;
        }
      case 2:
        // closeShutters@21849
        this.closeShutters(reg14);
        if (this.uvLightsFx != null) {
          // remove@6022
          this.uvLightsFx.remove(null);
        }
        this.uvLightsFx = null;
        if (this.darkObj != null) {
          this.darkObj.flags = this.darkObj.flags || 2;
        }
    }
  }

  function openShutters(_: other) {
    immediate = if (immediate == null) {
      false;
    } else {
      immediate;
    };
    if (immediate) {
      this.shuttersAnim.frameCount(this.shuttersAnim.frameCount);
    } else {
      this.shuttersAnim.frameCount(0);
      this.shuttersAnim.speed = 1;
      this.shuttersAnim.pause = false;
    }
  }

  function closeShutters(_: other) {
    immediate = if (immediate == null) {
      false;
    } else {
      immediate;
    };
    if (immediate) {
      this.shuttersAnim.frameCount(0);
    } else {
      this.shuttersAnim.speed = -1;
      this.shuttersAnim.pause = false;
    }
  }

  function refreshTemperatureVisuals() {
    switch (this.tempReal) {
      case 0:
        if (this.coldHeatFx == null) {
          // loadCache@11798
          // fromPrefabRes@21634
          new dynobj@10325()["lifeStates"] = true;
          // playFx@5432
          this.coldHeatFx = this.playFx(fromPrefabRes(get_loader().loadCache("prefabs/resources/FarmPlants/FarmCold.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
        }
        if (this.warmHeatFx != null) {
          // remove@6022
          this.warmHeatFx.remove(null);
        }
        this.warmHeatFx = null;
        if (this.hotHeatFx != null) {
          // remove@6022
          this.hotHeatFx.remove(null);
        }
        this.hotHeatFx = null;
      case 1:
        if (this.coldHeatFx != null) {
          // remove@6022
          this.coldHeatFx.remove(null);
        }
        this.coldHeatFx = null;
        if (this.warmHeatFx != null) {
          // remove@6022
          this.warmHeatFx.remove(null);
        }
        this.warmHeatFx = null;
        if (this.hotHeatFx != null) {
          // remove@6022
          this.hotHeatFx.remove(null);
        }
        this.hotHeatFx = null;
      case 2:
        if (this.coldHeatFx != null) {
          // remove@6022
          this.coldHeatFx.remove(null);
        }
        this.coldHeatFx = null;
        if (this.warmHeatFx == null) {
          // loadCache@11798
          // fromPrefabRes@21634
          new dynobj@10325()["lifeStates"] = true;
          // playFx@5432
          this.warmHeatFx = this.playFx(fromPrefabRes(get_loader().loadCache("prefabs/resources/FarmPlants/FarmWarm.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
        }
        if (this.hotHeatFx != null) {
          // remove@6022
          this.hotHeatFx.remove(null);
        }
        this.hotHeatFx = null;
      case 3:
        if (this.coldHeatFx != null) {
          // remove@6022
          this.coldHeatFx.remove(null);
        }
        this.coldHeatFx = null;
        if (this.warmHeatFx != null) {
          // remove@6022
          this.warmHeatFx.remove(null);
        }
        this.warmHeatFx = null;
        if (this.hotHeatFx == null) {
          // loadCache@11798
          // fromPrefabRes@21634
          new dynobj@10325()["lifeStates"] = true;
          // playFx@5432
          this.hotHeatFx = this.playFx(fromPrefabRes(get_loader().loadCache("prefabs/resources/FarmPlants/FarmHeat.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
        }
    }
  }

  function setLiquidVisuals(liquid: Int, _: st.ItemBase) {
    var water = if (this.waterMeshes.length <= zoneIdx) {
      null;
    } else {
      this.waterMeshes.array[zoneIdx];
    };
    var empty = if (this.emptyWaterObjects.length <= zoneIdx) {
      null;
    } else {
      this.emptyWaterObjects.array[zoneIdx];
    };
    if (liquid == null) {
      if (water != null) {
        water.flags = water.flags && 2 ^ -1;
      }
      if (empty != null) {
        empty.flags = empty.flags || 2;
      }
    } else {
      if (water != null) {
        water.flags = water.flags || 2;
      }
      if (empty != null) {
        empty.flags = empty.flags && 2 ^ -1;
      }
      var shader = if (water != null) {
        // getShader@3478
        water.material.passes.getShader(prefab.$WaterPolygonShader);
      } else {
        null;
      };
      if (shader != null) {
        // getInfo@6670
        var gradient = if (liquid.getInfo().visual.gradient != null) {
          liquid.getInfo().visual.gradient;
        } else {
          $Const.FarmBaseLiquidGradient;
        };
        // textureFromCDB@21120
        shader.colorGradient__ = textureFromCDB(gradient, 128);
      }
    }
  }

  function getCLID(): Int {
    return ent.b.$Farm.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5777
    this.serialize(__ctx);
    // doSerialize@21915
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
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$Farm.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5779
    this.markReferences(mark, from);
    if (this.storage != null) {
      // markReferences@21910
      this.storage.markReferences(mark, from);
    }
    if (this.zones != null) {
      if (this.zones == null) {
      }
      while (this.zones.array.length > 0) {
        reg5++;
        if (this.zones.array.length <= 0) {
          var __val = null;
        }
        __val = this.zones.array.array[0];
        if (__val != null) {
          // markReferences@21952
          __val.markReferences(mark, from);
        }
      }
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
    if (this.storage != null) {
      if (this.storage.__mark && -2147483648 != 0) {
        // set_storage@21884
      } else {
        // clearReferences@7157
        this.storage.clearReferences(mark);
      }
    }
    var __arr = this.zones;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          var __val = null;
        }
        __val = __arr.array.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@21953
          __val.clearReferences(mark);
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@5781
    this.unserializeInit();
    this.tempSettingCache = -1;
    this.tempRealCache = -1;
    // alloc_array@333
    // <none>@334
    this.waterMeshes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.emptyWaterObjects = <none>(alloc_array([missing expr], 0));
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5782
    this.unserialize(__ctx);
    // doUnserialize@21916
    doUnserialize(__ctx, this);
  }

  function __net_mark_tempSetting(_: Int): Int {
    if (this.tempSetting != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    return v;
  }

  function set_tempSetting(_: Int): Int {
    if (this.tempSetting != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
    }
    this.tempSetting = v;
    return v;
  }

  function get_networkPropTempSetting(): Int {
    return 12;
  }

  function __net_mark_tempReal(_: Int): Int {
    if (this.tempReal != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function set_tempReal(_: Int): Int {
    if (this.tempReal != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.tempReal = v;
    return v;
  }

  function get_networkPropTempReal(): Int {
    return 13;
  }

  function __net_mark_defaultTempSetting(_: Int): Int {
    if (this.defaultTempSetting != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    return v;
  }

  function set_defaultTempSetting(_: Int): Int {
    if (this.defaultTempSetting != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.defaultTempSetting = v;
    return v;
  }

  function get_networkPropDefaultTempSetting(): Int {
    return 14;
  }

  function __net_mark_lastTempUpdateTime(_: Float): Float {
    if (this.lastTempUpdateTime != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    return v;
  }

  function set_lastTempUpdateTime(_: Float): Float {
    if (this.lastTempUpdateTime != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.lastTempUpdateTime = v;
    return v;
  }

  function get_networkPropLastTempUpdateTime(): Int {
    return 15;
  }

  function __net_mark_lightSetting(_: Int): Int {
    if (this.lightSetting != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
    }
    return v;
  }

  function set_lightSetting(_: Int): Int {
    if (this.lightSetting != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
    }
    this.lightSetting = v;
    return v;
  }

  function get_networkPropLightSetting(): Int {
    return 16;
  }

  function __net_mark_lightReal(_: Int): Int {
    if (this.lightReal != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    return v;
  }

  function set_lightReal(_: Int): Int {
    if (this.lightReal != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
    }
    this.lightReal = v;
    return v;
  }

  function get_networkPropLightReal(): Int {
    return 17;
  }

  function __net_mark_defaultLightSetting(_: Int): Int {
    if (this.defaultLightSetting != v) {
      // networkSetBit@5031
      this.networkSetBit(18);
    }
    return v;
  }

  function set_defaultLightSetting(_: Int): Int {
    if (this.defaultLightSetting != v) {
      // networkSetBit@5031
      this.networkSetBit(18);
    }
    this.defaultLightSetting = v;
    return v;
  }

  function get_networkPropDefaultLightSetting(): Int {
    return 18;
  }

  function __net_mark_lastLightUpdateTime(_: Float): Float {
    if (this.lastLightUpdateTime != v) {
      // networkSetBit@5031
      this.networkSetBit(19);
    }
    return v;
  }

  function set_lastLightUpdateTime(_: Float): Float {
    if (this.lastLightUpdateTime != v) {
      // networkSetBit@5031
      this.networkSetBit(19);
    }
    this.lastLightUpdateTime = v;
    return v;
  }

  function get_networkPropLastLightUpdateTime(): Int {
    return 19;
  }

  function __net_mark_storage(_: ent.b.SupplementsStorage): ent.b.SupplementsStorage {
    if (this.storage != v) {
      // networkSetBit@5031
      this.networkSetBit(20);
    }
    return v;
  }

  function set_storage(_: ent.b.SupplementsStorage): ent.b.SupplementsStorage {
    if (this.storage != v) {
      // networkSetBit@5031
      this.networkSetBit(20);
    }
    this.storage = v;
    return v;
  }

  function get_networkPropStorage(): Int {
    return 20;
  }

  function __net_mark_zones(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.zones != v) {
      // networkSetBit@5031
      this.networkSetBit(21);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 21);
      }
    }
    return v;
  }

  function set_zones(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.zones != v) {
      // networkSetBit@5031
      this.networkSetBit(21);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 21);
      }
    }
    this.zones = v;
    return v;
  }

  function get_networkPropZones(): Int {
    return 21;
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
      case 18:
        // networkSetBit@5031
        this.networkSetBit(18);
      case 19:
        // networkSetBit@5031
        this.networkSetBit(19);
      case 20:
        // networkSetBit@5031
        this.networkSetBit(20);
      case 21:
        // networkSetBit@5031
        this.networkSetBit(21);
    }
  }

  function setTemperature(_: Int) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@21904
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
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(t);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, null));
      }
      return;
    }
    // setTemperature__impl@21838
    this.setTemperature__impl(t);
  }

  function setLight(_: Int) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@21904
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
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(l);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, null));
      }
      return;
    }
    // setLight__impl@21839
    this.setLight__impl(l);
  }

  function setLiquid(liquid: Int, onResult: st.ItemBase, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 8, this.__host.self.ownerObject)) {
        // networkGetName@21904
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
      // closure : <none>@22987
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(zoneIdx);
        if (liquid == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>));
      }
      return;
    }
    // setLiquid__impl@21840
    var _v = this.setLiquid__impl(zoneIdx, liquid);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function setSupplement(sup: Int, onResult: st.ItemBase, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 9, this.__host.self.ownerObject)) {
        // networkGetName@21904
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
      // closure : <none>@22988
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(zoneIdx);
        if (sup == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, onResult.<none>.<none>));
      }
      return;
    }
    // setSupplement__impl@21841
    var _v = this.setSupplement__impl(zoneIdx, sup);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function removeSupplement(sup: Int, onResult: st.ItemBase, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 10, this.__host.self.ownerObject)) {
        // networkGetName@21904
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
      // closure : <none>@22989
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 10, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(zoneIdx);
        if (sup == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 10, onResult.<none>.<none>));
      }
      return;
    }
    // removeSupplement__impl@21842
    var _v = this.removeSupplement__impl(zoneIdx, sup);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function plantSeed(row: Int, col: Int, seed: Int, onResult: st.ItemBase, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 11, this.__host.self.ownerObject)) {
        // networkGetName@21904
        var fieldName = this.networkGetName(11, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 11);
      // closure : <none>@22990
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 11, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(zoneIdx);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(row);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(col);
        if (seed == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 11, onResult.<none>.<none>));
      }
      return;
    }
    // plantSeed__impl@21843
    var _v = plantSeed__impl(this, zoneIdx, row, col, seed);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function unrootPlant(row: Int, col: Int, onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 12, this.__host.self.ownerObject)) {
        // networkGetName@21904
        var fieldName = this.networkGetName(12, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 12);
      // closure : <none>@22991
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 12, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(zoneIdx);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(row);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(col);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 12, onResult.<none>.<none>));
      }
      return;
    }
    // unrootPlant__impl@21844
    var _v = this.unrootPlant__impl(zoneIdx, row, col);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function gatherPlant(row: Int, col: Int, onResult: Int, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 13, this.__host.self.ownerObject)) {
        // networkGetName@21904
        var fieldName = this.networkGetName(13, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 13);
      // closure : <none>@22992
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 13, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(zoneIdx);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(row);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(col);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 13, onResult.<none>.<none>));
      }
      return;
    }
    // gatherPlant__impl@21845
    var _v = this.gatherPlant__impl(zoneIdx, row, col);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function adminSetPlant(row: Int, col: Int, kind: Int, onResult: <none>, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@5488
      if (!this.networkAllow(1, 14, this.__host.self.ownerObject)) {
        // networkGetName@21904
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
      // closure : <none>@22993
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 14, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(zoneIdx);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(row);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(col);
        // addString@5139
        this.__host.clients.array[0].ctx.addString(kind);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 14, onResult.<none>.<none>));
      }
      return;
    }
    // adminSetPlant__impl@21846
    var _v = adminSetPlant__impl(this, zoneIdx, row, col, kind);
    if (onResult != null) {
      onResult(_v);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5792
    this.networkFlush(ctx);
    if (b1 && 4096 != 0) {
      // addInt@5121
      ctx.addInt(this.tempSetting);
    }
    if (b1 && 8192 != 0) {
      // addInt@5121
      ctx.addInt(this.tempReal);
    }
    if (b1 && 16384 != 0) {
      // addInt@5121
      ctx.addInt(this.defaultTempSetting);
    }
    if (b1 && 32768 != 0) {
      // addFloat@5124
      ctx.addFloat(this.lastTempUpdateTime);
    }
    if (b1 && 65536 != 0) {
      // addInt@5121
      ctx.addInt(this.lightSetting);
    }
    if (b1 && 131072 != 0) {
      // addInt@5121
      ctx.addInt(this.lightReal);
    }
    if (b1 && 262144 != 0) {
      // addInt@5121
      ctx.addInt(this.defaultLightSetting);
    }
    if (b1 && 524288 != 0) {
      // addFloat@5124
      ctx.addFloat(this.lastLightUpdateTime);
    }
    if (b1 && 1048576 != 0) {
      if (this.storage == null) {
      } else {
        if (this.storage. == null) {
          this.storage. = this.storage;
        }
      }
      ctx.input(this.storage);
    }
    if (b1 && 2097152 != 0) {
      if (this.zones == null) {
      }
      if (this.zones.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.zones.array.length + 1);
        while (this.zones.array.length > 0) {
          if (this.zones.array.length <= 0) {
          }
          0++;
          if (this.zones.array.array[0] == null) {
          }
          if (this.zones.array.array[0]. == null) {
            this.zones.array.array[0]. = this.zones.array.array[0];
          }
          ctx.input(this.zones.array.array[0]);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5793
    this.networkSync(ctx);
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getInt@5133
      var v0 = ctx.getInt();
      // set_tempSetting@21860
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // getInt@5133
      v0 = ctx.getInt();
      // set_tempReal@21863
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      // getInt@5133
      v0 = ctx.getInt();
      // set_defaultTempSetting@21866
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32768 != 0) {
      this.__host.isSyncingProperty = 15;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_lastTempUpdateTime@21869
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 65536 != 0) {
      this.__host.isSyncingProperty = 16;
      // getInt@5133
      v0 = ctx.getInt();
      // set_lightSetting@21872
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 131072 != 0) {
      this.__host.isSyncingProperty = 17;
      // getInt@5133
      v0 = ctx.getInt();
      // set_lightReal@21875
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 262144 != 0) {
      this.__host.isSyncingProperty = 18;
      // getInt@5133
      v0 = ctx.getInt();
      // set_defaultLightSetting@21878
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 524288 != 0) {
      this.__host.isSyncingProperty = 19;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_lastLightUpdateTime@21881
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 1048576 != 0) {
      this.__host.isSyncingProperty = 20;
      // set_storage@21884
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2097152 != 0) {
      this.__host.isSyncingProperty = 21;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg18++;
          var e0 = ctx.usedStructs(ent.b.$PlotZone, ent.b.$PlotZone.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_zones@21887
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5794
    var mask = this.getVisibilityMask(groups) || 4190208;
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
        var t = null;
        // getInt@5133
        var v0 = __ctx.getInt();
        t = v0;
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
        // setTemperature__impl@21838
        this.setTemperature__impl(t);
      case 7:
        var l = null;
        // getInt@5133
        v0 = __ctx.getInt();
        l = v0;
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
        // setLight__impl@21839
        this.setLight__impl(l);
      case 8:
        var zoneIdx = null;
        var liquid = null;
        // getInt@5133
        zoneIdx = __ctx.getInt();
        reg14++;
        __ctx.inPos = reg14;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 8, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setLiquid__impl@21840
        var result = this.setLiquid__impl(zoneIdx, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 9:
        zoneIdx = null;
        var sup = null;
        // getInt@5133
        zoneIdx = __ctx.getInt();
        reg14++;
        __ctx.inPos = reg14;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 9, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // setSupplement__impl@21841
        result = this.setSupplement__impl(zoneIdx, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 10:
        zoneIdx = null;
        sup = null;
        // getInt@5133
        zoneIdx = __ctx.getInt();
        reg14++;
        __ctx.inPos = reg14;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 10, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // removeSupplement__impl@21842
        result = this.removeSupplement__impl(zoneIdx, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 11:
        zoneIdx = null;
        var row = null;
        var col = null;
        var seed = null;
        // getInt@5133
        zoneIdx = __ctx.getInt();
        // getInt@5133
        row = __ctx.getInt();
        // getInt@5133
        col = __ctx.getInt();
        reg22++;
        __ctx.inPos = reg22;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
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
            // networkAllow@5488
          }
        }
        if (!this.networkAllow(1, 11, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // plantSeed__impl@21843
        result = plantSeed__impl(this, zoneIdx, row, col, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 12:
        zoneIdx = null;
        row = null;
        col = null;
        // getInt@5133
        zoneIdx = __ctx.getInt();
        // getInt@5133
        row = __ctx.getInt();
        // getInt@5133
        col = __ctx.getInt();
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
        if (!this.networkAllow(1, 12, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // unrootPlant__impl@21844
        result = this.unrootPlant__impl(zoneIdx, row, col);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 13:
        zoneIdx = null;
        row = null;
        col = null;
        // getInt@5133
        zoneIdx = __ctx.getInt();
        // getInt@5133
        row = __ctx.getInt();
        // getInt@5133
        col = __ctx.getInt();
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
        if (!this.networkAllow(1, 13, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // gatherPlant__impl@21845
        result = this.gatherPlant__impl(zoneIdx, row, col);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 14:
        zoneIdx = null;
        row = null;
        col = null;
        var kind = null;
        // getInt@5133
        zoneIdx = __ctx.getInt();
        // getInt@5133
        row = __ctx.getInt();
        // getInt@5133
        col = __ctx.getInt();
        // getString@5142
        v0 = __ctx.getString();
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
        if (!this.networkAllow(1, 14, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminSetPlant__impl@21846
        result = adminSetPlant__impl(this, zoneIdx, row, col, v0);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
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
    alloc_array([missing expr], 2)[1] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = [unknown enum variant];
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    alloc_array([missing expr], 4)[3] = PStruct("st.ItemBase");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = [unknown enum variant];
    alloc_array([missing expr], 4)[1] = [unknown enum variant];
    alloc_array([missing expr], 4)[2] = [unknown enum variant];
    alloc_array([missing expr], 4)[3] = [unknown enum variant];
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
        return "tempSetting";
        return "tempReal";
        return "defaultTempSetting";
        return "lastTempUpdateTime";
        return "lightSetting";
        return "lightReal";
        return "defaultLightSetting";
        return "lastLightUpdateTime";
        return "storage";
        return "zones";
        return "setTemperature";
        return "setLight";
        return "setLiquid";
        return "setSupplement";
        return "removeSupplement";
        return "plantSeed";
        return "unrootPlant";
        return "gatherPlant";
        return "adminSetPlant";
    }
  }
}

class ent.b.SupplementsStorage extends st.Storage {
  static var __clid: Int;

  static function __constructor__(farm: ent.b.SupplementsStorage, _: ent.b.Farm) {
    if (farm == null) {
    } else {
      if (farm. == null) {
        farm. = farm;
      }
    }
    // __constructor__@7191
    __constructor__(this, [unknown enum variant], farm);
    // getClass@15771
    if (getClass(this) == ent.b.$SupplementsStorage) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function storableCount(_: st.ItemBase): Int {
    // hasTag@6651
    if (!i.hasTag("FarmSupplement")) {
      return 0;
    }
    var capacityPerItem = $Const.FarmZoneStorageCapacityPerSupplement;
    if (capacityPerItem == 0) {
      return 0;
    }
    // getWeight@21680
    var weight = getWeight(this.content, i);
    // get_storage@6660
    return capacityPerItem - weight / i.get_storage();
  }

  function getCLID(): Int {
    return ent.b.$SupplementsStorage.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@7167
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@7168
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@7169
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@7156
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

class ent.b.$PlotZone extends hl.Class {
  var PLOT_ROW_COUNT: Int;
  var PLOT_COL_COUNT: Int;
  var __clid: Int;

  dynamic function __constructor__(_: ent.b.Farm) {
    this.uniqueEffects = new haxe.ds.IntMap@344();
    // __constructor__@5334
    __constructor__(this, farm);
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@22334
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_plots@21963
    var i = 0;
    while (ent.b.$PlotZone.PLOT_ROW_COUNT * ent.b.$PlotZone.PLOT_COL_COUNT > i) {
      i++;
      if (new hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984@14246(0, 0, 0, [missing expr], 0, 0, 0, 0) != null) {
        if (this.plots == null) {
        }
        if (this.plots. == null) {
        }
      }
      // push@64
      if (this.plots.obj != null) {
      }
    }
    // getClass@15771
    if (getClass(this) == ent.b.$PlotZone) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.b.PlotZone) {
    var v = __this.liquid;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    }
    if (__this.supplements == null) {
    }
    if (__this.supplements.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.supplements.array.length + 1);
      while (__this.supplements.array.length > 0) {
        if (__this.supplements.array.length <= 0) {
        }
        0++;
        if (__this.supplements.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        __this.supplements.array.array[0].serialize(__ctx);
      }
    }
    if (__this.plots == null) {
    }
    if (__this.plots.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.plots.array.length + 1);
      while (__this.plots.array.length > 0) {
        if (__this.plots.array.length <= 0) {
        }
        0++;
        if (__this.plots.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // addInt@5121
        __ctx.addInt(0 + 1);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].duration);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].durationExtra);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].durationFruit);
        // addInt64@5123
        __ctx.addInt64(__this.plots.array.array[0].plant);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].progress);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].progressDeath);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].progressExtra);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].progressFruit);
      }
    }
    v = __this.consumedLiquid;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.item != null) {
        fbits = fbits || 1;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      if (fbits && 1 != 0) {
        v = v.item;
        if (v == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
      }
      // addFloat@5124
      __ctx.addFloat(v.progress);
    }
    if (__this.consumedSupplements == null) {
    }
    if (__this.consumedSupplements.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.consumedSupplements.array.length + 1);
      while (__this.consumedSupplements.array.length > 0) {
        if (__this.consumedSupplements.array.length <= 0) {
        }
        0++;
        if (__this.consumedSupplements.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (__this.consumedSupplements.array.array[0].item != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 + 1);
        if (0 || 1 && 1 != 0) {
          if (__this.consumedSupplements.array.array[0].item == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
        }
        // addFloat@5124
        __ctx.addFloat(__this.consumedSupplements.array.array[0].progress);
      }
    }
    if (__this.lastSupplementsUpdateTimes == null) {
    }
    if (__this.lastSupplementsUpdateTimes.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.lastSupplementsUpdateTimes.array.length + 1);
      while (__this.lastSupplementsUpdateTimes.array.length > 0) {
        if (__this.lastSupplementsUpdateTimes.array.length <= 0) {
        }
        0++;
        // addFloat@5124
        __ctx.addFloat(__this.lastSupplementsUpdateTimes.array.bytes[0 << 3]);
      }
    }
  }

  dynamic function doUnserialize(__this: ent.b.PlotZone) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
      null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@6700
      doUnserialize(__ctx);
    };
    // set_liquid@21957
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        reg16++;
        __ctx.inPos = reg16;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@6700
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_supplements@21960
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          e0 = null;
        }
        __ctx.getInt()--;
        // getInt@5133
        // getInt@5133
        // getInt@5133
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        // getInt@5133
        // getInt@5133
        // getInt@5133
        // getInt@5133
        e0 = new hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984@14246(__ctx.getInt(), __ctx.getInt(), __ctx.getInt(), __ctx.input.getInt64(__ctx.inPos), __ctx.getInt(), __ctx.getInt(), __ctx.getInt(), __ctx.getInt());
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
          }
          e0 = new hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984@14246(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_plots@21963
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      // set_consumedLiquid@21966
    } else {
      fbits--;
      var item_ = null;
      if (fbits && 1 != 0) {
        reg9++;
        __ctx.inPos = reg9;
        // get@351
        var v1 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        item_ = v1;
      }
      // getFloat@358
      var progress_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // set_consumedLiquid@21966
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          e0 = null;
        }
        __ctx.getInt()--;
        if (__ctx.getInt() && 1 != 0) {
          reg21++;
          __ctx.inPos = reg21;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
        }
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        e0 = new hxbit.ObjProxy_Oitem_st_Item_progress_Float@4528(doUnserialize(__ctx), __ctx.input.getFloat(__ctx.inPos));
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@21983
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_consumedSupplements@21969
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocF64@57
      while (__ctx.getInt() > 0) {
        reg14++;
        // getFloat@358
        e0 = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        if (allocF64(alloc_bytes(0), 0).length <= 0) {
          // __expand@196
          allocF64(alloc_bytes(0), 0).__expand(0);
        }
        allocF64(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocF64(alloc_bytes(0), 0) == null) {
    }
    // set_lastSupplementsUpdateTimes@21972
  }
}

class ent.b.PlotZone extends st.State {
  var liquid: st.ItemBase;
  var supplements: hxbit.ArrayProxyData;
  var plots: hxbit.ArrayProxyData;
  var consumedLiquid: hxbit.ObjProxy_Oitem_st_Item_progress_Float;
  var consumedSupplements: hxbit.ArrayProxyData;
  var lastSupplementsUpdateTimes: hxbit.ArrayProxyData;
  var uniqueEffects: haxe.ds.IntMap;
  static var PLOT_ROW_COUNT: Int;
  static var PLOT_COL_COUNT: Int;
  static var __clid: Int;

  static function __constructor__(farm: ent.b.PlotZone, _: ent.b.Farm) {
    this.uniqueEffects = new haxe.ds.IntMap@344();
    // __constructor__@5334
    __constructor__(this, farm);
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@22334
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_plots@21963
    var i = 0;
    while (ent.b.$PlotZone.PLOT_ROW_COUNT * ent.b.$PlotZone.PLOT_COL_COUNT > i) {
      i++;
      if (new hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984@14246(0, 0, 0, [missing expr], 0, 0, 0, 0) != null) {
        if (this.plots == null) {
        }
        if (this.plots. == null) {
        }
      }
      // push@64
      if (this.plots.obj != null) {
      }
    }
    // getClass@15771
    if (getClass(this) == ent.b.$PlotZone) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.b.PlotZone) {
    var v = __this.liquid;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    }
    if (__this.supplements == null) {
    }
    if (__this.supplements.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.supplements.array.length + 1);
      while (__this.supplements.array.length > 0) {
        if (__this.supplements.array.length <= 0) {
        }
        0++;
        if (__this.supplements.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        __this.supplements.array.array[0].serialize(__ctx);
      }
    }
    if (__this.plots == null) {
    }
    if (__this.plots.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.plots.array.length + 1);
      while (__this.plots.array.length > 0) {
        if (__this.plots.array.length <= 0) {
        }
        0++;
        if (__this.plots.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // addInt@5121
        __ctx.addInt(0 + 1);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].duration);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].durationExtra);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].durationFruit);
        // addInt64@5123
        __ctx.addInt64(__this.plots.array.array[0].plant);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].progress);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].progressDeath);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].progressExtra);
        // addInt@5121
        __ctx.addInt(__this.plots.array.array[0].progressFruit);
      }
    }
    v = __this.consumedLiquid;
    if (v == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      var fbits = 0;
      if (v.item != null) {
        fbits = fbits || 1;
      }
      // addInt@5121
      __ctx.addInt(fbits + 1);
      if (fbits && 1 != 0) {
        v = v.item;
        if (v == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
      }
      // addFloat@5124
      __ctx.addFloat(v.progress);
    }
    if (__this.consumedSupplements == null) {
    }
    if (__this.consumedSupplements.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.consumedSupplements.array.length + 1);
      while (__this.consumedSupplements.array.length > 0) {
        if (__this.consumedSupplements.array.length <= 0) {
        }
        0++;
        if (__this.consumedSupplements.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        if (__this.consumedSupplements.array.array[0].item != null) {
        }
        // addInt@5121
        __ctx.addInt(0 || 1 + 1);
        if (0 || 1 && 1 != 0) {
          if (__this.consumedSupplements.array.array[0].item == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
        }
        // addFloat@5124
        __ctx.addFloat(__this.consumedSupplements.array.array[0].progress);
      }
    }
    if (__this.lastSupplementsUpdateTimes == null) {
    }
    if (__this.lastSupplementsUpdateTimes.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.lastSupplementsUpdateTimes.array.length + 1);
      while (__this.lastSupplementsUpdateTimes.array.length > 0) {
        if (__this.lastSupplementsUpdateTimes.array.length <= 0) {
        }
        0++;
        // addFloat@5124
        __ctx.addFloat(__this.lastSupplementsUpdateTimes.array.bytes[0 << 3]);
      }
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.b.PlotZone) {
    reg5++;
    __ctx.inPos = reg5;
    // get@351
    var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
      null;
    } else {
      __ctx.inPos--;
      __ctx.inPos = __ctx.inPos;
      // doUnserialize@6700
      doUnserialize(__ctx);
    };
    // set_liquid@21957
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        reg16++;
        __ctx.inPos = reg16;
        // get@351
        if (__ctx.input.get(__ctx.inPos) == 0) {
          var e0 = null;
        }
        __ctx.inPos--;
        __ctx.inPos = __ctx.inPos;
        // doUnserialize@6700
        e0 = doUnserialize(__ctx);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_supplements@21960
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          e0 = null;
        }
        __ctx.getInt()--;
        // getInt@5133
        // getInt@5133
        // getInt@5133
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        // getInt@5133
        // getInt@5133
        // getInt@5133
        // getInt@5133
        e0 = new hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984@14246(__ctx.getInt(), __ctx.getInt(), __ctx.getInt(), __ctx.input.getInt64(__ctx.inPos), __ctx.getInt(), __ctx.getInt(), __ctx.getInt(), __ctx.getInt());
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
          }
          e0 = new hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984@14246(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_plots@21963
    // getInt@5133
    var fbits = __ctx.getInt();
    if (fbits == 0) {
      // set_consumedLiquid@21966
    } else {
      fbits--;
      var item_ = null;
      if (fbits && 1 != 0) {
        reg9++;
        __ctx.inPos = reg9;
        // get@351
        var v1 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        item_ = v1;
      }
      // getFloat@358
      var progress_ = __ctx.input.getFloat(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 4;
      // set_consumedLiquid@21966
    }
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg14++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          e0 = null;
        }
        __ctx.getInt()--;
        if (__ctx.getInt() && 1 != 0) {
          reg21++;
          __ctx.inPos = reg21;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
        }
        // getFloat@358
        __ctx.inPos = __ctx.inPos + 4;
        e0 = new hxbit.ObjProxy_Oitem_st_Item_progress_Float@4528(doUnserialize(__ctx), __ctx.input.getFloat(__ctx.inPos));
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@21983
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_consumedSupplements@21969
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_bytes@14396
      // allocF64@57
      while (__ctx.getInt() > 0) {
        reg14++;
        // getFloat@358
        e0 = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        if (allocF64(alloc_bytes(0), 0).length <= 0) {
          // __expand@196
          allocF64(alloc_bytes(0), 0).__expand(0);
        }
        allocF64(alloc_bytes(0), 0).bytes[0 << 3] = e0;
      }
    }
    if (allocF64(alloc_bytes(0), 0) == null) {
    }
    // set_lastSupplementsUpdateTimes@21972
  }

  function get_farm(): ent.b.Farm {
    return this.parentState;
  }

  function init() {
    // init@5065
    reg1.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (reg1.supplements == null) {
      }
      while (reg1.supplements.array.length > 0) {
        reg8++;
        if (reg1.supplements.array.length <= 0) {
        }
        // refreshSupplementUpdateTime@21937
        this.refreshSupplementUpdateTime(reg1.supplements.array.array[0]);
      }
    }
  }

  function getRowCol(_: Int): other {
    return {col: idx % ent.b.$PlotZone.PLOT_COL_COUNT, row: idx / ent.b.$PlotZone.PLOT_COL_COUNT};
  }

  function toIndex(col: Int, _: Int): Int {
    return row * ent.b.$PlotZone.PLOT_COL_COUNT + col;
  }

  function isActive(_: hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984): Bool {
    // get@2273
    if (get(plot.plant).props.flags && 1 << 0 == 0) {
    }
    return false;
  }

  function getPlot(col: Int, _: Int): hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984 {
    if (0 <= row) {
      if (ent.b.$PlotZone.PLOT_ROW_COUNT > row) {
        if (0 <= col) {
        }
      }
    }
    if (ent.b.$PlotZone.PLOT_COL_COUNT <= col) {
      return null;
    }
    if (this.plots.array.length <= row * ent.b.$PlotZone.PLOT_COL_COUNT + col) {
    }
    return this.plots.array.array[row * ent.b.$PlotZone.PLOT_COL_COUNT + col];
  }

  function getNeighbors(col: Int, _: Int): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var neighbors = <none>(alloc_array([missing expr], 0));
    if (0 <= row - 1) {
      // getPlot@21928
      // push@64
    }
    if (ent.b.$PlotZone.PLOT_ROW_COUNT > row + 1) {
      // getPlot@21928
      // push@64
    }
    if (0 <= col - 1) {
      // getPlot@21928
      // push@64
    }
    if (ent.b.$PlotZone.PLOT_COL_COUNT > col + 1) {
      // getPlot@21928
      // push@64
    }
    return neighbors;
  }

  function getLight(col: Int, _: Int): Int {
    // hasUniqueEffect@21947
    if (this.hasUniqueEffect("FarmPlantSetLightToUV", row, col)) {
      return 0;
    }
    return this.parentState.lightReal;
  }

  function countActivePlots(): Int {
    var count = 0;
    if (this.plots == null) {
    }
    while (this.plots.array.length > 0) {
      reg6++;
      if (this.plots.array.length <= 0) {
        var p = null;
      }
      p = this.plots.array.array[0];
      // get@2273
      if (get(p.plant).props.flags && 1 << 0 == 0) {
        count++;
      }
    }
    return count;
  }

  function hasSupplement(_: st.ItemBase): Bool {
    if (this.supplements == null) {
    }
    while (this.supplements.array.length > 0) {
      reg6++;
      if (this.supplements.array.length <= 0) {
        var i = null;
      }
      i = this.supplements.array.array[0];
      if (i.inf(sup)) {
        return true;
      }
    }
    return false;
  }

  function updateConsumption(_: Float) {
    // countActivePlots@21931
    var count = this.countActivePlots();
    if (count == 0) {
      // set_consumedLiquid@21966
      if (this.consumedSupplements == null) {
      }
      // resize@83
      this.consumedSupplements.array.resize(0);
      // mark@21203
      mark(this.consumedSupplements);
      return;
    }
    var progressLiquidARatio = 0;
    var progressLiquidMRatio = 1;
    var progressSupplementsARatio = 0;
    var progressSupplementsMRatio = 1;
    if (this.plots == null) {
    }
    while (this.plots.array.length > 0) {
      if (this.plots.array.length <= 0) {
        var p = null;
      }
      p = this.plots.array.array[0];
      var i = 0;
      i++;
      // get@2273
      if (get(p.plant).props.flags && 1 << 0 != 0) {
        continue;
      }
      // get@2273
      var plant = get(p.plant);
      var pos.row = i / ent.b.$PlotZone.PLOT_COL_COUNT;
      var pos.col = i % ent.b.$PlotZone.PLOT_COL_COUNT;
      // getNeighbors@21929
      while (this.getNeighbors(pos.row, pos.col).length > 0) {
        if (this.getNeighbors(pos.row, pos.col).length <= 0) {
          var n = null;
        }
        n = this.getNeighbors(pos.row, pos.col).array[0];
        0++;
        // get@2273
        var neighbor = get(n.plant);
        if (neighbor.adjacency.length == 0) {
          continue;
        }
        while (neighbor.adjacency.length > 0) {
          reg31++;
          if (neighbor.adjacency.length <= 0) {
            var adj = null;
          }
          adj = neighbor.adjacency.array[0];
          if (adj.target != null) {
            if (adj.target != plant.id) {
              continue;
            }
          }
          // hasUniqueEffect@21947
          if (this.hasUniqueEffect(adj.attr, pos.row, pos.col)) {
            continue;
          }
          if (adj.once) {
            // pushUniqueEffect@21946
            pushUniqueEffect(this, adj.attr, adj.value, pos.row, pos.col);
          }
          if (adj.attr != null) {
            if (adj.attr.length == 26) {
              // string_compare@2484
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantLiquidConsumption", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 30) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantLiquidConsumptionMult", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 30) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantSupplementConsumption", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 34) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantSupplementConsumptionMult", adj.attr.length) != 0) {
            progressLiquidARatio = progressLiquidARatio + adj.value;
            progressLiquidMRatio = progressLiquidMRatio * adj.value;
            progressSupplementsARatio = progressSupplementsARatio + adj.value;
          }
          progressSupplementsMRatio = progressSupplementsMRatio * adj.value;
        }
      }
      // getEnrichmentValue@21944
      progressLiquidARatio = progressLiquidARatio + getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantLiquidConsumption", false);
      // getEnrichmentValue@21944
      progressLiquidMRatio = progressLiquidMRatio * getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantLiquidConsumptionMult", true);
      // getEnrichmentValue@21944
      progressSupplementsARatio = progressSupplementsARatio + getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantSupplementConsumption", false);
      // getEnrichmentValue@21944
      progressSupplementsMRatio = progressSupplementsMRatio * getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantSupplementConsumptionMult", true);
    }
    if (this.liquid != null) {
      if (this.consumedLiquid != null) {
      }
      if (this.consumedLiquid.progress != this.consumedLiquid.progress + 1 + progressLiquidARatio * progressLiquidMRatio * dt) {
        if (this.consumedLiquid.obj != null) {
        }
      }
      this.consumedLiquid.progress = this.consumedLiquid.progress + 1 + progressLiquidARatio * progressLiquidMRatio * dt;
      var max = $Const.FarmZoneLiquidConsumption;
      // consumeLiquid@21934
      this.consumeLiquid();
    }
    if (this.supplements.array.length != 0) {
      if (this.supplements == null) {
      }
      while (this.supplements.array.length > 0) {
        reg5++;
        if (this.supplements.array.length <= 0) {
          var s = null;
        }
        s = this.supplements.array.array[0];
        // findConsumedSupplement@21936
        var cur = this.findConsumedSupplement(s);
        if (cur == null) {
          continue;
        }
        if (cur.progress != cur.progress + 1 + progressSupplementsARatio * progressSupplementsMRatio * dt) {
          if (cur.obj != null) {
          }
        }
        cur.progress = cur.progress + 1 + progressSupplementsARatio * progressSupplementsMRatio * dt;
        max = $Const.FarmZoneSupplementsConsumption;
        // consumeSupplement@21935
        this.consumeSupplement(s);
      }
    }
  }

  function consumeLiquid() {
    if (this.liquid == null) {
      return;
    }
    // check@14
    if (ent.$SpaceBase.check(this.parentState.parentState)) {
    }
    // getKind@6667
    // getAvailableFluidQuantity@17183
    var available = null.getAvailableFluidQuantity(this.liquid.getKind());
    if (available > 0) {
      // check@14
      if (ent.$SpaceBase.check(this.parentState.parentState)) {
      }
      // getKind@6667
      // consumeFluid@17181
      if (this.consumedLiquid == null) {
        // set_consumedLiquid@21966
      } else {
        if (this.consumedLiquid.progress != this.consumedLiquid.progress - $Const.FarmZoneLiquidConsumption) {
          if (this.consumedLiquid.obj != null) {
          }
        }
        this.consumedLiquid.progress = this.consumedLiquid.progress - $Const.FarmZoneLiquidConsumption;
      }
    } else {
      // set_consumedLiquid@21966
    }
  }

  function consumeSupplement(_: st.ItemBase) {
    // hasSupplement@21932
    if (!this.hasSupplement(sup)) {
      return;
    }
    // findConsumedSupplement@21936
    var cur = this.findConsumedSupplement(sup);
    // tryConsume@7146
    if (this.parentState.storage.tryConsume(sup, 1)) {
      if (cur == null) {
        if (new hxbit.ObjProxy_Oitem_st_Item_progress_Float@4528(sup, 0) != null) {
          if (this.consumedSupplements == null) {
          } else {
            if (this.consumedSupplements. == null) {
              this.consumedSupplements. = this.consumedSupplements;
            }
          }
          // bindHost@21983
          new hxbit.ObjProxy_Oitem_st_Item_progress_Float@4528(sup, 0).bindHost(this.consumedSupplements, 0);
        }
        // push@64
        if (this.consumedSupplements.obj != null) {
        }
        // refreshSupplementUpdateTime@21937
        this.refreshSupplementUpdateTime(sup);
      } else {
        if (cur.progress != cur.progress - $Const.FarmZoneSupplementsConsumption) {
          if (cur.obj != null) {
          }
        }
        cur.progress = cur.progress - $Const.FarmZoneSupplementsConsumption;
      }
    } else {
      if (cur != null) {
        // remove@74
        if (this.consumedSupplements.array.remove(cur)) {
          if (cur != null) {
            // unbindHost@21984
            cur.unbindHost();
          }
          if (this.consumedSupplements.obj != null) {
          }
        }
        // refreshSupplementUpdateTime@21937
        this.refreshSupplementUpdateTime(sup);
      }
    }
  }

  function findConsumedSupplement(_: st.ItemBase): hxbit.ObjProxy_Oitem_st_Item_progress_Float {
    if (this.consumedSupplements == null) {
    }
    while (this.consumedSupplements.array.length > 0) {
      reg6++;
      if (this.consumedSupplements.array.length <= 0) {
        var s = null;
      }
      s = this.consumedSupplements.array.array[0];
      if (s.item.inf(sup)) {
        return s;
      }
    }
    return null;
  }

  function refreshSupplementUpdateTime(_: st.ItemBase) {
    if (this.supplements == null) {
    }
    while (this.supplements.array.length > 0) {
      if (this.supplements.array.length <= 0) {
        var s = null;
      }
      s = this.supplements.array.array[0];
      var i = 0;
      i++;
      if (s.inf(sup)) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        }
        // thrown@23
        throw thrown("Can't access server on client")
        if (this.lastSupplementsUpdateTimes.array.length <= i) {
          // __expand@196
          this.lastSupplementsUpdateTimes.array.__expand(i);
        }
        this.lastSupplementsUpdateTimes.array.bytes[i << 3] = get_value(st.$State.CURRENT_MODE).0.state.time;
        if (this.lastSupplementsUpdateTimes.obj != null) {
        }
        return;
      }
    }
  }

  function getSupplementUpdateTime(_: st.ItemBase): other {
    if (this.supplements == null) {
    }
    while (this.supplements.array.length > 0) {
      if (this.supplements.array.length <= 0) {
        var s = null;
      }
      s = this.supplements.array.array[0];
      var i = 0;
      i++;
      if (s.inf(sup)) {
        if (this.lastSupplementsUpdateTimes.array.length <= i) {
        }
        return this.lastSupplementsUpdateTimes.array.bytes[i << 3];
      }
    }
    return null;
  }

  function updatePlots(_: Float) {
    // clear@2588
    this.uniqueEffects.clear();
    if (this.plots == null) {
    }
    while (this.plots.array.length > 0) {
      if (this.plots.array.length <= 0) {
      }
      var i = 0;
      i++;
      var p = this.plots.array.array[0];
      // get@2273
      if (get(p.plant).props.flags && 1 << 0 != 0) {
        continue;
      }
      // get@2273
      var plant = get(p.plant);
      var pos.row = i / ent.b.$PlotZone.PLOT_COL_COUNT;
      var pos.col = i % ent.b.$PlotZone.PLOT_COL_COUNT;
      var progressARatio = 0;
      var progressMRatio = 1;
      var progressFruitARatio = 0;
      var progressFruitMRatio = 1;
      var progressExtraARatio = 0;
      var progressExtraMRatio = 1;
      var progressDeathMRatio = 1;
      var progressAllARatio = 0;
      // getNeighbors@21929
      while (this.getNeighbors(pos.row, pos.col).length > 0) {
        if (this.getNeighbors(pos.row, pos.col).length <= 0) {
          var n = null;
        }
        n = this.getNeighbors(pos.row, pos.col).array[0];
        0++;
        // get@2273
        var neighbor = get(n.plant);
        if (neighbor.adjacency.length == 0) {
          continue;
        }
        while (neighbor.adjacency.length > 0) {
          reg34++;
          if (neighbor.adjacency.length <= 0) {
            var adj = null;
          }
          adj = neighbor.adjacency.array[0];
          if (adj.target != null) {
            if (adj.target != plant.id) {
              continue;
            }
          }
          // hasUniqueEffect@21947
          if (this.hasUniqueEffect(adj.attr, pos.row, pos.col)) {
            continue;
          }
          if (adj.once) {
            // pushUniqueEffect@21946
            pushUniqueEffect(this, adj.attr, adj.value, pos.row, pos.col);
          }
          if (adj.attr != null) {
            if (adj.attr.length == 17) {
              // string_compare@2484
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantAllSpeed", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 19) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantDeathSpeed", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 21) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantDissolveDead", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 29) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantExtraProductionSpeed", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 33) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantExtraProductionSpeedMult", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 29) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantFruitProductionSpeed", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 33) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantFruitProductionSpeedMult", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 20) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantGrowthSpeed", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 24) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantGrowthSpeedMult", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 23) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantSeedDeathSpeed", adj.attr.length) != 0) {
            if (adj.attr != null) {
              if (adj.attr.length == 27) {
                // string_compare@2484
              }
            }
          }
          if (string_compare(adj.attr.bytes, "FarmPlantSeedGerminateSpeed", adj.attr.length) != 0) {
            progressAllARatio = progressAllARatio + adj.value;
            progressDeathMRatio = progressDeathMRatio * adj.value;
            if (plant.props.flags && 1 << 1 != 0) {
              // get@532
              // toInt@812
              if (p.obj != null) {
              }
              p.plant = toInt($Data.farm.byId.get("EmptyPlot").guid);
            }
            progressExtraARatio = progressExtraARatio + adj.value;
            progressExtraMRatio = progressExtraMRatio * adj.value;
            progressFruitARatio = progressFruitARatio + adj.value;
            progressFruitMRatio = progressFruitMRatio * adj.value;
            progressARatio = progressARatio + adj.value;
            progressMRatio = progressMRatio * adj.value;
            if (plant.props.flags && 1 << 3 != 0) {
              progressDeathMRatio = progressDeathMRatio * adj.value;
            }
          }
          if (plant.props.flags && 1 << 3 != 0) {
            progressARatio = progressARatio + adj.value;
          }
        }
      }
      var allowMissing = 0;
      if (plant.props.flags && 1 << 3 == 0) {
        var notSeed = true;
      }
      notSeed = false;
      if (notSeed) {
        // calcUniqueEffect@21948
        allowMissing = this.calcUniqueEffect("FarmPlantIgnoreMinRequirement", pos.row, pos.col);
      }
      // hasMinRequirement@21942
      var hasReq = hasMinRequirement(this, plant.requires, pos.row, pos.col, allowMissing);
      if (hasReq) {
        // getEnrichmentValue@21944
        progressARatio = progressARatio + getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantGrowthSpeed", false);
        // getEnrichmentValue@21944
        progressMRatio = progressMRatio * getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantGrowthSpeedMult", true);
        // getEnrichmentValue@21944
        progressFruitARatio = progressFruitARatio + getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantFruitProductionSpeed", false);
        // getEnrichmentValue@21944
        progressFruitMRatio = progressFruitMRatio * getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantFruitProductionSpeedMult", true);
        // getEnrichmentValue@21944
        progressExtraARatio = progressExtraARatio + getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantExtraProductionSpeed", false);
        // getEnrichmentValue@21944
        progressExtraMRatio = progressExtraMRatio * getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantExtraProductionSpeedMult", true);
        // getEnrichmentValue@21944
        progressAllARatio = progressAllARatio + getEnrichmentValue(this, plant, pos.row, pos.col, "FarmPlantAllSpeed", false);
        progressDeathMRatio = -1;
      }
      if (hasReq) {
        if (p.progress != p.progress + 1 + progressARatio * progressMRatio * 1 + progressAllARatio * dt) {
          if (p.obj != null) {
          }
        }
        p.progress = p.progress + 1 + progressARatio * progressMRatio * 1 + progressAllARatio * dt;
        if (notSeed) {
          if (p.progressFruit != p.progressFruit + 1 + progressFruitARatio * 1 + progressAllARatio * dt) {
            if (p.obj != null) {
            }
          }
          p.progressFruit = p.progressFruit + 1 + progressFruitARatio * 1 + progressAllARatio * dt;
          if (p.progressExtra != p.progressExtra + 1 + progressExtraARatio * 1 + progressAllARatio * dt) {
            if (p.obj != null) {
            }
          }
          p.progressExtra = p.progressExtra + 1 + progressExtraARatio * 1 + progressAllARatio * dt;
        }
      }
      if (0 > p.progressDeath + progressDeathMRatio * dt) {
      }
      if (p.progressDeath != p.progressDeath + progressDeathMRatio * dt) {
        if (p.obj != null) {
        }
      }
      p.progressDeath = p.progressDeath + progressDeathMRatio * dt;
      // checkProgress@21940
      checkProgress(this, p, plant, pos.row, pos.col);
    }
  }

  function checkProgress(plant: hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984, row: other, col: Int, _: Int) {
    // get_deadVariant@2358
    // toInt@812
    if (plot.obj != null) {
    }
    plot.plant = toInt(get_deadVariant(plant.props).guid);
    if (plot.progress > plot.duration) {
      // pickVariant@21943
      var newPl = this.pickVariant(plant, row, col);
      // applyPlant@21941
      this.applyPlant(plot, newPl);
      if (plant.props.bioTag != null) {
        if (plant.props.bioTag && 1 << 0 != 0) {
        }
      }
      if (null) {
        // getNeighbors@21929
        while (this.getNeighbors(row, col).length > 0) {
          if (this.getNeighbors(row, col).length <= 0) {
            var n = null;
          }
          n = this.getNeighbors(row, col).array[0];
          0++;
          // get@2273
          var neighbor = get(n.plant);
          if (neighbor.id == "EmptyPlot") {
            // applyPlant@21941
            this.applyPlant(n, plant);
          }
          if (neighbor.props.flags && 1 << 3 == 0) {
          }
          if (neighbor.props.flags && 1 << 1 != 0) {
            // applyPlant@21941
            this.applyPlant(n, plant);
          }
        }
      }
    }
  }

  function applyPlant(plant: hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984, _: other) {
    // toInt@812
    if (plot.obj != null) {
    }
    plot.plant = toInt(plant.guid);
    if (plant.props.flags && 1 << 1 == 0) {
      if (plot.progress != 0) {
        if (plot.obj != null) {
        }
      }
      plot.progress = 0;
      if (plot.progressDeath != 0) {
        if (plot.obj != null) {
        }
      }
      plot.progressDeath = 0;
      // calcDuration@21913
      if (plot.duration != calcDuration(plant.duration)) {
        if (plot.obj != null) {
        }
      }
      plot.duration = calcDuration(plant.duration);
    }
    if (plant.props.flags && 1 << 2 == 0) {
      if (plot.progressFruit != 0) {
        if (plot.obj != null) {
        }
      }
      plot.progressFruit = 0;
      if (plot.progressExtra != 0) {
        if (plot.obj != null) {
        }
      }
      plot.progressExtra = 0;
    }
    if (plant.fruit != null) {
    }
    if (null != null) {
      // calcDuration@21913
      if (plot.durationFruit != calcDuration(plant.fruit.duration)) {
        if (plot.obj != null) {
        }
      }
      plot.durationFruit = calcDuration(plant.fruit.duration);
    }
    if (plant.extra != null) {
    }
    if (null != null) {
      // calcDuration@21913
      if (plot.durationExtra != calcDuration(plant.extra.duration)) {
        if (plot.obj != null) {
        }
      }
      plot.durationExtra = calcDuration(plant.extra.duration);
    }
  }

  function hasMinRequirement(row: other, col: Int, allowMissing: Int, _: other): Bool {
    allowMissing = if (allowMissing == null) {
      0;
    } else {
      allowMissing;
    };
    if ($Main.PREFS.farmPlantReq) {
      return true;
    }
    if (this.parentState.enabled) {
      // isPowered@21824
    }
    if (!this.parentState.isPowered()) {
      return false;
    }
    if (req.liquid != null) {
      var any = false;
      while (req.liquid.length > 0) {
        reg14++;
        if (req.liquid.length <= 0) {
          var l = null;
        }
        l = req.liquid.array[0];
        if (this.liquid != null) {
          if (l.item == null) {
          }
          // getCache@17608
        }
        if (null) {
          if (this.consumedLiquid != null) {
            if (l.item == null) {
            }
            // getCache@17608
          }
        }
        if (false) {
          any = true;
          break;
        }
      }
      if (!any) {
        return false;
      }
    }
    var missingCount = 0;
    if (req.supplements != null) {
      while (req.supplements.length > 0) {
        reg15++;
        if (req.supplements.length <= 0) {
          var s = null;
        }
        s = req.supplements.array[0];
        if (s.item == null) {
        }
        // getCache@17608
        // hasSupplement@21932
        if (this.hasSupplement(getCache(s.item))) {
          if (s.item == null) {
          }
          // getCache@17608
          // findConsumedSupplement@21936
          if (this.findConsumedSupplement(getCache(s.item)) == null) {
          }
        }
        if (true) {
          missingCount++;
          break;
        }
      }
    }
    if (req.noSupplements != null) {
      while (req.noSupplements.length > 0) {
        reg15++;
        if (req.noSupplements.length <= 0) {
          s = null;
        }
        s = req.noSupplements.array[0];
        if (s.item == null) {
        }
        // getCache@17608
        // hasSupplement@21932
        if (this.hasSupplement(getCache(s.item))) {
          if (s.item == null) {
          }
          // getCache@17608
          // findConsumedSupplement@21936
          if (this.findConsumedSupplement(getCache(s.item)) != null) {
          }
        }
        if (false) {
          missingCount++;
          break;
        }
      }
    }
    if (req.temperature != null) {
      if (req.temperature && 1 << this.parentState.tempReal == 0) {
        missingCount++;
      }
    }
    if (req.light != null) {
      // hasUniqueEffect@21947
      if (this.hasUniqueEffect("FarmPlantSetLightToUV", row, col)) {
      }
      if (req.light && 1 << this.parentState.lightReal == 0) {
        missingCount++;
      }
    }
    if (req.noNeighborBioTag != null) {
      // getNeighbors@21929
      while (this.getNeighbors(row, col).length > 0) {
        if (this.getNeighbors(row, col).length <= 0) {
          var n = null;
        }
        n = this.getNeighbors(row, col).array[0];
        0++;
        // get@2273
        if (req.noNeighborBioTag && get(n.plant).props.bioTag != 0) {
          missingCount++;
        }
      }
    }
    if (missingCount <= allowMissing) {
    }
    return false;
  }

  function pickVariant(row: other, col: Int, _: Int): other {
    if (plant.props.grownVariants == null) {
      // get_deadVariant@2358
      return get_deadVariant(plant.props);
    }
    // alloc_array@333
    // <none>@334
    var candidates = <none>(alloc_array([missing expr], 0));
    while (plant.props.grownVariants.length > 0) {
      reg13++;
      if (plant.props.grownVariants.length <= 0) {
        var v = null;
      }
      v = plant.props.grownVariants.array[0];
      // calcUniqueEffect@21948
      var allowMissing = this.calcUniqueEffect("FarmPlantIgnoreMinRequirement", row, col);
      // get_plant@2370
      // hasMinRequirement@21942
      if (hasMinRequirement(this, get_plant(v).requires, row, col, allowMissing)) {
        // get_plant@2370
        // push@64
      }
    }
    if (candidates.length == 0) {
      // get_deadVariant@2358
      return get_deadVariant(plant.props);
    }
    if (null == null) {
      // random@386
    } else {
      null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
      null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
    }
    if (candidates.length <= null.seed << 16 + null.seed2 && 1073741823 % candidates.length) {
    }
    return candidates.array[null.seed << 16 + null.seed2 && 1073741823 % candidates.length];
  }

  function getEnrichmentValue(row: other, col: Int, k: Int, isMult: <none>, _: Bool): Float {
    var val = if (isMult) {
      1;
    } else {
      0;
    };
    while (plant.enrichments.length > 0) {
      reg10++;
      if (plant.enrichments.length <= 0) {
        var e = null;
      }
      e = plant.enrichments.array[0];
      // get_cond@2313
      // isEnrichmentConditionValid@21945
      if (!this.isEnrichmentConditionValid(get_cond(e), row, col)) {
        continue;
      }
      while (e.effects.length > 0) {
        reg11++;
        if (e.effects.length <= 0) {
          var ef = null;
        }
        ef = e.effects.array[0];
        if (ef.attr != k) {
          continue;
        }
        if (isMult) {
          val = val * ef.value;
        }
        val = val + ef.value;
      }
    }
    return val;
  }

  function isEnrichmentConditionValid(row: other, col: Int, _: Int): Bool {
    switch (cond.constructorIndex) {
      case 0:
        var l = cond.0;
        // hasUniqueEffect@21947
        if (this.hasUniqueEffect("FarmPlantSetLightToUV", row, col)) {
        }
        if (l && 1 << this.parentState.lightReal == 0) {
          return false;
        }
      case 1:
        var t = cond.0;
        if (t && 1 << this.parentState.tempReal == 0) {
          return false;
        }
      case 2:
        var sup = cond.0;
        while (sup.length > 0) {
          reg5++;
          if (sup.length <= 0) {
            var s = null;
          }
          s = sup.array[0];
          if (s.item == null) {
          }
          // getCache@17608
          // hasSupplement@21932
          if (this.hasSupplement(getCache(s.item))) {
            if (s.item == null) {
            }
            // getCache@17608
            // findConsumedSupplement@21936
            if (this.findConsumedSupplement(getCache(s.item)) == null) {
            }
          }
          if (true) {
            return false;
          }
        }
      case 3:
        t = cond.0;
        // getNeighbors@21929
        while (this.getNeighbors(row, col).length > 0) {
          if (this.getNeighbors(row, col).length <= 0) {
            var n = null;
          }
          n = this.getNeighbors(row, col).array[0];
          0++;
          // get@2273
          if (t && get(n.plant).props.bioTag != 0) {
            return true;
          }
        }
        return false;
    }
    return true;
  }

  function pushUniqueEffect(val: <none>, row: Float, col: Int, _: Int) {
    var key = row * ent.b.$PlotZone.PLOT_COL_COUNT + col;
    // get@2580
    var effects = this.uniqueEffects.get(key);
    if (effects == null) {
      // alloc_array@333
      // <none>@334
      effects = <none>(alloc_array([missing expr], 0));
    }
    // push@64
    // set@2579
    this.uniqueEffects.set(key, effects);
  }

  function hasUniqueEffect(row: <none>, col: other, _: other): Bool {
    if (row != null) {
    }
    if (col != null) {
      // get@2580
      var effects = this.uniqueEffects.get(row * ent.b.$PlotZone.PLOT_COL_COUNT + col);
      if (effects == null) {
        return false;
      }
      while (effects.length > 0) {
        if (effects.length <= 0) {
          var e = null;
        }
        e = effects.array[0];
        0++;
        if (e.kind == k) {
          return true;
        }
      }
    } else {
      if (this.uniqueEffects == null) {
      } else {
        if (this.uniqueEffects. == null) {
          this.uniqueEffects. = this.uniqueEffects;
        }
      }
      while (reg18.keys().hasNext()) {
        var pidx = reg18.keys().next();
        effects = this.uniqueEffects.get(pidx);
        while (effects.length > 0) {
          if (effects.length <= 0) {
            e = null;
          }
          e = effects.array[0];
          0++;
          if (e.kind == k) {
            return true;
          }
        }
      }
    }
    return false;
  }

  function calcUniqueEffect(row: <none>, col: other, _: other): Float {
    var result = 0;
    if (row != null) {
    }
    if (col != null) {
      // get@2580
      var effects = this.uniqueEffects.get(row * ent.b.$PlotZone.PLOT_COL_COUNT + col);
      if (effects != null) {
        while (effects.length > 0) {
          if (effects.length <= 0) {
            var e = null;
          }
          e = effects.array[0];
          0++;
          if (e.kind == k) {
            result = result + e.value;
          }
        }
      }
    } else {
      if (this.uniqueEffects == null) {
      } else {
        if (this.uniqueEffects. == null) {
          this.uniqueEffects. = this.uniqueEffects;
        }
      }
      while (reg20.keys().hasNext()) {
        var pidx = reg20.keys().next();
        effects = this.uniqueEffects.get(pidx);
        while (effects.length > 0) {
          if (effects.length <= 0) {
            e = null;
          }
          e = effects.array[0];
          0++;
          if (e.kind == k) {
            result = result + e.value;
          }
        }
      }
    }
    return result;
  }

  function getCLID(): Int {
    return ent.b.$PlotZone.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@21991
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 8)[0] = {name: "duration", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[1] = {name: "durationExtra", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[2] = {name: "durationFruit", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[3] = {name: "plant", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[4] = {name: "progress", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[5] = {name: "progressDeath", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[6] = {name: "progressExtra", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 8)[7] = {name: "progressFruit", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "item", opt: false, type: PStruct("st.ItemBase")};
    alloc_array([missing expr], 2)[1] = {name: "progress", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "item", opt: false, type: PStruct("st.ItemBase")};
    alloc_array([missing expr], 2)[1] = {name: "progress", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.b.$PlotZone.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.liquid != null) {
      this.liquid.<field19>(mark, from);
    }
    if (this.supplements != null) {
      if (this.supplements == null) {
      }
      while (this.supplements.array.length > 0) {
        reg5++;
        if (this.supplements.array.length <= 0) {
          var __val = null;
        }
        __val = this.supplements.array.array[0];
        if (__val != null) {
          __val.<field19>(mark, from);
        }
      }
    }
    if (this.consumedLiquid != null) {
      if (this.consumedLiquid.item != null) {
        this.consumedLiquid.item.<field19>(mark, from);
      }
    }
    if (this.consumedSupplements != null) {
      if (this.consumedSupplements == null) {
      }
      while (this.consumedSupplements.array.length > 0) {
        reg5++;
        if (this.consumedSupplements.array.length <= 0) {
          __val = null;
        }
        __val = this.consumedSupplements.array.array[0];
        if (__val != null) {
          if (__val.item != null) {
            __val.item.<field19>(mark, from);
          }
        }
      }
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
    if (this.liquid != null) {
      this.liquid.<field20>(mark);
    }
    var __arr = this.supplements;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          var __val = null;
        }
        __val = __arr.array.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          __val.<field20>(mark);
        }
      }
    }
    var __obj = this.consumedLiquid;
    if (__obj != null) {
      if (__obj.item != null) {
        __obj.item.<field20>(mark);
      }
    }
    __arr = this.consumedSupplements;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          if (__val.item != null) {
            __val.item.<field20>(mark);
          }
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_supplements@21960
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@21983
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_consumedSupplements@21969
    // alloc_bytes@14396
    // allocF64@57
    if (allocF64(alloc_bytes(0), 0) == null) {
    }
    // set_lastSupplementsUpdateTimes@21972
    this.uniqueEffects = new haxe.ds.IntMap@344();
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@21992
    doUnserialize(__ctx, this);
  }

  function __net_mark_liquid(_: st.ItemBase): st.ItemBase {
    if (this.liquid != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_liquid(_: st.ItemBase): st.ItemBase {
    if (this.liquid != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.liquid = v;
    return v;
  }

  function get_networkPropLiquid(): Int {
    return 1;
  }

  function __net_mark_supplements(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.supplements != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 2);
      }
    }
    return v;
  }

  function set_supplements(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.supplements != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 2);
      }
    }
    this.supplements = v;
    return v;
  }

  function get_networkPropSupplements(): Int {
    return 2;
  }

  function __net_mark_plots(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.plots != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 3;
      }
    }
    return v;
  }

  function set_plots(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.plots != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 3;
      }
    }
    this.plots = v;
    return v;
  }

  function get_networkPropPlots(): Int {
    return 3;
  }

  function __net_mark_consumedLiquid(_: hxbit.ObjProxy_Oitem_st_Item_progress_Float): hxbit.ObjProxy_Oitem_st_Item_progress_Float {
    if (this.consumedLiquid != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@21983
        v.bindHost(this, 4);
      }
    }
    return v;
  }

  function set_consumedLiquid(_: hxbit.ObjProxy_Oitem_st_Item_progress_Float): hxbit.ObjProxy_Oitem_st_Item_progress_Float {
    if (this.consumedLiquid != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@21983
        v.bindHost(this, 4);
      }
    }
    this.consumedLiquid = v;
    return v;
  }

  function get_networkPropConsumedLiquid(): Int {
    return 4;
  }

  function __net_mark_consumedSupplements(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.consumedSupplements != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 5;
      }
    }
    return v;
  }

  function set_consumedSupplements(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.consumedSupplements != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 5;
      }
    }
    this.consumedSupplements = v;
    return v;
  }

  function get_networkPropConsumedSupplements(): Int {
    return 5;
  }

  function __net_mark_lastSupplementsUpdateTimes(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.lastSupplementsUpdateTimes != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 6);
      }
    }
    return v;
  }

  function set_lastSupplementsUpdateTimes(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.lastSupplementsUpdateTimes != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 6);
      }
    }
    this.lastSupplementsUpdateTimes = v;
    return v;
  }

  function get_networkPropLastSupplementsUpdateTimes(): Int {
    return 6;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5046
        this.networkSetBitCond(b);
      case 1:
        // networkSetBit@5031
        this.networkSetBit(1);
      case 2:
        // networkSetBit@5031
        this.networkSetBit(2);
      case 3:
        // networkSetBit@5031
        this.networkSetBit(3);
      case 4:
        // networkSetBit@5031
        this.networkSetBit(4);
      case 5:
        // networkSetBit@5031
        this.networkSetBit(5);
      case 6:
        // networkSetBit@5031
        this.networkSetBit(6);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      var v = this.liquid;
      if (v == null) {
        // addByte@5118
        ctx.addByte(0);
      }
    }
    if (b1 && 4 != 0) {
      if (this.supplements == null) {
      }
      if (this.supplements.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.supplements.array.length + 1);
        while (this.supplements.array.length > 0) {
          if (this.supplements.array.length <= 0) {
          }
          0++;
          if (this.supplements.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          this.supplements.array.array[0].serialize(ctx);
        }
      }
    }
    if (b1 && 8 != 0) {
      if (this.plots == null) {
      }
      if (this.plots.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.plots.array.length + 1);
        while (this.plots.array.length > 0) {
          if (this.plots.array.length <= 0) {
          }
          0++;
          if (this.plots.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          // addInt@5121
          ctx.addInt(0 + 1);
          // addInt@5121
          ctx.addInt(this.plots.array.array[0].duration);
          // addInt@5121
          ctx.addInt(this.plots.array.array[0].durationExtra);
          // addInt@5121
          ctx.addInt(this.plots.array.array[0].durationFruit);
          // addInt64@5123
          ctx.addInt64(this.plots.array.array[0].plant);
          // addInt@5121
          ctx.addInt(this.plots.array.array[0].progress);
          // addInt@5121
          ctx.addInt(this.plots.array.array[0].progressDeath);
          // addInt@5121
          ctx.addInt(this.plots.array.array[0].progressExtra);
          // addInt@5121
          ctx.addInt(this.plots.array.array[0].progressFruit);
        }
      }
    }
    if (b1 && 16 != 0) {
      v = this.consumedLiquid;
      if (v == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        var fbits = 0;
        if (v.item != null) {
          fbits = fbits || 1;
        }
        // addInt@5121
        ctx.addInt(fbits + 1);
        if (fbits && 1 != 0) {
          v = v.item;
          if (v == null) {
            // addByte@5118
            ctx.addByte(0);
          }
        }
        // addFloat@5124
        ctx.addFloat(v.progress);
      }
    }
    if (b1 && 32 != 0) {
      if (this.consumedSupplements == null) {
      }
      if (this.consumedSupplements.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.consumedSupplements.array.length + 1);
        while (this.consumedSupplements.array.length > 0) {
          if (this.consumedSupplements.array.length <= 0) {
          }
          0++;
          if (this.consumedSupplements.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          if (this.consumedSupplements.array.array[0].item != null) {
          }
          // addInt@5121
          ctx.addInt(0 || 1 + 1);
          if (0 || 1 && 1 != 0) {
            if (this.consumedSupplements.array.array[0].item == null) {
              // addByte@5118
              ctx.addByte(0);
            }
          }
          // addFloat@5124
          ctx.addFloat(this.consumedSupplements.array.array[0].progress);
        }
      }
    }
    if (b1 && 64 != 0) {
      if (this.lastSupplementsUpdateTimes == null) {
      }
      if (this.lastSupplementsUpdateTimes.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.lastSupplementsUpdateTimes.array.length + 1);
        while (this.lastSupplementsUpdateTimes.array.length > 0) {
          if (this.lastSupplementsUpdateTimes.array.length <= 0) {
          }
          0++;
          // addFloat@5124
          ctx.addFloat(this.lastSupplementsUpdateTimes.array.bytes[0 << 3]);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      reg4++;
      ctx.inPos = reg4;
      // get@351
      var v0 = if (ctx.input.get(ctx.inPos) == 0) {
        null;
      } else {
        ctx.inPos--;
        ctx.inPos = ctx.inPos;
        // doUnserialize@6700
        doUnserialize(ctx);
      };
      // set_liquid@21957
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg15++;
          reg17++;
          ctx.inPos = reg17;
          // get@351
          if (ctx.input.get(ctx.inPos) == 0) {
            var e0 = null;
          }
          ctx.inPos--;
          ctx.inPos = ctx.inPos;
          // doUnserialize@6700
          e0 = doUnserialize(ctx);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_supplements@21960
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg15++;
          // getInt@5133
          if (ctx.getInt() == 0) {
            e0 = null;
          }
          ctx.getInt()--;
          // getInt@5133
          // getInt@5133
          // getInt@5133
          // getInt64@362
          ctx.inPos = ctx.inPos + 8;
          // getInt@5133
          // getInt@5133
          // getInt@5133
          // getInt@5133
          e0 = new hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984@14246(ctx.getInt(), ctx.getInt(), ctx.getInt(), ctx.input.getInt64(ctx.inPos), ctx.getInt(), ctx.getInt(), ctx.getInt(), ctx.getInt());
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      } else {
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
            }
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            }
            e0 = new hxbit.ObjProxy_7fafc905719f16215866369cbd8e1984@14246(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_plots@21963
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      // getInt@5133
      var fbits = ctx.getInt();
      if (fbits == 0) {
        // set_consumedLiquid@21966
      } else {
        fbits--;
        var item_ = null;
        if (fbits && 1 != 0) {
          reg10++;
          ctx.inPos = reg10;
          // get@351
          var v1 = if (ctx.input.get(ctx.inPos) == 0) {
            null;
          } else {
            ctx.inPos--;
            ctx.inPos = ctx.inPos;
            // doUnserialize@6700
            doUnserialize(ctx);
          };
          item_ = v1;
        }
        // getFloat@358
        var progress_ = ctx.input.getFloat(ctx.inPos);
        ctx.inPos = ctx.inPos + 4;
        // set_consumedLiquid@21966
      }
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg15++;
          // getInt@5133
          if (ctx.getInt() == 0) {
            e0 = null;
          }
          ctx.getInt()--;
          if (ctx.getInt() && 1 != 0) {
            reg22++;
            ctx.inPos = reg22;
            // get@351
            if (ctx.input.get(ctx.inPos) == 0) {
            }
            ctx.inPos--;
            ctx.inPos = ctx.inPos;
            // doUnserialize@6700
          }
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          e0 = new hxbit.ObjProxy_Oitem_st_Item_progress_Float@4528(doUnserialize(ctx), ctx.input.getFloat(ctx.inPos));
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      } else {
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
            }
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
              new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
            }
            // bindHost@21983
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_consumedSupplements@21969
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 64 != 0) {
      this.__host.isSyncingProperty = 6;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_bytes@14396
        // allocF64@57
        while (ctx.getInt() > 0) {
          reg15++;
          // getFloat@358
          e0 = ctx.input.getFloat(ctx.inPos);
          ctx.inPos = ctx.inPos + 4;
          if (allocF64(alloc_bytes(0), 0).length <= 0) {
            // __expand@196
            allocF64(alloc_bytes(0), 0).__expand(0);
          }
          allocF64(alloc_bytes(0), 0).bytes[0 << 3] = e0;
        }
      }
      if (allocF64(alloc_bytes(0), 0) == null) {
      }
      // set_lastSupplementsUpdateTimes@21972
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 126;
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_supplements@21960
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@21983
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_consumedSupplements@21969
    // alloc_bytes@14396
    // allocF64@57
    if (allocF64(alloc_bytes(0), 0) == null) {
    }
    // set_lastSupplementsUpdateTimes@21972
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (1 > id) {
      // networkGetName@5105
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "liquid";
        return "supplements";
        return "plots";
        return "consumedLiquid";
        return "consumedSupplements";
        return "lastSupplementsUpdateTimes";
    }
  }
}

class ent.b._Farm.$Temperature_Impl_ extends hl.Class {
  var Cold: Int;
  var Temperate: Int;
  var Warm: Int;
  var Hot: Int;

  dynamic function toString(): <none> {
    switch (this) {
      default:
        return "Unknown";
        return "Cold";
        return "Temperate";
        return "Warm";
        return "Hot";
    }
  }
}

class ent.b._Farm.$Light_Impl_ extends hl.Class {
  var UV: Int;
  var Natural: Int;
  var Dark: Int;

  dynamic function toString(): <none> {
    switch (this) {
      default:
        return "Unknown";
        return "UV";
        return "Natural";
        return "Dark";
    }
  }
}

static function <none>(o: h3d.scene.Object): h3d.scene.Mesh {
  // check@14
  var m = if (h3d.scene.$Mesh.check(o)) {
    o;
  } else {
    null;
  };
  if (m != null) {
    if (m.name != null) {
      // startsWith@15800
      if (startsWith(m.name, "waterPolygon_Full")) {
        return m;
      }
    }
  }
  return null;
}

static function <none>(o: h3d.scene.Object): h3d.scene.Object {
  if (o.name != null) {
    // startsWith@15800
    if (startsWith(o.name, "Empty")) {
      return o;
    }
  }
  return null;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
    __ctx(_v);
  }
  return true;
}

