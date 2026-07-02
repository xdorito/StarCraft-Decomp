// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.$SubAsteroid extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.obj = obj;
    // initCollider@22600
    this.initCollider();
  }
}

class ent.$Asteroid extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.Asteroid) {
    // getInt@5133
    // set_asteroidCount@22593
  }

  dynamic function doSerialize(__this: ent.Asteroid) {
    // addInt@5121
    __ctx.addInt(__this.asteroidCount);
  }

  dynamic function __constructor__(inf: ent.System, _: other) {
    // alloc_array@333
    // <none>@334
    this.asteroids = <none>(alloc_array([missing expr], 0));
    // set_asteroidCount@22593
    // __constructor__@11271
    __constructor__(this, s, inf, null);
    // getClass@15771
    if (getClass(this) == ent.$Asteroid) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.Asteroid extends ent.Planet {
  var asteroidCount: Int;
  var genData: other;
  var asteroids: hl.types.ArrayObj;
  var farFogFx: gfx.FxHandler;
  var g: lib.DebugGraphics;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.Asteroid) {
    // getInt@5133
    // set_asteroidCount@22593
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.Asteroid) {
    // addInt@5121
    __ctx.addInt(__this.asteroidCount);
  }

  static function __constructor__(s: ent.Asteroid, inf: ent.System, _: other) {
    // alloc_array@333
    // <none>@334
    this.asteroids = <none>(alloc_array([missing expr], 0));
    // set_asteroidCount@22593
    // __constructor__@11271
    __constructor__(this, s, inf, null);
    // getClass@15771
    if (getClass(this) == ent.$Asteroid) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_isAsteroid(): Bool {
    return true;
  }

  function getModel(): hxd.res.Resource {
    // getPrefabPath@27925
    // load@14468
    return load(getPrefabPath(this.inf));
  }

  function get_genData(): other {
    if (this.genData == null) {
      // generate@22571
      this.generate();
    }
    return this.genData;
  }

  function generate() {
    if (this.x == 0) {
      if (this.y == 0) {
        if (this.z == 0) {
          // thrown@23
          throw thrown("assert")
        }
      }
    }
    if (this.asteroidCount == 0) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
        this.__host = null;
        // set_asteroidCount@22593
        this.__host = this.__host;
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        // set_asteroidCount@22593
      }
    }
    // generate@27926
    this.genData = generate(this.inf, new h3d.VectorImpl@664(this.x, this.y, this.z), this.__uid, this.asteroidCount);
  }

  function init() {
    // init@7197
    this.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // initObject@7206
      this.initObject();
    }
  }

  function initCullingCollider(_: h3d.scene.Object) {}

  function createObject() {
    // createAsteroidObject@22576
    this.obj = this.createAsteroidObject();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // addChild@3909
    get_value(st.$State.CURRENT_MODE).0.s3d.addChild(this.obj);
    // alloc_array@333
    // <none>@334
    while (this.obj.children.length > 0) {
      var i = 0;
      i++;
      if (this.obj.children.length <= i) {
      }
      // push@64
    }
    this.asteroids = <none>(alloc_array([missing expr], 0));
    if (this.genData == null) {
      // generate@22571
      this.generate();
    }
    while (this.genData.prefabs.length > 0) {
      if (this.genData.prefabs.length <= 0) {
        var p = null;
      }
      p = this.genData.prefabs.array[0];
      0++;
      // load@11797
      // toPrefab@11790
      // fromObject3D@14418
    }
    // getPrefabPath@27925
    // load@14468
    // toPrefab@11790
    p = load(getPrefabPath(this.inf)).toPrefab().reloadedVersion();
    if (null == null) {
    } else {
      // closure : <none>@27944
    }
    // find@4788
    var ambience = find(p, prefab.$AmbianceVolume, null.<none>, null, null);
    if (ambience != null) {
      // fromObject3D@14418
    }
    if (null == null) {
    } else {
      // closure : <none>@27960
    }
    // find@4788
    var fx = find(p, hrt.prefab.fx.$SubFX, null.<none>, null, null);
    if (fx != null) {
      // fromPrefab@27961
      new dynobj@10325()["loop"] = true;
      // playFx@5432
      this.farFogFx = this.playFx(fromPrefab(fx), new dynobj@10325(), null);
      if (this.inf.props.scale != null) {
      }
      if (this.farFogFx.scale != 1) {
        this.farFogFx.changed = true;
      }
      this.farFogFx.scale = 1;
      this.farFogFx.renderDistance = $Const.AsteroidFogDisplayDist.max;
    }
  }

  function getMapObject(): h3d.scene.Object {
    // createAsteroidObject@22576
    var obj = this.createAsteroidObject();
    // getPrefabPath@27925
    // load@14468
    // toPrefab@11790
    var p = load(getPrefabPath(this.inf)).toPrefab().reloadedVersion();
    if (null == null) {
    } else {
      // closure : <none>@27944
    }
    // find@4788
    var ambience = find(p, prefab.$AmbianceVolume, null.<none>, null, null);
    if (ambience != null) {
      // fromObject3D@14418
    }
    if (null == null) {
    } else {
      // closure : <none>@27960
    }
    // find@4788
    var fx = find(p, hrt.prefab.fx.$SubFX, null.<none>, null, null);
    if (fx != null) {
      // fromObject3D@14418
      // make@27953
    }
    return obj;
  }

  function createAsteroidObject(): h3d.scene.Object {
    var obj = new h3d.scene.Object@653(null);
    var dmax = 0;
    if (this.genData == null) {
      // generate@22571
      this.generate();
    }
    while (this.genData.objects.length > 0) {
      if (this.genData.objects.length <= 0) {
        var d = null;
      }
      d = this.genData.objects.array[0];
      0++;
      // load@14468
      // toModel@11784
      var res = load(d.file).toModel();
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      }
      // thrown@23
      throw thrown("Can't access game on server")
      // loadModel@13674
      var o = get_value(st.$State.CURRENT_MODE).0.cache.loadModel(res);
      if (o.x != d.pos.x) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.x = d.pos.x;
      if (o.y != d.pos.y) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.y = d.pos.y;
      if (o.z != d.pos.z) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.z = d.pos.z;
      // setRotation@3948
      o.setRotation(d.rot.x, d.rot.y, d.rot.z);
      if (o.scaleX != d.scale) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.scaleX = d.scale;
      if (o.scaleY != d.scale) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.scaleY = d.scale;
      if (o.scaleZ != d.scale) {
        if (true) {
          o.flags = o.flags || 1;
        }
        o.flags = o.flags && 1 ^ -1;
        if (true) {
          if (o.flags && 131072 != 0) {
            o.flags = o.flags || 262144;
          }
        }
      }
      o.scaleZ = d.scale;
      if (true) {
        o.flags = o.flags || 1;
      }
      o.flags = o.flags && 1 ^ -1;
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
      // addChild@3909
      obj.addChild(o);
      // math_sqrt@15808
      d = math_sqrt(d.pos.x * d.pos.x + d.pos.y * d.pos.y + d.pos.z * d.pos.z);
      dmax = d;
    }
    return obj;
  }

  function getFXRatio(): Float {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.me.currentShip != null) {
    }
    // rawDistance@5420
    // getSize@7218
    var pdist = this.rawDistance(get_value(st.$State.CURRENT_MODE).0.me.persona) - this.getSize();
    return $Const.AsteroidFXFar - pdist / $Const.AsteroidFXFar;
  }

  function getSubAsteroid(_: Int): ent.SubAsteroid {
    if (this.asteroids.length <= index) {
    }
    return this.asteroids.array[index];
  }

  function getMassInfo(_: ent.Unit): other {
    // getSize@7218
    // getOrbitSize@7220
    return {innerRay: this.getOrbitSize([unknown enum variant]), ray: this.getSize() + $Const.ShipPlanetMassRay, speed: unit.<field103>()};
  }

  function getName(): <none> {
    var rnd = new hxd.Rand@940(this.__uid);
    var letters = ent.$System.LETTERS;
    // get_system@5483
    // substr@8
    // toUpperCase@0
    // __add__@21
    var istr = this.get_system().inf.name.substr(0, 3).toUpperCase() + "-";
    // get_system@5483
    // indexOf@75
    // hex@16273
    rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
    rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    if (letters.length <= rnd.seed << 16 + rnd.seed2 && 1073741823 % letters.length) {
    }
    // __add__@21
    rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
    rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    istr = istr + hex(this.get_system().planets.array.indexOf(this, null) ^ 9, null) + letters.array[rnd.seed << 16 + rnd.seed2 && 1073741823 % letters.length] + rnd.seed << 16 + rnd.seed2 && 1073741823 % 10;
    return istr;
  }

  function getSunLight(lon: Float, alt: Float, _: Float): Float {
    var pos = new h3d.VectorImpl@664(this.x + alt * [missing expr] * [missing expr], this.y + alt * [missing expr] * [missing expr], this.z + alt * [missing expr]);
    while (this.asteroids.length > 0) {
      if (this.asteroids.length <= 0) {
        var a = null;
      }
      a = this.asteroids.array[0];
      0++;
      // isLightedPosition@22604
      if (!a.isLightedPosition(pos)) {
        return 0;
      }
    }
    return 1;
  }

  function getRenderShadow(_: h3d.VectorImpl): Float {
    // getOrbitCoordinatesFromPos@5497
    var coord = this.getOrbitCoordinatesFromPos(pos);
    // getSunLight@22581
    return 1 - this.getSunLight(coord.lat, coord.lon, coord.alt);
  }

  function registerPhysics(modeMesh: logic.CollisionManager, _: Bool) {
    while (this.asteroids.length > 0) {
      if (this.asteroids.length <= 0) {
        var a = null;
      }
      a = this.asteroids.array[0];
      0++;
      new dynobj@10325()["fullMesh"] = true;
      // appendObject@5355
      physics.appendObject(a.obj, this, new dynobj@10325());
    }
  }

  function update(_: Float) {
    // update@7238
    this.update(dt);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // math_sqrt@15808
    var dist = math_sqrt(get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.x - get_value(st.$State.CURRENT_MODE).0.s3d.x - this.x * get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.x - get_value(st.$State.CURRENT_MODE).0.s3d.x - this.x + get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.y - get_value(st.$State.CURRENT_MODE).0.s3d.y - this.y * get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.y - get_value(st.$State.CURRENT_MODE).0.s3d.y - this.y + get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.z - get_value(st.$State.CURRENT_MODE).0.s3d.z - this.z * get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.z - get_value(st.$State.CURRENT_MODE).0.s3d.z - this.z);
    if ($Const.AsteroidFogDisplayDist.max != null) {
      var a = if (this.farFogFx != null) {
        var rmax = $Const.AsteroidFogDisplayDist.min;
        var rmin = rmax * 0.8;
        0;
      } else {
        a = 1;
        dist - rmin / rmax - rmin;
      };
      if (this.farFogFx.alpha != a) {
        this.farFogFx.changed = true;
      }
      this.farFogFx.alpha = a;
    }
    // isEnabled@22117
    if (isEnabled(3)) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        // thrown@23
        throw thrown("Calling client-only API on server")
      }
      if (this.res.clientResources != null) {
      }
      if (this.res.resources == null) {
        // alloc_array@333
        // <none>@334
      }
      if (this.res.clientResources.length > 0) {
      }
    }
    if (false) {
      if (this.g != null) {
        return;
      }
      this.g = new lib.DebugGraphics@2350($Game._inst.s3d, null);
      // lineStyle@4447
      this.g.lineStyle(2, 16711935, null);
      // drawSphere@12659
      this.g.drawSphere(new h3d.VectorImpl@664(this.x, this.y, this.z), 100, null);
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        // thrown@23
        throw thrown("Calling client-only API on server")
      }
      if (this.res.clientResources != null) {
      }
      if (this.res.resources == null) {
        // alloc_array@333
        // <none>@334
      }
      while (this.res.clientResources.length > 0) {
        if (this.res.clientResources.length <= 0) {
          var r = null;
        }
        r = this.res.clientResources.array[0];
        0++;
        // get_asteroidIndex@8148
        // getSubAsteroid@22578
        a = this.getSubAsteroid(r.get_asteroidIndex());
        // lineStyle@4447
        this.g.lineStyle(1, 9568000, null);
        // getSurfaceFromOrbitPos@22603
        // drawSphere@12659
        this.g.drawSphere(a.getSurfaceFromOrbitPos(new h3d.VectorImpl@664(r.x, r.y, r.z)), 50, null);
      }
    } else {
      if (this.g != null) {
        // clear@4446
        this.g.clear();
        this.g = null;
      }
    }
  }

  function getCLID(): Int {
    return ent.$Asteroid.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@7256
    this.serialize(__ctx);
    // doSerialize@22565
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@7257
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.$Asteroid.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@7258
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@7259
    this.clearReferences(mark);
  }

  function unserializeInit() {
    // unserializeInit@7260
    this.unserializeInit();
    // alloc_array@333
    // <none>@334
    this.asteroids = <none>(alloc_array([missing expr], 0));
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@7261
    this.unserialize(__ctx);
    // doUnserialize@22566
    doUnserialize(__ctx, this);
  }

  function __net_mark_asteroidCount(_: Int): Int {
    if (this.asteroidCount != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    return v;
  }

  function set_asteroidCount(_: Int): Int {
    if (this.asteroidCount != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
    }
    this.asteroidCount = v;
    return v;
  }

  function get_networkPropAsteroidCount(): Int {
    return 15;
  }

  function networkSetBitCond(_: Int) {
    if (b == 15) {
      // networkSetBit@5031
      this.networkSetBit(15);
    } else {
      // networkSetBitCond@7284
      this.networkSetBitCond(b);
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@7287
    this.networkFlush(ctx);
    if (b1 && 32768 != 0) {
      // addInt@5121
      ctx.addInt(this.asteroidCount);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@7288
    this.networkSync(ctx);
    if (this.__bits1 && 32768 != 0) {
      this.__host.isSyncingProperty = 15;
      // getInt@5133
      // set_asteroidCount@22593
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@7289
    var mask = this.getVisibilityMask(groups) || 32768;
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
    if (15 > id) {
      // networkGetName@7293
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    if (id == 15) {
      return "asteroidCount";
    }
    return null;
  }
}

class ent.SubAsteroid {
  var obj: h3d.scene.Object;
  var collider: h3d.col.OptimizedCollider;

  static function __constructor__(obj: ent.SubAsteroid, _: h3d.scene.Object) {
    this.obj = obj;
    // initCollider@22600
    this.initCollider();
  }

  function initCollider() {
    // check@14
    var m = if (h3d.scene.$Mesh.check(this.obj)) {
      this.obj;
    } else {
      null;
    };
    // check@14
    var prim = if (h3d.prim.$HMDModel.check(m.primitive)) {
      m.primitive;
    } else {
      null;
    };
    // getCollider@4701
    this.collider = prim.getCollider();
  }

  function getSystemPosition(): h3d.VectorImpl {
    // getAbsPos@3919
    new h3d.VectorImpl@664(0, 0, 0).x = this.obj.getAbsPos()._41;
    new h3d.VectorImpl@664(0, 0, 0).y = this.obj.getAbsPos()._42;
    new h3d.VectorImpl@664(0, 0, 0).z = this.obj.getAbsPos()._43;
    // getScene@3918
    if (this.obj.getScene() == null) {
      return new h3d.VectorImpl@664(0, 0, 0);
    }
    return new h3d.VectorImpl@664(new h3d.VectorImpl@664(0, 0, 0).x - this.obj.getScene().x, new h3d.VectorImpl@664(0, 0, 0).y - this.obj.getScene().y, new h3d.VectorImpl@664(0, 0, 0).z - this.obj.getScene().z);
  }

  function getSurfaceIntersection(dir: h3d.VectorImpl, _: h3d.VectorImpl): h3d.VectorImpl {
    // getTransform@3946
    var mat = this.obj.getTransform(null);
    // getAbsPos@3919
    new h3d.VectorImpl@664(0, 0, 0).x = this.obj.parent.getAbsPos()._41;
    new h3d.VectorImpl@664(0, 0, 0).y = this.obj.parent.getAbsPos()._42;
    new h3d.VectorImpl@664(0, 0, 0).z = this.obj.parent.getAbsPos()._43;
    // getScene@3918
    var parentPos = if (this.obj.parent.getScene() == null) {
      new h3d.VectorImpl@664(0, 0, 0);
    } else {
      new h3d.VectorImpl@664(parentPos.x - this.obj.parent.getScene().x, parentPos.y - this.obj.parent.getScene().y, parentPos.z - this.obj.parent.getScene().z);
    };
    var relPos = new h3d.VectorImpl@664(orbitPos.x - parentPos.x, orbitPos.y - parentPos.y, orbitPos.z - parentPos.z);
    // getInverse@4173
    relPos.x = relPos.x * mat.getInverse(null)._11 + relPos.y * mat.getInverse(null)._21 + relPos.z * mat.getInverse(null)._31 + mat.getInverse(null)._41;
    relPos.y = relPos.x * mat.getInverse(null)._12 + relPos.y * mat.getInverse(null)._22 + relPos.z * mat.getInverse(null)._32 + mat.getInverse(null)._42;
    relPos.z = relPos.x * mat.getInverse(null)._13 + relPos.y * mat.getInverse(null)._23 + relPos.z * mat.getInverse(null)._33 + mat.getInverse(null)._43;
    if (dir == null) {
    } else {
      // math_sqrt@15808
    }
    dir = new h3d.VectorImpl@664(relPos.x * 1 / math_sqrt(0) * -1, relPos.y * 1 / math_sqrt(0) * -1, relPos.z * 1 / math_sqrt(0) * -1);
    var relPos2.x = orbitPos.x - parentPos.x + dir.x;
    var relPos2.y = orbitPos.y - parentPos.y + dir.y;
    var relPos2.z = orbitPos.z - parentPos.z + dir.z;
    // getInverse@4173
    relPos2.x = relPos2.x * mat.getInverse(null)._11 + relPos2.y * mat.getInverse(null)._21 + relPos2.z * mat.getInverse(null)._31 + mat.getInverse(null)._41;
    relPos2.y = relPos2.x * mat.getInverse(null)._12 + relPos2.y * mat.getInverse(null)._22 + relPos2.z * mat.getInverse(null)._32 + mat.getInverse(null)._42;
    relPos2.z = relPos2.x * mat.getInverse(null)._13 + relPos2.y * mat.getInverse(null)._23 + relPos2.z * mat.getInverse(null)._33 + mat.getInverse(null)._43;
    // math_sqrt@15808
    dir = new h3d.VectorImpl@664(relPos2.x - relPos.x * 1 / math_sqrt(0), relPos2.y - relPos.y * 1 / math_sqrt(0), relPos2.z - relPos.z * 1 / math_sqrt(0));
    var ray = new h3d.col.Ray@1406();
    ray.px = relPos.x;
    ray.py = relPos.y;
    ray.pz = relPos.z;
    ray.lx = dir.x;
    ray.ly = dir.y;
    ray.lz = dir.z;
    // normalize@7425
    ray.normalize();
    var prevCheckInside = this.collider.checkInside;
    this.collider.checkInside = true;
    // rayIntersection@22605
    var d = this.collider.rayIntersection(ray, true);
    this.collider.checkInside = prevCheckInside;
    return null;
    relPos = new h3d.VectorImpl@664(ray.px + d * ray.lx, ray.py + d * ray.ly, ray.pz + d * ray.lz);
    relPos.x = relPos.x * mat._11 + relPos.y * mat._21 + relPos.z * mat._31 + mat._41;
    relPos.y = relPos.x * mat._12 + relPos.y * mat._22 + relPos.z * mat._32 + mat._42;
    relPos.z = relPos.x * mat._13 + relPos.y * mat._23 + relPos.z * mat._33 + mat._43;
    return new h3d.VectorImpl@664(relPos.x + parentPos.x, relPos.y + parentPos.y, relPos.z + parentPos.z);
  }

  function getSurfaceFromOrbitPos(_: h3d.VectorImpl): h3d.VectorImpl {
    // getSurfaceIntersection@22602
    if (this.getSurfaceIntersection(orbitPos, null) != null) {
      return this.getSurfaceIntersection(orbitPos, null);
    }
    return orbitPos;
  }

  function isLightedPosition(_: h3d.VectorImpl): Bool {
    var starPosition.x = 0;
    var starPosition.y = 0;
    var starPosition.z = 0;
    // math_sqrt@15808
    var lightDir = new h3d.VectorImpl@664(starPosition.x - orbitPos.x * 1 / math_sqrt(0), starPosition.y - orbitPos.y * 1 / math_sqrt(0), starPosition.z - orbitPos.z * 1 / math_sqrt(0));
    // getSurfaceIntersection@22602
    if (this.getSurfaceIntersection(orbitPos, lightDir) == null) {
    }
    return false;
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

