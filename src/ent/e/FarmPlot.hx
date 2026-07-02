// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.e.$FarmPlot extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(parent: <none>, _: ent.Building) {
    // __constructor__@10548
    __constructor__(this, kind, parent);
    // split@7
    var split = kind.split("_");
    if (split.length <= 2) {
    }
    // charAt@2
    // parseInt@389
    this.zoneIdx = parseInt(split.array[2].charAt(4));
    if (split.length <= 3) {
    }
    // substr@8
    // split@7
    var plotStr = split.array[3].substr(-3, null).split("x");
    if (plotStr.length <= 0) {
    }
    // parseInt@389
    this.row = parseInt(plotStr.array[0]);
    if (plotStr.length <= 1) {
    }
    // parseInt@389
    this.col = parseInt(plotStr.array[1]);
    if (this.parentState.zones.array.length <= this.zoneIdx) {
    }
    // getPlot@21928
    // get@2273
    this.plant = get(this.parentState.zones.array.array[this.zoneIdx].getPlot(this.row, this.col).plant);
    // getClass@15771
    if (getClass(this) == ent.e.$FarmPlot) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.e.FarmPlot extends ent.Element {
  var zoneIdx: Int;
  var row: Int;
  var col: Int;
  var plant: other;
  var plantObj: h3d.scene.Object;
  var plantAnim: h3d.anim.Animation;
  var deathFx: gfx.FxHandler;
  var lastDeathProgress: Int;
  var preview: h3d.scene.Object;
  static var __clid: Int;

  static function __constructor__(kind: ent.e.FarmPlot, parent: <none>, _: ent.Building) {
    // __constructor__@10548
    __constructor__(this, kind, parent);
    // split@7
    var split = kind.split("_");
    if (split.length <= 2) {
    }
    // charAt@2
    // parseInt@389
    this.zoneIdx = parseInt(split.array[2].charAt(4));
    if (split.length <= 3) {
    }
    // substr@8
    // split@7
    var plotStr = split.array[3].substr(-3, null).split("x");
    if (plotStr.length <= 0) {
    }
    // parseInt@389
    this.row = parseInt(plotStr.array[0]);
    if (plotStr.length <= 1) {
    }
    // parseInt@389
    this.col = parseInt(plotStr.array[1]);
    if (this.parentState.zones.array.length <= this.zoneIdx) {
    }
    // getPlot@21928
    // get@2273
    this.plant = get(this.parentState.zones.array.array[this.zoneIdx].getPlot(this.row, this.col).plant);
    // getClass@15771
    if (getClass(this) == ent.e.$FarmPlot) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_farm(): ent.b.Farm {
    return this.parentState;
  }

  function get_zone(): ent.b.PlotZone {
    if (this.parentState.zones.array.length <= this.zoneIdx) {
    }
    return this.parentState.zones.array.array[this.zoneIdx];
  }

  function get_plot(): other {
    if (this.parentState.zones.array.length <= this.zoneIdx) {
    }
    // getPlot@21928
    return this.parentState.zones.array.array[this.zoneIdx].getPlot(this.row, this.col);
  }

  function setObject(prefab: h3d.scene.Object, _: hrt.prefab.Object3D) {
    // setObject@9698
    this.setObject(obj, prefab);
    // refreshPlant@28406
    this.refreshPlant();
  }

  function onCdbReload() {
    // onCdbReload@9682
    this.onCdbReload();
    // refreshPlant@28406
    this.refreshPlant();
  }

  function clientRegularUpdate(_: Float) {
    // clientRegularUpdate@5389
    this.clientRegularUpdate(dt);
    if (this.parentState.zones.array.length <= this.zoneIdx) {
    }
    // getPlot@21928
    var plot = this.parentState.zones.array.array[this.zoneIdx].getPlot(this.row, this.col);
    // fromKind@2275
    if (plot.plant != fromKind(this.plant.id)) {
      // refreshPlant@28406
      this.refreshPlant();
    }
    if (this.plant.id == "EmptyPlot") {
      return;
    }
    if (this.plantAnim != null) {
      var ratio = plot.progress / plot.duration;
      this.plantAnim.frameCount(ratio * this.plantAnim.frameCount);
    }
    var progressDeath = plot.progressDeath;
    if (progressDeath != this.lastDeathProgress) {
      if (progressDeath > this.lastDeathProgress) {
      }
      if (this.deathFx == null) {
        // loadCache@11798
        // fromPrefabRes@21634
        new dynobj@10325()["follow"] = this.plantObj;
        new dynobj@10325()["loop"] = true;
        // playFx@5432
        this.deathFx = this.playFx(fromPrefabRes(get_loader().loadCache("prefabs/resources/FarmPlants/PlantDeath.fx", hrt.prefab.$Resource)), new dynobj@10325(), null);
        // setParameter@6019
        this.deathFx.setParameter("death", 0);
      } else {
        if (progressDeath == 0) {
          if (this.deathFx != null) {
            // remove@6022
            this.deathFx.remove(null);
            this.deathFx = null;
          }
        }
      }
      if (this.deathFx != null) {
        // setParameter@6019
        this.deathFx.setParameter("death", progressDeath / $Const.FarmPlantDeathTime * 60 * 60);
      }
      this.lastDeathProgress = progressDeath;
    }
  }

  function getInteractiveCollider(): h3d.col.Collider {
    // locateObject@5393
    var col = this.locateObject("Collide");
    if (col == null) {
      return null;
    }
    var scaleX = col.scaleX;
    var scaleY = col.scaleY;
    var scaleZ = col.scaleZ;
    if (this.plant.props.flags && 1 << 3 == 0) {
    }
    if (this.plant.id == "EmptyPlot") {
      scaleZ = scaleZ / 3;
    } else {
      if (this.plant.props.flags && 1 << 2 == 0) {
        scaleZ = scaleZ / 2;
      }
    }
    new h3d.col.Bounds@672().xMin = -scaleX / 2;
    new h3d.col.Bounds@672().yMin = -scaleY / 2;
    new h3d.col.Bounds@672().zMin = -scaleZ / 2;
    new h3d.col.Bounds@672().xMax = -scaleX / 2 + scaleX;
    new h3d.col.Bounds@672().yMax = -scaleY / 2 + scaleY;
    new h3d.col.Bounds@672().zMax = -scaleZ / 2 + scaleZ;
    return new h3d.col.Bounds@672();
  }

  function getInteraction(): other {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // isUsingSkill@13206
    if (get_value(st.$State.CURRENT_MODE).0.ctrl.isUsingSkill(null, null)) {
      return null;
    }
    if (this.plant.props.flags && 1 << 2 != 0) {
      new dynobj@10325()["action"] = "ActCollect";
      new dynobj@10325()["maxDistance"] = $Const.PersonaResourceCollectDistance;
      new dynobj@10325()["delaySeconds"] = $Const.PersonaResourceCollectTime;
      // getPlantName@28401
      new dynobj@10325()["details"] = this.getPlantName();
      return new dynobj@10325();
    }
    if (this.plant.props.flags && 1 << 1 == 0) {
    }
    if (this.plant.id != "EmptyPlot") {
      new dynobj@10325()["action"] = "ActUnroot";
      new dynobj@10325()["maxDistance"] = $Const.PersonaResourceCollectDistance;
      new dynobj@10325()["delaySeconds"] = $Const.PersonaResourceUnrootTime;
      // getPlantName@28401
      new dynobj@10325()["details"] = this.getPlantName();
      return new dynobj@10325();
    }
    return null;
  }

  function activate() {
    // activate@9705
    this.activate();
    if (this.plant.props.flags && 1 << 2 != 0) {
      // closure : <none>@28414
      // gatherPlant@21897
      gatherPlant(this.parentState, this.zoneIdx, this.row, this.col, this.<none>);
    } else {
      if (this.plant.props.flags && 1 << 1 == 0) {
      }
      if (this.plant.id != "EmptyPlot") {
        // closure : <none>@28415
        // unrootPlant@21896
        unrootPlant(this.parentState, this.zoneIdx, this.row, this.col, this.<none>);
      }
    }
  }

  function getPlantName(): <none> {
    if (this.plant.props.flags && 1 << 3 == 0) {
    }
    if (this.plant.props.flags && 1 << 1 == 0) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // isPlantKnown@11369
    }
    if (true) {
      return this.plant.name;
    }
    if (this.plant.props.flags && 1 << 2 != 0) {
      // findPlantOrigin@21914
      var origin = findPlantOrigin(this.plant.id);
      if (origin != null) {
        // get@532
        return $Data.farm.byId.get(origin).name;
      }
    }
    return $Texts.unknown_object;
  }

  function isDead(): Bool {
    if (this.plant.props.flags && 1 << 1 != 0) {
    }
    return false;
  }

  function isGatherable(): Bool {
    if (this.plant.props.flags && 1 << 2 != 0) {
    }
    return false;
  }

  function isSeed(): Bool {
    if (this.plant.props.flags && 1 << 3 != 0) {
    }
    return false;
  }

  function isEmpty(): Bool {
    if (this.plant.id == "EmptyPlot") {
    }
    return false;
  }

  function refreshPlant() {
    if (this.parentState.zones.array.length <= this.zoneIdx) {
    }
    // getPlot@21928
    // get@2273
    this.plant = get(this.parentState.zones.array.array[this.zoneIdx].getPlot(this.row, this.col).plant);
    if (this.plantObj != null) {
      if (this.plantObj != null) {
        if (this.plantObj.parent != null) {
          // removeChild@3915
          this.plantObj.parent.removeChild(this.plantObj);
        }
      }
      this.plantObj = null;
    }
    if (this.plant.props.model != null) {
      // load@14468
      var asset = load(this.plant.props.model);
      // toPrefab@11790
      var prefab = asset.toPrefab().reloadedVersion();
      // createObjectFromModel@11780
      this.plantObj = createObjectFromModel(asset);
      this.plantObj.name = this.plant.id;
      // rotate@3947
      rotate(this.plantObj, 0, 0, random() * 6.283185307179586, null);
      // addChild@3909
      this.obj.addChild(this.plantObj);
      // get@4782
      var model = prefab.get(hrt.prefab.$Model, null);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // load@14468
      // toModel@11784
      // loadAnimation@13677
      var anim = get_value(st.$State.CURRENT_MODE).0.cache.loadAnimation(load(model.source).toModel(), null, null);
      if (anim != null) {
        anim.loop = false;
        anim.pause = true;
        this.plantAnim = this.plantObj.flags(anim);
      } else {
        this.plantAnim = null;
      }
    }
    if (this.deathFx != null) {
      // remove@6022
      this.deathFx.remove(null);
    }
    this.deathFx = null;
    this.lastDeathProgress = 0;
    // initInteractive@5395
    this.initInteractive();
  }

  function plantSeed(_: st.ItemBase) {
    // closure : <none>@28416
    // plantSeed@21895
    plantSeed(this.parentState, this.zoneIdx, this.row, this.col, seed, this.<none>);
  }

  function togglePreview(seed: Bool, _: st.ItemBase) {
    if (active) {
      if (this.preview != null) {
        if (this.preview != null) {
          if (this.preview.parent != null) {
            // removeChild@3915
            this.preview.parent.removeChild(this.preview);
          }
        }
        this.preview = null;
      }
      // getKind@6667
      // toPlant@21912
      var plant = toPlant(seed.getKind());
      if (plant == null) {
        return;
      }
      // load@14468
      var model = load(plant.props.model);
      // createObjectFromModel@11780
      this.preview = createObjectFromModel(model);
      // addChild@3909
      this.obj.addChild(this.preview);
      // loadCache@11798
      // fromPrefabRes@21634
      new dynobj@10325()["follow"] = this.preview;
      new dynobj@10325()["loop"] = true;
      // playFx@5432
    } else {
      if (this.preview != null) {
        if (this.preview != null) {
          if (this.preview.parent != null) {
            // removeChild@3915
            this.preview.parent.removeChild(this.preview);
          }
        }
        this.preview = null;
      }
    }
  }

  function getCLID(): Int {
    return ent.e.$FarmPlot.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@9771
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@9772
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@9773
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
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
}

static function <none>(b: ent.e.FarmPlot, _: Bool) {
  if (reg1) {
    // refreshPlant@28406
    b.refreshPlant();
  }
}

static function <none>(b: ent.e.FarmPlot, _: Bool) {
  if (reg1) {
    // refreshPlant@28406
    b.refreshPlant();
  }
}

static function <none>(b: ent.e.FarmPlot, _: Bool) {
  if (reg1) {
    // refreshPlant@28406
    b.refreshPlant();
  }
}

