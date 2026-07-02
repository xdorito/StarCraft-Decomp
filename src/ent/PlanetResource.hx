// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ent.PlanetResource>

class ent.$PlanetResource extends hl.Class {
  var getName_once: Bool;
  var FULL_OBJ_NAME: <none>;
  var EMPTY_OBJ_NAME: <none>;
  var INVALID_INDEX_UNINITIALIZED: Int;
  var INVALID_INDEX_REMOVED: Int;
  var INVALID_INDEX_DUMMY: Int;
  var __clid: Int;

  dynamic function __constructor__(kind: ent.Planet, index: <none>, pos: Int, _: h3d.VectorImpl) {
    this.snappedToAsteroid = false;
    this.soilNormal = new h3d.VectorImpl@664(0, 0, 0);
    this.heated = false;
    this.heat = 0;
    this.clientCountLastUpdate = ent.$PlanetResource.INVALID_INDEX_UNINITIALIZED;
    this.index = -1;
    this.databaseFlags = this.databaseFlags || 2;
    this.databaseFlags = this.databaseFlags || 1;
    this.planet = p;
    this.index = index;
    if (this.planet.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= this.index) {
    }
    if (this.planet.res.resources.count <= this.index) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + this.index + "; count: " + this.planet.res.resources.count)
    }
    if (this.planet.res.resources.staticChunks.array.length <= reg24 >> 7) {
    }
    if (0 <= reg24 && 127) {
    }
    if (128 <= reg24 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (this.planet.res.resources == null) {
      // thrown@23
      throw thrown("Accessing null PlanetResources")
    }
    if (0 <= reg24) {
    }
    if (this.planet.res.resources.count <= reg24) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Accessing resource out of bounds " + reg24 + "; count: " + this.planet.res.resources.count)
    }
    if (this.planet.res.resources.dynamicChunks.array.length <= reg25 >> 7) {
    }
    if (0 <= reg25 && 127) {
    }
    if (128 <= reg25 && 127) {
      // thrown@23
      throw thrown("OOB")
    }
    if (this.planet.res.resourceInfs.length <= this.planet.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].guidIndex) {
    }
    this.inf = this.planet.res.resourceInfs.array[this.planet.res.resources.staticChunks.array.array[reg24 >> 7].data[reg24 && 127].guidIndex];
    if (p != null) {
      // get_system@5483
    }
    // __constructor__@11783
    __constructor__(this, null);
    if (pos != null) {
      // set_x@5417
      // set_y@5418
      // set_z@5419
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // push@64
    }
    this._debug_kind = kind;
    // getClass@15771
    if (getClass(this) == ent.$PlanetResource) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.PlanetResource) {}

  dynamic function findObjectRec(id: <none>): h3d.scene.Object {
    if (o.name != null) {
      // __add__@21
      // indexOf@5
      if (o.name.indexOf("_" + id, null) != -1) {
        return o;
      }
    }
    while (o.children.length > 0) {
      reg10++;
      if (o.children.length <= 0) {
        var c = null;
      }
      c = o.children.array[0];
      // findObjectRec@11174
      var r = findObjectRec(c, id);
      if (r != null) {
        return r;
      }
    }
    return null;
  }
}

class ent.$EMiningTierStatus extends hl.Enum {
  var Mineable: other;
  var NotMineable: other;
  var UnderMineable: other;

  dynamic function OverMineable(): other {
    return OverMineable(reg0);
  }
}

class ent.$EmptyResource extends hl.Class {
  var __clid: Int;

  dynamic function make(planet: ent.Planet, pos: h3d.VectorImpl): ent.EmptyResource {
    // createEmptyInstance@16346
    var r = createEmptyInstance(ent.$EmptyResource);
    // fromKind@1273
    // fetchResourceInf@11265
    r.inf = fetchResourceInf(fromKind(kind));
    r.planet = planet;
    // set_parentState@5027
    r.index = ent.$PlanetResource.INVALID_INDEX_DUMMY;
    r._kind = kind;
    if (pos != null) {
      // setPosition@5423
      r.setPosition(pos);
    }
    return r;
  }

  dynamic function __constructor__(kind: ent.Planet, index: <none>, pos: Int, _: h3d.VectorImpl) {
    // __constructor__@11176
    __constructor__(this, p, kind, index, pos);
    // getClass@15771
    if (getClass(this) == ent.$EmptyResource) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class ent.EmptyResource extends ent.PlanetResource {
  var _kind: <none>;
  static var __clid: Int;

  static function make(kind: <none>, planet: ent.Planet, pos: h3d.VectorImpl): ent.EmptyResource {
    // createEmptyInstance@16346
    var r = createEmptyInstance(ent.$EmptyResource);
    // fromKind@1273
    // fetchResourceInf@11265
    r.inf = fetchResourceInf(fromKind(kind));
    r.planet = planet;
    // set_parentState@5027
    r.index = ent.$PlanetResource.INVALID_INDEX_DUMMY;
    r._kind = kind;
    if (pos != null) {
      // setPosition@5423
      r.setPosition(pos);
    }
    return r;
  }

  static function __constructor__(p: ent.EmptyResource, kind: ent.Planet, index: <none>, pos: Int, _: h3d.VectorImpl) {
    // __constructor__@11176
    __constructor__(this, p, kind, index, pos);
    // getClass@15771
    if (getClass(this) == ent.$EmptyResource) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_kind(): <none> {
    return this._kind;
  }

  function init() {}

  function getCLID(): Int {
    return ent.$EmptyResource.__clid;
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@8222
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@8223
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@8224
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@8225
    this.markReferences(mark, from);
    if (from == null) {
    }
  }
}

static function <none>(loot: <none>, _: hl.types.ArrayObj) {
  if (reg1 != null) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // popItems@13734
    get_value(st.$State.CURRENT_MODE).0.ui.popItems(reg1, null);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // set@533
    new haxe.ds.StringMap@137().set("Item_Type", loot);
    // playSfx@13683
  }
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game on server")
  }
  // setInteraction@14024
  get_value(st.$State.CURRENT_MODE).0.ui.huds.setInteraction(null);
}

static function <none>(x: ent.PlanetResource, y: Float, z: Float, _: Float) {
  var _this.x = x.x;
  var _this.y = x.y;
  var _this.z = x.z;
  _this.x = _this.x - y;
  _this.y = _this.y - z;
  _this.z = _this.z - reg3;
  // math_sqrt@15808
  var up = new h3d.VectorImpl@664(_this.x * 1 / math_sqrt(0), _this.y * 1 / math_sqrt(0), _this.z * 1 / math_sqrt(0));
  var rot = y % 1 + 0.1 * z % 0.5 + 0.5 * 10 % 6.283185307179586;
  rot = rot - 6.283185307179586;
  rot = rot + 6.283185307179586;
  // math_cos@16700
  var rnd.x = math_cos(rot);
  // math_sin@16701
  var rnd.y = math_sin(rot);
  var rnd.z = 0;
  // math_sqrt@15808
  _this.x = up.y * rnd.z - up.z * rnd.y * 1 / math_sqrt(0);
  _this.y = up.z * rnd.x - up.x * rnd.z * 1 / math_sqrt(0);
  _this.z = up.x * rnd.y - up.y * rnd.x * 1 / math_sqrt(0);
  // math_sqrt@15808
  var newDir = new h3d.VectorImpl@664(_this.y * up.z - _this.z * up.y * 1 / math_sqrt(0), _this.z * up.x - _this.x * up.z * 1 / math_sqrt(0), _this.x * up.y - _this.y * up.x * 1 / math_sqrt(0));
  var q = new h3d.Quat@656(null, null, null, null);
  q = new h3d.Quat@656(newDir, up);
  // normalize@4350
  q.normalize();
  // setRotationQuat@3953
  x.obj.setRotationQuat(q);
}

static function <none>(res: ent.PlanetResource, _: st.PlanetResourceProxy) {
  if (reg1.s.parentIdPlusOne - 1 == res.index) {
    // push@302
  }
}

static function <none>(v: other, _: h3d.VectorImpl): h3d.VectorImpl {
  return new h3d.VectorImpl@664(reg1.x - v.0 * v.0 * reg1.x + v.1 * reg1.y + v.2 * reg1.z, reg1.y - v.1 * v.0 * reg1.x + v.1 * reg1.y + v.2 * reg1.z, reg1.z - v.2 * v.0 * reg1.x + v.1 * reg1.y + v.2 * reg1.z);
}

static function <none>(loot: hl.types.ArrayObj) {
  if (loot != null) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // popItems@13734
    get_value(st.$State.CURRENT_MODE).0.ui.popItems(loot, null);
  }
}

static function <none>(u: other, _: ent.Unit): Bool {
  // rawDistanceSq@5421
  return false;
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

static function <none>(_: ent.PlanetResource, _: Bool) {
  // syncDensity@8168
  _.syncDensity(null);
  if (_.heatFx != null) {
    // remove@6022
    _.heatFx.remove(null);
    _.heatFx = null;
  }
  // loadCache@11798
  // fromPrefabRes@21634
  new dynobj@10325()["world"] = true;
  // playFx@5432
}

