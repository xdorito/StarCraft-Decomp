// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.b.$PathwayPoint extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(toHolder: other, _: Bool) {
    if (info.system == null) {
      // thrown@23
      throw thrown("Invalid pathway")
    }
    this.databaseFlags = this.databaseFlags || 2;
    this.databaseFlags = this.databaseFlags || 1;
    if (toHolder) {
    } else {
      // get_system@5483
    }
    this._system = info.holder.get_system();
    this.holder = info.holder;
    this.toHolder = toHolder;
    if (toHolder) {
      // setPosition@5423
      this.setPosition(new h3d.VectorImpl@664(info.x, info.y, info.z));
    } else {
      // getPositionNearHolder@11643
      // setPosition@5423
      this.setPosition(getPositionNearHolder(info.holder));
    }
    // getNearPlanet@11642
    // set_planet@5511
    // __constructor__@5522
    __constructor__(this, this._system);
    // getClass@15771
    if (getClass(this) == ent.b.$PathwayPoint) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function getNearPlanet(pos: h3d.VectorImpl): ent.Planet {
    if (system.planets == null) {
    }
    while (system.planets.array.length > 0) {
      reg6++;
      if (system.planets.array.length <= 0) {
        var pla = null;
      }
      pla = system.planets.array.array[0];
      // math_sqrt@15808
      var d = math_sqrt(pos.x - pla.x * pos.x - pla.x + pos.y - pla.y * pos.y - pla.y + pos.z - pla.z * pos.z - pla.z);
      // getSize@7218
      var od = pla.getSize() + $Const.OrbitDistance;
      return pla;
    }
    return null;
  }

  dynamic function getPositionNearHolder(): h3d.VectorImpl {
    if (h.setup == null) {
      // initPrefab@5375
    }
    // getSystemPosition@11742
    // getAbsPos@4870
    var dest = h.setup.getSystemPosition(1, null, null).getAbsPos(null);
    // getRotation@5721
    // toMatrix@4363
    var hMat = h.getRotation().toMatrix(null);
    hMat._41 = h.x;
    hMat._42 = h.y;
    hMat._43 = h.z;
    // multiply@4170
    dest.multiply(dest, hMat);
    new h3d.VectorImpl@664(0, 0, 0).x = dest._41;
    new h3d.VectorImpl@664(0, 0, 0).y = dest._42;
    new h3d.VectorImpl@664(0, 0, 0).z = dest._43;
    return new h3d.VectorImpl@664(0, 0, 0);
  }
}

class ent.b.PathwayPoint extends ent.SpaceObject {
  var holder: ent.b.PathwayHolder;
  var toHolder: Bool;
  static var __clid: Int;

  static function __constructor__(info: ent.b.PathwayPoint, toHolder: other, _: Bool) {
    if (info.system == null) {
      // thrown@23
      throw thrown("Invalid pathway")
    }
    this.databaseFlags = this.databaseFlags || 2;
    this.databaseFlags = this.databaseFlags || 1;
    if (toHolder) {
    } else {
      // get_system@5483
    }
    this._system = info.holder.get_system();
    this.holder = info.holder;
    this.toHolder = toHolder;
    if (toHolder) {
      // setPosition@5423
      this.setPosition(new h3d.VectorImpl@664(info.x, info.y, info.z));
    } else {
      // getPositionNearHolder@11643
      // setPosition@5423
      this.setPosition(getPositionNearHolder(info.holder));
    }
    // getNearPlanet@11642
    // set_planet@5511
    // __constructor__@5522
    __constructor__(this, this._system);
    // getClass@15771
    if (getClass(this) == ent.b.$PathwayPoint) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function getNearPlanet(system: ent.System, pos: h3d.VectorImpl): ent.Planet {
    if (system.planets == null) {
    }
    while (system.planets.array.length > 0) {
      reg6++;
      if (system.planets.array.length <= 0) {
        var pla = null;
      }
      pla = system.planets.array.array[0];
      // math_sqrt@15808
      var d = math_sqrt(pos.x - pla.x * pos.x - pla.x + pos.y - pla.y * pos.y - pla.y + pos.z - pla.z * pos.z - pla.z);
      // getSize@7218
      var od = pla.getSize() + $Const.OrbitDistance;
      return pla;
    }
    return null;
  }

  static function getPositionNearHolder(h: ent.b.PathwayHolder): h3d.VectorImpl {
    if (h.setup == null) {
      // initPrefab@5375
    }
    // getSystemPosition@11742
    // getAbsPos@4870
    var dest = h.setup.getSystemPosition(1, null, null).getAbsPos(null);
    // getRotation@5721
    // toMatrix@4363
    var hMat = h.getRotation().toMatrix(null);
    hMat._41 = h.x;
    hMat._42 = h.y;
    hMat._43 = h.z;
    // multiply@4170
    dest.multiply(dest, hMat);
    new h3d.VectorImpl@664(0, 0, 0).x = dest._41;
    new h3d.VectorImpl@664(0, 0, 0).y = dest._42;
    new h3d.VectorImpl@664(0, 0, 0).z = dest._43;
    return new h3d.VectorImpl@664(0, 0, 0);
  }

  function init() {
    // init@5366
    this.init();
    this.obj.flags = this.obj.flags && 8192 ^ -1;
  }

  function clientRegularUpdate(_: Float) {
    if (this.holder == null) {
      // remove@5078
      this.remove();
    }
    // check@14
    if (ent.$SpaceBase.check(this.holder.parentState)) {
    }
    var sd = null.sharedData;
    // getPathwayStatus@17387
    switch (sd.getPathwayStatus(this.holder).constructorIndex) {
      case 0:
        // remove@5078
        this.remove();
      case 2:
        this.obj.flags = this.obj.flags && 2 ^ -1;
      case 3:
        this.obj.flags = this.obj.flags || 2;
        // updateInteractiveRadius@5600
        this.updateInteractiveRadius();
    }
  }

  function onRemove() {
    // onRemove@5431
    this.onRemove();
    // get_system@5483
    // remove@74
  }

  function updateInteractiveRadius() {
    if (this.interact != null) {
      // check@14
      var sphereShape = if (h3d.col.$Sphere.check(this.interact.shape)) {
        this.interact.shape;
      } else {
        null;
      };
      if (sphereShape != null) {
        // calcInteractRadius@5604
        sphereShape.r = this.calcInteractRadius();
      }
    }
  }

  function isInSpace(): Bool {
    if (this.planet == null) {
    }
    return false;
  }

  function getModel(): hxd.res.Resource {
    // isInSpace@5601
    if (this.isInSpace()) {
      // loadCache@11798
      return get_loader().loadCache("prefabs/PathwayExitSpace.prefab", hrt.prefab.$Resource);
    }
    // loadCache@11798
    return get_loader().loadCache("prefabs/PathwayExitBase.prefab", hrt.prefab.$Resource);
  }

  function getInteractiveCollider(): h3d.col.Collider {
    return new h3d.col.Sphere@953(0, 0, 0, [missing expr]);
  }

  function calcInteractRadius(): Float {
    // isInSpace@5601
    var minR = if (this.isInSpace()) {
      1500;
    } else {
      10;
    };
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // calcInteractRadius@11731
    return minR;
    return calcInteractRadius(get_value(st.$State.CURRENT_MODE).0.s3d, this);
  }

  function getInteraction(): other {
    if (this.obj != null) {
      if (this.obj.flags && 2 != 0) {
      }
    }
    if (null != null) {
    }
    if (null) {
    }
    if (!false) {
      return null;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var ship = get_value(st.$State.CURRENT_MODE).0.me.currentShip;
    if (ship == null) {
      return null;
    }
    if (this.planet != null) {
    }
    new dynobj@10325()["maxDistance"] = $Const.PathwayPointInteractDistanceInSpace;
    new dynobj@10325()["action"] = "ActNone";
    return new dynobj@10325();
  }

  function getName(): <none> {
    if (this.holder == null) {
      return "Invalid Pathway";
    }
    if (this.toHolder) {
      // check@14
      if (ent.$SpaceBase.check(this.holder.parentState)) {
      }
      if (null != null) {
        // getName@17154
      }
      return $Texts.huds_pathway({destination: null});
    }
    // check@14
    if (ent.$SpaceBase.check(this.holder.parentState)) {
    }
    // getPathwayFromHolder@17393
    var pw = null.sharedData.getPathwayFromHolder(this.holder);
    // getName@5534
    return $Texts.huds_pathway({destination: pw.system.getName()});
  }

  function makeHud(): h2d.Object {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var ship = get_value(st.$State.CURRENT_MODE).0.me.currentShip;
    if (ship == null) {
      return null;
    }
    var soh = new ui.comp.hud.SpaceObjectHud@12247(null, "Can't access game on server", this, null, null);
    if (!this.toHolder) {
    }
    return soh;
  }

  function getTip(): h2d.Object {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    var ship = get_value(st.$State.CURRENT_MODE).0.me.currentShip;
    if (ship == null) {
      return null;
    }
    // isOuterSpace@9112
    if (ship.isOuterSpace(null)) {
      return null;
    }
    // getTargetSystem@5609
    var ts = this.getTargetSystem();
    if (ts == null) {
      return null;
    }
    return new ui.comp.tip.FtlTip@14393(ts, "Can't access game on server", true, null);
  }

  function getTargetSystem(): ent.System {
    if (this.toHolder) {
      // get_system@5483
      return this.holder.get_system();
    }
    // check@14
    if (ent.$SpaceBase.check(this.holder.parentState)) {
    }
    // getPathwayFromHolder@17393
    var pw = null.sharedData.getPathwayFromHolder(this.holder);
    return pw.system;
  }

  function getCLID(): Int {
    return ent.b.$PathwayPoint.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5516
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5517
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5518
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5507
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

