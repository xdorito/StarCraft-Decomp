// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.$Building extends hl.Class {
  var RESOLVE_CACHE: haxe.ds.StringMap;
  var __clid: Int;

  dynamic function doSerialize(__this: ent.Building) {
    // addFloat@5124
    __ctx.addFloat(__this.rotation);
    if (__this.elements == null) {
    }
    if (__this.elements.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.elements.array.length + 1);
      while (__this.elements.array.length > 0) {
        if (__this.elements.array.length <= 0) {
        }
        0++;
        if (__this.elements.array.array[0] == null) {
        }
        if (__this.elements.array.array[0]. == null) {
          __this.elements.array.array[0]. = __this.elements.array.array[0];
        }
        __ctx.input(__this.elements.array.array[0]);
      }
    }
  }

  dynamic function __constructor__(kind: shiro.db.State, soKind: <none>, _: <none>) {
    this.lastVisibilityState = -1;
    // fromKind@1425
    // set_iid@5657
    // set_soKind@5482
    // __constructor__@5522
    __constructor__(this, parentState);
    // getClass@15771
    if (getClass(this) == ent.$Building) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function _resolveClass(): hl.Class {
    // get@532
    var inf = $Data.item.byId.get(kind);
    // _getTag@20646
    var tag = _getTag(inf, 0, true);
    if (tag != null) {
      // __add__@21
      // resolveClass@16335
      var cl = resolveClass("ent.b." + tag);
      if (cl != null) {
        return cl;
      }
    }
    // isItemOfType@20588
    if (isItemOfType(kind, "BaseBuilding")) {
      return ent.b.$BaseBuilding;
    }
    return null;
  }

  dynamic function getClass(): hl.Class {
    // isItemOfType@20588
    if (isItemOfType(b.inf.id, "SpaceStation")) {
      return ent.b.$Station;
    }
    return ent.$Building;
  }

  dynamic function create(it: st.ItemBase, owner: st.Corpo, soKind: <none>): ent.Building {
    // getInfo@6670
    var kind = it.getInfo().id;
    // resolveClass@5697
    var cl = resolveClass(kind);
    if (cl == null) {
      return new ent.Building@1006(parentState, kind, soKind);
    }
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = parentState;
    alloc_array([missing expr], 4)[1] = kind;
    alloc_array([missing expr], 4)[2] = owner;
    alloc_array([missing expr], 4)[3] = soKind;
    // <none>@334
    // alloc@626
    // createInstance@16368
    return createInstance(cl, alloc(<none>(alloc_array([missing expr], 4)), true));
  }

  dynamic function doUnserialize(__this: ent.Building) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotation@5616
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg13++;
        var e0 = __ctx.usedStructs(ent.$Element, ent.$Element.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_elements@5684
  }

  dynamic function resolveClass(): hl.Class {
    // get@532
    var cl = ent.$Building.RESOLVE_CACHE.get(kind);
    if (cl == null) {
      // _resolveClass@5698
      cl = _resolveClass(kind);
      // set@533
      ent.$Building.RESOLVE_CACHE.set(kind, cl);
    }
    return cl;
  }
}

class ent.Building extends ent.SpaceObject {
  var iid: other;
  var inf: other;
  var rotation: Float;
  var elements: hxbit.ArrayProxyData;
  var elementsLocalContext: logic.script.LocalContext;
  var sids: hl.types.ArrayBytes_hl_I64;
  var configFlags: Int;
  var lastVisibilityState: Int;
  var exteriorObj: h3d.scene.Object;
  var interiorObj: h3d.scene.Object;
  var commonObj: h3d.scene.Object;
  var impostorObj: h3d.scene.Object;
  var landableObjs: haxe.ds.ObjectMap;
  var batcher: ent.BatchLoader;
  var : other;
  static var RESOLVE_CACHE: haxe.ds.StringMap;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: ent.Building) {
    // addFloat@5124
    __ctx.addFloat(__this.rotation);
    if (__this.elements == null) {
    }
    if (__this.elements.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(__this.elements.array.length + 1);
      while (__this.elements.array.length > 0) {
        if (__this.elements.array.length <= 0) {
        }
        0++;
        if (__this.elements.array.array[0] == null) {
        }
        if (__this.elements.array.array[0]. == null) {
          __this.elements.array.array[0]. = __this.elements.array.array[0];
        }
        __ctx.input(__this.elements.array.array[0]);
      }
    }
  }

  static function __constructor__(parentState: ent.Building, kind: shiro.db.State, soKind: <none>, _: <none>) {
    this.lastVisibilityState = -1;
    // fromKind@1425
    // set_iid@5657
    // set_soKind@5482
    // __constructor__@5522
    __constructor__(this, parentState);
    // getClass@15771
    if (getClass(this) == ent.$Building) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function _resolveClass(kind: <none>): hl.Class {
    // get@532
    var inf = $Data.item.byId.get(kind);
    // _getTag@20646
    var tag = _getTag(inf, 0, true);
    if (tag != null) {
      // __add__@21
      // resolveClass@16335
      var cl = resolveClass("ent.b." + tag);
      if (cl != null) {
        return cl;
      }
    }
    // isItemOfType@20588
    if (isItemOfType(kind, "BaseBuilding")) {
      return ent.b.$BaseBuilding;
    }
    return null;
  }

  static function getClass(b: ent.Building): hl.Class {
    // isItemOfType@20588
    if (isItemOfType(b.inf.id, "SpaceStation")) {
      return ent.b.$Station;
    }
    return ent.$Building;
  }

  static function create(parentState: shiro.db.State, it: st.ItemBase, owner: st.Corpo, soKind: <none>): ent.Building {
    // getInfo@6670
    var kind = it.getInfo().id;
    // resolveClass@5697
    var cl = resolveClass(kind);
    if (cl == null) {
      return new ent.Building@1006(parentState, kind, soKind);
    }
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = parentState;
    alloc_array([missing expr], 4)[1] = kind;
    alloc_array([missing expr], 4)[2] = owner;
    alloc_array([missing expr], 4)[3] = soKind;
    // <none>@334
    // alloc@626
    // createInstance@16368
    return createInstance(cl, alloc(<none>(alloc_array([missing expr], 4)), true));
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: ent.Building) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_rotation@5616
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg13++;
        var e0 = __ctx.usedStructs(ent.$Element, ent.$Element.__clid);
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_elements@5684
  }

  static function resolveClass(kind: <none>): hl.Class {
    // get@532
    var cl = ent.$Building.RESOLVE_CACHE.get(kind);
    if (cl == null) {
      // _resolveClass@5698
      cl = _resolveClass(kind);
      // set@533
      ent.$Building.RESOLVE_CACHE.set(kind, cl);
    }
    return cl;
  }

  function loadPrefab(parent: hrt.prefab.Resource, _: h3d.scene.Object) {
    if (this.useBatcher()) {
      this.batcher = new ent.BatchLoader@1229();
      // loadPrefab@11627
      this.batcher.loadPrefab(res, parent);
      return;
    }
    // loadPrefab@5377
    this.loadPrefab(res, parent);
  }

  function set_rotation(_: Float): Float {
    if (r != this.rotation) {
      if (this.rotation != r) {
        // networkSetBit@5031
        this.networkSetBit(8);
      }
      this.rotation = r;
      if (this.obj != null) {
        this.syncPosition();
      }
    }
    return r;
  }

  function useBatcher(): Bool {
    return false;
  }

  function get_kind(): <none> {
    return this.inf.id;
  }

  function get_rootBuilding(): ent.Building {
    return this;
  }

  function get_instance(): other {
    return null;
  }

  function getAmbiance(): hrt.prefab.Resource {
    return null;
  }

  function registerSid(_: other) {
    if (this.sids == null) {
      // alloc_bytes@14396
      // allocI64@58
      this.sids = allocI64(alloc_bytes(0), 0);
    }
    // push@132
  }

  function ownSid(_: other): Bool {
    if (this.sids != null) {
      // contains@142
    }
    if (this.sids.contains(sid)) {
    }
    return false;
  }

  function setOrbit(lat: ent.Planet, lon: other, alt: other, _: other) {
    lat = if (lat == null) {
      0;
    } else {
      lat;
    };
    lon = if (lon == null) {
      0;
    } else {
      lon;
    };
    alt = if (alt == null) {
      -1;
    } else {
      alt;
    };
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (this.planet != p) {
        if (this.planet != null) {
          // remove@74
        }
        if (p != null) {
          // push@64
        }
      }
    }
    // set_planet@5511
    // setOrbit@5492
    setOrbit(this, this.planet, lat, lon, alt);
  }

  function setLights(o: Bool, _: h3d.scene.Object) {
    if (o == null) {
      return;
    }
    while (o.children(null, null).length > 0) {
      if (o.children(null, null).length <= 0) {
        var mat = null;
      }
      mat = o.children(null, null).array[0];
      0++;
      if (mat.name != "Emissiv_Generic_01") {
        if (mat.name != "default") {
          continue;
        }
      }
      // getShader@3478
      var tex = mat.passes.getShader(h3d.shader.pbr.$PropsTexture);
      // getShader@3478
      var def = mat.passes.getShader(h3d.shader.pbr.$PropsValues);
      if (tex != null) {
        if (on) {
        }
        tex.emissiveValue__ = 0;
      }
      if (def != null) {
        if (on) {
        }
        def.emissiveValue__ = 0;
      }
    }
  }

  function dispatchSyncPosition__impl() {
    // executeLocalRPC@5364
    if (!this.executeLocalRPC(1)) {
      return;
    }
    if (this.obj != null) {
      this.syncPosition();
    }
  }

  function getCustomInteraction(_: <none>): other {
    return null;
  }

  function getSystemPositionOrient(flags: Int, _: other): other {
    if (this.setup == null) {
    }
    // getSystemPosition@11742
    // getAbsPos@4870
    var rel = this.setup.getSystemPosition(kind, null, flags).getAbsPos(null);
    // toMatrix@4363
    // multiply@4170
    rel.multiply(rel, this.getRotation().toMatrix(null));
    // translate@4157
    rel.translate(this.x, this.y, this.z);
    var ps = {qw: 1, qx: 0, qy: 0, qz: 0, x: 0, y: 0, z: 0};
    ps.qx = new h3d.Quat@656(rel).x;
    ps.qy = new h3d.Quat@656(rel).y;
    ps.qz = new h3d.Quat@656(rel).z;
    ps.qw = new h3d.Quat@656(rel).w;
    ps.x = rel._41;
    ps.y = rel._42;
    ps.z = rel._43;
    return ps;
  }

  function getMassInfo(_: ent.Unit): other {
    return {innerRay: $Const.ShipBuildingMassInnerRay, ray: $Const.ShipBuildingMassRay, speed: $Const.ShipBuildingSpeedLimit};
  }

  function getRotation(): h3d.Quat {
    if (this.planet == null) {
      var qr = new h3d.Quat@656(null, null, null, null);
      qr = new h3d.Quat@656(0, 0, this.rotation);
      return qr;
    }
    // getOrbitalRotation@20782
    return getOrbitalRotation(new h3d.VectorImpl@664(this.x, this.y, this.z), this.planet, this.rotation);
  }

  function getServerGlobalPosition(_: h3d.VectorImpl): h3d.VectorImpl {
    rel = new h3d.VectorImpl@664(rel.x, rel.y, rel.z);
    // toMatrix@4363
    rel.x = rel.x * this.getRotation().toMatrix(null)._11 + rel.y * this.getRotation().toMatrix(null)._21 + rel.z * this.getRotation().toMatrix(null)._31 + this.getRotation().toMatrix(null)._41;
    rel.y = rel.x * this.getRotation().toMatrix(null)._12 + rel.y * this.getRotation().toMatrix(null)._22 + rel.z * this.getRotation().toMatrix(null)._32 + this.getRotation().toMatrix(null)._42;
    rel.z = rel.x * this.getRotation().toMatrix(null)._13 + rel.y * this.getRotation().toMatrix(null)._23 + rel.z * this.getRotation().toMatrix(null)._33 + this.getRotation().toMatrix(null)._43;
    rel.x = rel.x + this.x;
    rel.y = rel.y + this.y;
    rel.z = rel.z + this.z;
    return rel;
  }

  function getServerLocalPosition(_: h3d.VectorImpl): h3d.VectorImpl {
    glob = new h3d.VectorImpl@664(glob.x, glob.y, glob.z);
    glob.x = glob.x - this.x;
    glob.y = glob.y - this.y;
    glob.z = glob.z - this.z;
    // toMatrix@4363
    // getInverse@4173
    glob.x = glob.x * this.getRotation().toMatrix(null).getInverse(null)._11 + glob.y * this.getRotation().toMatrix(null).getInverse(null)._21 + glob.z * this.getRotation().toMatrix(null).getInverse(null)._31 + this.getRotation().toMatrix(null).getInverse(null)._41;
    glob.y = glob.x * this.getRotation().toMatrix(null).getInverse(null)._12 + glob.y * this.getRotation().toMatrix(null).getInverse(null)._22 + glob.z * this.getRotation().toMatrix(null).getInverse(null)._32 + this.getRotation().toMatrix(null).getInverse(null)._42;
    glob.z = glob.x * this.getRotation().toMatrix(null).getInverse(null)._13 + glob.y * this.getRotation().toMatrix(null).getInverse(null)._23 + glob.z * this.getRotation().toMatrix(null).getInverse(null)._33 + this.getRotation().toMatrix(null).getInverse(null)._43;
    return glob;
  }

  function getCameraInfo(_: hrt.prefab.l3d.CameraSyncObject): ui.input.CameraInfo {
    // getAbsPos@3919
    // clone@4182
    var camAbsPos = camera.getAbsPos().clone();
    var cameraInfo = new ui.input.CameraInfo@2260();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    cameraInfo.position = new h3d.VectorImpl@664(camAbsPos._41 - get_value(st.$State.CURRENT_MODE).0.s3d.x, camAbsPos._42 - get_value(st.$State.CURRENT_MODE).0.s3d.y, camAbsPos._43 - get_value(st.$State.CURRENT_MODE).0.s3d.z);
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(camAbsPos._11, camAbsPos._12, camAbsPos._13), new h3d.VectorImpl@664(camAbsPos._31, camAbsPos._32, camAbsPos._33));
    cameraInfo.rotation = q;
    cameraInfo.fov = camera.fovY;
    cameraInfo.far = camera.zFar;
    cameraInfo.near = camera.zNear;
    return cameraInfo;
  }

  function getTargetCameraInfo(_: <none>): ui.input.CameraInfo {
    var cameraObj = null;
    cameraObj = if (name != null) {
      // check@14
      if (hrt.prefab.l3d.$CameraSyncObject.check(this.obj.cullingCollider(name))) {
        this.obj.cullingCollider(name);
      } else {
        null;
      };
    } else {
      // closure : <none>@20958
      // find@3897
      this.obj.find((c: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.l3d.$CameraSyncObject.check(c)) {
        }
        return null;
      });
    };
    if (cameraObj == null) {
      return null;
    }
    // getCameraInfo@5633
    return this.getCameraInfo(cameraObj);
  }

  function init() {
    // init@5366
    this.init();
    this.initElements();
  }

  function initCullingCollider(_: h3d.scene.Object) {
    if (o.x != 0) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.x = 0;
    if (o.y != 0) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.y = 0;
    if (o.z != 0) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.z = 0;
    // closure : <none>@20959
    // recursiveInitCullingCollider@5383
    this.recursiveInitCullingCollider(o, (c: h3d.scene.Object) -> {
      // isOfType@387
      if (!isOfType(c, hrt.prefab.fx.$FXAnimation)) {
        // isOfType@387
      }
      if (!isOfType(c, h3d.scene.$Skin)) {
      }
      return false;
    });
    if (o.x != this.x) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.x = this.x;
    if (o.y != this.y) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.y = this.y;
    if (o.z != this.z) {
      if (true) {
        o.flags = o.flags || 1;
      } else {
        o.flags = o.flags && 1 ^ -1;
      }
      if (true) {
        if (o.flags && 131072 != 0) {
          o.flags = o.flags || 262144;
        }
      }
    }
    o.z = this.z;
  }

  function onCdbReload() {
    // onCdbReload@5067
    this.onCdbReload();
    this.initElements();
  }

  function initElements() {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        if (!this.isCurrentServer()) {
          return;
        }
        if (this.elements == null) {
          // alloc_array@333
          // <none>@334
          if (<none>(alloc_array([missing expr], 0)) == null) {
          }
          // set_elements@5684
        }
        while (true) {
          // remove@74
          if (this.elements.array.remove(null)) {
            if (this.elements.obj != null) {
            }
          }
          if (!this.elements.array.remove(null)) {
            break;
          }
        }
      case 1:
        if (this.elements == null) {
          this.__host = null;
          // alloc_array@333
          // <none>@334
          if (<none>(alloc_array([missing expr], 0)) == null) {
          }
          // set_elements@5684
          this.__host = this.__host;
        }
    }
    var existing = new haxe.ds.StringMap@137();
    if (this.elements == null) {
    }
    while (this.elements.array.length > 0) {
      reg22++;
      if (this.elements.array.length <= 0) {
        var e = null;
      }
      e = this.elements.array.array[0];
      // get@532
      var el = existing.get(e.kind);
      if (el == null) {
        // alloc_array@333
        // <none>@334
        el = <none>(alloc_array([missing expr], 0));
        // set@533
        existing.set(e.kind, el);
      }
      // push@64
    }
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        // alloc_array@333
        // <none>@334
        var elements = <none>(alloc_array([missing expr], 0));
        if (this.setup == null) {
        }
        while (this.setup.elements.length > 0) {
          if (this.setup.elements.length <= 0) {
            e = null;
          }
          e = this.setup.elements.array[0];
          0++;
          if (e.flags && 1 << 2 == 0) {
          }
          if (e.flags && 1 << 8 != 0) {
            continue;
          }
          // get@532
          el = existing.get(e.id);
          if (el != null) {
            if (el.length > 0) {
              // shift@66
              e = el.shift();
              // push@64
              continue;
            }
          }
          // create@10543
          e = create(e.id, e.prefab, reg1);
          // push@64
        }
        var changed = false;
        if (this.elements != null) {
        }
        if (this.elements.array.length != elements.length) {
          changed = true;
        } else {
          while (elements.length > 0) {
            var i = 0;
            i++;
            if (elements.length <= i) {
            }
            if (this.elements.array.length <= i) {
            }
            if (elements.array[i] != this.elements.array.array[i]) {
              changed = true;
              break;
            }
          }
        }
        if (changed) {
          if (elements == null) {
          }
          // set_elements@5684
        }
        while (elements.length > 0) {
          if (elements.length <= 0) {
            e = null;
          }
          e = elements.array[0];
          0++;
          if (e.status == null) {
            e.<field92>();
          }
          // syncVars@9681
          e.syncVars();
        }
        // iterator@537
        el = existing.iterator();
        while (el.hasNext()) {
          el = el.next();
          while (el.length > 0) {
            if (el.length <= 0) {
              e = null;
            }
            e = el.array[0];
            0++;
            // remove@5078
            e.remove();
          }
        }
      case 1:
        if (this.obj == null) {
          return;
        }
        // alloc_array@333
        // <none>@334
        var newElts = <none>(alloc_array([missing expr], 0));
        if (this.elementsLocalContext == null) {
          this.elementsLocalContext = new logic.script.LocalContext@1012(reg1);
        }
        if (this.setup == null) {
        }
        while (this.setup.elements.length > 0) {
          if (this.setup.elements.length <= 0) {
            var elt = null;
          }
          elt = this.setup.elements.array[0];
          0++;
          if (elt.flags && 1 << 2 != 0) {
            continue;
          }
          // get@532
          el = existing.get(elt.id);
          if (el != null) {
          }
          if (el.length == 0) {
            if (elt.flags && 1 << 8 != 0) {
              // create@10543
              e = create(elt.id, elt.prefab, reg1);
              this.__host = null;
              // push@64
              if (this.elements.obj != null) {
              }
              this.__host = this.__host;
              // alloc_array@333
              alloc_array([missing expr], 1)[0] = e;
              // <none>@334
              el = <none>(alloc_array([missing expr], 1));
              break;
            }
            // string@388
            // __add__@21
            // __add__@21
            if (elt.id == null) {
            }
            // __add__@21
            new dynobj@10325()["fileName"] = "src/ent/Building.hx";
            new dynobj@10325()["lineNumber"] = 289;
            new dynobj@10325()["className"] = "ent.Building";
            new dynobj@10325()["methodName"] = "initElements";
            trace("Missing element " + string(reg1) + "#" + elt.id);
            continue;
          }
          // shift@66
          e = el.shift();
          if (e.inf == null) {
            return;
          }
          // locatePrefab@5436
          var obj = reg1.locatePrefab(elt.prefab);
          if (obj == null) {
            e.<field99>();
            continue;
          }
          if (obj != null) {
            var p = obj.parent;
          }
          p = null;
          while (p != null) {
            if (p.flags && 2 == 0) {
              break;
            }
            p = p.parent;
          }
          if (p != null) {
            e.<field99>();
            continue;
          }
          e.<field98>(obj, elt.prefab);
          // push@64
        }
        while (newElts.length > 0) {
          if (newElts.length <= 0) {
            e = null;
          }
          e = newElts.array[0];
          0++;
          // alloc_array@333
          // <none>@334
          // alloc@626
          // call@9789
        }
    }
  }

  function getElement(_: <none>): ent.Element {
    if (this.elements == null) {
      return null;
    }
    if (this.elements == null) {
    }
    while (this.elements.array.length > 0) {
      reg8++;
      if (this.elements.array.length <= 0) {
        var e = null;
      }
      e = this.elements.array.array[0];
      if (e.kind == kind) {
        return e;
      }
    }
    return null;
  }

  function initObject() {
    // initObject@5380
    this.initObject();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    get_value(st.$State.CURRENT_MODE).0.physics.dirty = true;
    this.lastVisibilityState = -1;
    if (this.setup == null) {
    }
    // getSystemPositions@11741
    while (this.setup.getSystemPositions(5, null, null).length > 0) {
      if (this.setup.getSystemPositions(5, null, null).length <= 0) {
        var n = null;
      }
      n = this.setup.getSystemPositions(5, null, null).array[0];
      0++;
      // locatePrefab@5436
      var obj = this.locatePrefab(n);
      if (obj == null) {
        continue;
      }
      obj.flags = obj.flags && 2 ^ -1;
      // isOfType@387
      if (isOfType(n, hrt.prefab.l3d.$Polygon)) {
        // check@14
        if (h3d.scene.$Mesh.check(obj)) {
          var mesh = obj;
        }
        mesh = null;
        if (mesh == null) {
          // thrown@23
          throw thrown("Not a mesh")
        }
        // isConvex@20984
        if (isConvex(n)) {
          // getPolygonBounds@20975
          var polyPoints = n.getPolygonBounds();
          // generateExtrudedPlane@20985
          // set_primitive@4405
        }
        // splitToConvex@20986
        var convexes = splitToConvex(n);
        while (convexes.length > 0) {
          if (convexes.length <= 0) {
            var convex = null;
          }
          convex = convexes.array[0];
          var i = 0;
          i++;
          // generateExtrudedPlane@20985
          var prim = generateExtrudedPlane(convex, $Const.PersonaCollisionMinimumDepth * 3);
          var mesh2 = new h3d.scene.Mesh@794(prim, mesh.material, null);
          // itos@24
          // __alloc__@16
          // __add__@21
          mesh2.name = "_convex_" + i;
          mesh2.flags = mesh2.flags && 2 ^ -1;
          // addChild@3909
          obj.addChild(mesh2);
        }
        // set_primitive@4405
        obj.flags = obj.flags || 2;
      }
    }
    if (this.setup == null) {
    }
    // getSystemPositions@11741
    while (this.setup.getSystemPositions(19, null, null).length > 0) {
      if (this.setup.getSystemPositions(19, null, null).length <= 0) {
        n = null;
      }
      n = this.setup.getSystemPositions(19, null, null).array[0];
      0++;
      // locatePrefab@5436
      obj = this.locatePrefab(n);
      if (obj != null) {
        obj.flags = obj.flags && 2 ^ -1;
      }
    }
    if (this.setup == null) {
    }
    // getSystemPositions@11741
    while (this.setup.getSystemPositions(14, null, null).length > 0) {
      if (this.setup.getSystemPositions(14, null, null).length <= 0) {
        n = null;
      }
      n = this.setup.getSystemPositions(14, null, null).array[0];
      0++;
      // locatePrefab@5436
      obj = this.locatePrefab(n);
      if (obj != null) {
        obj.flags = obj.flags && 2 ^ -1;
      }
    }
    if (this.setup == null) {
    }
    // getSystemPositions@11741
    while (this.setup.getSystemPositions(15, null, null).length > 0) {
      if (this.setup.getSystemPositions(15, null, null).length <= 0) {
        n = null;
      }
      n = this.setup.getSystemPositions(15, null, null).array[0];
      0++;
      // locatePrefab@5436
      obj = this.locatePrefab(n);
      if (obj != null) {
        obj.flags = obj.flags && 2 ^ -1;
      }
    }
    if (this.setup == null) {
    }
    // getSystemPositions@11741
    while (this.setup.getSystemPositions(13, null, null).length > 0) {
      if (this.setup.getSystemPositions(13, null, null).length <= 0) {
        n = null;
      }
      n = this.setup.getSystemPositions(13, null, null).array[0];
      0++;
      // locatePrefab@5436
      obj = this.locatePrefab(n);
      if (obj != null) {
        obj.flags = obj.flags && 2 ^ -1;
      }
    }
    // check@14
    if (ent.b.$InstanceEntrance.check(this)) {
    }
    var ceilingActive = if (null != null) {
      true;
    } else {
      false;
    };
    if (this.setup == null) {
    }
    // getSystemPositions@11741
    while (this.setup.getSystemPositions(20, null, null).length > 0) {
      if (this.setup.getSystemPositions(20, null, null).length <= 0) {
        var elevatorPrefab = null;
      }
      elevatorPrefab = this.setup.getSystemPositions(20, null, null).array[0];
      0++;
      // locatePrefab@5436
      var elevator = this.locatePrefab(elevatorPrefab);
      var ceiling = new gfx.Ceiling@2333(elevator);
      // set@13336
      ceiling.set(ceilingActive);
    }
    this.landableObjs = null;
    if (this.setup == null) {
    }
    // getSystemPositions@11741
    while (this.setup.getSystemPositions(5, null, null).length > 0) {
      if (this.setup.getSystemPositions(5, null, null).length <= 0) {
        var po = null;
      }
      po = this.setup.getSystemPositions(5, null, null).array[0];
      0++;
      var sp = po.props;
      if (sp != null) {
      }
      if (null != null) {
        if (null.flags && 1 << 1 != 0) {
        }
        var landable = false;
      }
      landable = null;
      if (landable) {
        // locatePrefab@5436
        var o = this.locatePrefab(po);
        if (o != null) {
          if (this.landableObjs == null) {
            this.landableObjs = new haxe.ds.ObjectMap@347();
          }
          // set@2567
          this.landableObjs.set(o, true);
        }
      }
    }
    if (this.planet != null) {
      // getBounds@5385
      // add@7329
      this.planet.query.add(this, this.getBounds(null), this.rotation);
      // update@7331
      this.planet.query.update();
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var materialRec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@20988
    if (materialRec.length <= 0) {
      // __expand@84
      materialRec.__expand(0);
    }
    materialRec.array[0] = materialRec.<none>;
    if (this.obj != null) {
      if (materialRec.length <= 0) {
      }
      materialRec.array[0](this.obj);
    }
    this.exteriorObj = this.obj.cullingCollider("exterior");
    this.impostorObj = this.obj.cullingCollider("impostor");
    this.commonObj = this.obj.cullingCollider("common");
    this.interiorObj = this.obj.cullingCollider("interior");
    this.obj.flags = this.obj.flags && 8192 ^ -1;
    // syncVisibility@5642
    this.syncVisibility();
  }

  function initHud(_: h2d.Object) {
    // initHud@5400
    this.initHud(content);
    if (this.hud != null) {
      if (this.planet != null) {
        // getBounds@5385
        var b = this.getBounds(null);
        // get_system@5483
        if (this.get_system() != this.planet.res()) {
          // get_system@5483
          // get_system@5483
          // get_system@5483
        }
      } else {
        // math_sqrt@15808
      }
    } else {
      // math_sqrt@15808
    }
    var offset.x = this.get_system().x - this.planet.res().x - this.planet.x * 1 / math_sqrt(0) * 1 / math_sqrt(0) * b.zMax;
    var offset.y = this.get_system().y - this.planet.res().y - this.planet.y * 1 / math_sqrt(0) * 1 / math_sqrt(0) * b.zMax;
    var offset.z = this.get_system().z - this.planet.res().z - this.planet.z * 1 / math_sqrt(0) * 1 / math_sqrt(0) * b.zMax;
    this.hud.offsetX = offset.x;
    this.hud.offsetY = offset.y;
    this.hud.offsetZ = offset.z;
    this.hud.cameraRelative = true;
  }

  function syncVisibility() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    if (get_value(st.$State.CURRENT_MODE).0.ctrl != null) {
    }
    var indoor = if (!get_value(st.$State.CURRENT_MODE).0.ctrl.currentInput()) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // isDocked@4947
      get_value(st.$State.CURRENT_MODE).0.isDocked(this);
    } else {
      true;
    };
    var visDist = $Const.DistanceImpostor;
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
    var distSq = this.x + get_value(st.$State.CURRENT_MODE).0.s3d.x - get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.x * this.x + get_value(st.$State.CURRENT_MODE).0.s3d.x - get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.x + this.y + get_value(st.$State.CURRENT_MODE).0.s3d.y - get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.y * this.y + get_value(st.$State.CURRENT_MODE).0.s3d.y - get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.y + this.z + get_value(st.$State.CURRENT_MODE).0.s3d.z - get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.z * this.z + get_value(st.$State.CURRENT_MODE).0.s3d.z - get_value(st.$State.CURRENT_MODE).0.s3d.camera.pos.z;
    if (this.impostorObj != null) {
    }
    var useImpostor = if (!indoor) {
      true;
    } else {
      false;
    };
    var st = if (indoor) {
      1;
    } else {
      if (!useImpostor) {
        2;
      } else {
        3;
      };
    };
    if (st == this.lastVisibilityState) {
      return;
    }
    if (!indoor) {
    }
    if (!useImpostor) {
    }
    if (this.exteriorObj != null) {
      if (false) {
        this.exteriorObj.flags = this.exteriorObj.flags || 2;
      } else {
        this.exteriorObj.flags = this.exteriorObj.flags && 2 ^ -1;
      }
      if (!false) {
        this.exteriorObj.flags = this.exteriorObj.flags || 1024;
      } else {
        this.exteriorObj.flags = this.exteriorObj.flags && 1024 ^ -1;
      }
    }
    if (this.commonObj != null) {
      if (!useImpostor) {
        this.commonObj.flags = this.commonObj.flags || 2;
      } else {
        this.commonObj.flags = this.commonObj.flags && 2 ^ -1;
      }
      if (useImpostor) {
        this.commonObj.flags = this.commonObj.flags || 1024;
      } else {
        this.commonObj.flags = this.commonObj.flags && 1024 ^ -1;
      }
    }
    if (this.interiorObj != null) {
      if (indoor) {
        this.interiorObj.flags = this.interiorObj.flags || 2;
      } else {
        this.interiorObj.flags = this.interiorObj.flags && 2 ^ -1;
      }
      if (!indoor) {
        this.interiorObj.flags = this.interiorObj.flags || 1024;
      } else {
        this.interiorObj.flags = this.interiorObj.flags && 1024 ^ -1;
      }
    }
    if (this.impostorObj != null) {
      if (useImpostor) {
        this.impostorObj.flags = this.impostorObj.flags || 2;
      } else {
        this.impostorObj.flags = this.impostorObj.flags && 2 ^ -1;
      }
      if (!useImpostor) {
        this.impostorObj.flags = this.impostorObj.flags || 1024;
      } else {
        this.impostorObj.flags = this.impostorObj.flags && 1024 ^ -1;
      }
    }
    if (indoor) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      get_value(st.$State.CURRENT_MODE).0.computeStatic = true;
    }
    this.lastVisibilityState = st;
    this.initElements();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    get_value(st.$State.CURRENT_MODE).0.physics.dirty = true;
  }

  function update(_: Float) {
    // update@5406
    this.update(dt);
    if (this.obj == null) {
      return;
    }
    // syncVisibility@5642
    this.syncVisibility();
  }

  function getSize(): Float {
    return 0;
  }

  function getStorageConfig(): hl.types.ArrayObj {
    return null;
  }

  function hasStorageAccess(p: st.Storage, kind: st.Player, _: other): Bool {
    if (this.allowAccess(p)) {
      if (p.currentShip != null) {
      }
      // rawDistance@5420
    }
    return false;
  }

  function hasPhysics(): Bool {
    return true;
  }

  function registerPhysics(modeMesh: logic.CollisionManager, _: Bool) {
    // registerPhysics@5440
    this.registerPhysics(physics, modeMesh);
    if (modeMesh) {
      if (this.batcher != null) {
        // toMatrix@4363
        this.getRotation().toMatrix(null)._41 = this.x;
        this.getRotation().toMatrix(null)._42 = this.y;
        this.getRotation().toMatrix(null)._43 = this.z;
        var sysMat = this.getRotation().toMatrix(null);
        while (this.batcher.physics.length > 0) {
          if (this.batcher.physics.length <= 0) {
            var b = null;
          }
          b = this.batcher.physics.array[0];
          0++;
          while (b.shapes.length > 0) {
            if (b.shapes.length <= 0) {
              var s = null;
            }
            s = b.shapes.array[0];
            0++;
            var shapeSysMat = new h3d.MatrixImpl@649();
            // multiply@4170
            shapeSysMat.multiply(b.relPos, sysMat);
            // appendShape@5350
          }
        }
      }
    }
    if (this.elements == null) {
    }
    while (this.elements.array.length > 0) {
      reg11++;
      if (this.elements.array.length <= 0) {
        var element = null;
      }
      element = this.elements.array.array[0];
      // appendPhysics@5438
      element.appendPhysics(physics);
    }
  }

  function getTitle(): <none> {
    return this.getName();
  }

  function getAttribute(_: <none>): Float {
    // get@20993
    var calc = get(attr);
    // getBaseAttribute@20668
    if (getBaseAttribute(this.inf, attr, null) != 0) {
      calc.tot = calc.tot + getBaseAttribute(this.inf, attr, null);
      calc.max = getBaseAttribute(this.inf, attr, null);
      calc.count++;
      calc.count = calc.count;
    }
    // get_value@20990
    return calc.get_value();
  }

  function getHeatProduction(): Float {
    return 0;
  }

  function hasFlag(_: Int): Bool {
    if (this.configFlags && 1 << f != 0) {
    }
    return false;
  }

  function isType(_: <none>): Bool {
    // get_type@1433
    var tb = get_type(this.inf);
    while (tb != null) {
      if (tb.id == t) {
        return true;
      }
      // get_parent@1599
      tb = get_parent(tb);
    }
    return false;
  }

  function hasTag(_: <none>): Bool {
    // _hasTag@20645
    return _hasTag(this.inf, t);
  }

  function getTag(opt: Int, _: other): <none> {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    // _getTag@20646
    return _getTag(this.inf, g, opt);
  }

  function getName(): <none> {
    if (this.soInf != null) {
    }
    if (null != null) {
      return null;
    }
    return this.inf.name;
  }

  function set_iid(_: other): other {
    if (this.iid != k) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    this.iid = k;
    // get@1423
    this.inf = get(this.iid);
    if (this.inf.props.building != null) {
    }
    this.configFlags = null;
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // resolveClass@5697
      if (resolveClass(this.inf.id) != null) {
        // isOfType@387
        if (!isOfType(this, resolveClass(this.inf.id))) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
          } else {
            // thrown@23
            throw thrown("Can't access server on client")
          }
          if (this == null) {
          } else {
            if (this. == null) {
              this. = this;
            }
          }
          // upgradeClass@12973
          get_value(st.$State.CURRENT_MODE).0.db.upgradeClass(this, resolveClass(this.inf.id));
        }
      }
    }
    return k;
  }

  function canConsume(qty: st.ItemBase, storageId: Int, isDrone: other, _: other): Bool {
    isDrone = if (isDrone == null) {
      false;
    } else {
      isDrone;
    };
    var sc = this.getStorageConfig();
    if (sc == null) {
      return false;
    }
    if (storageId == null) {
      while (sc.length > 0) {
        if (sc.length <= 0) {
          var c = null;
        }
        c = sc.array[0];
        0++;
        if (isDrone) {
        }
        // allowItem@5659
        if (this.allowItem(item, c.allowOutput)) {
          // consumableCount@7141
          qty = qty - c.s.consumableCount(item);
          if (qty <= 0) {
            return true;
          }
        }
      }
      return false;
    }
    c = if (sc.length <= storageId) {
      null;
    } else {
      sc.array[storageId];
    };
    if (isDrone) {
    }
    // allowItem@5659
    if (this.allowItem(item, c.allowOutput)) {
      // consumableCount@7141
      if (qty <= c.s.consumableCount(item)) {
      }
      return false;
    }
    return false;
  }

  function allowItem(filter: st.ItemBase, _: other): Bool {
    if (filter == null) {
      return false;
    }
    switch (filter.constructorIndex) {
      default:
        return false;
        return true;
        return false;
        var kl = filter.0;
        // getKind@6667
        // indexOf@75
        if (0 <= kl.indexOf(item.getKind(), null)) {
        }
        return false;
        var t = filter.0;
        // isType@6650
        return item.isType(t);
        var a = filter.0;
        // hasAttribute@6679
        return item.hasAttribute(a);
        t = filter.0;
        // hasTag@6651
        return item.hasTag(t);
    }
  }

  function canStore(qty: st.ItemBase, storageId: Int, isDrone: other, _: other): Bool {
    isDrone = if (isDrone == null) {
      false;
    } else {
      isDrone;
    };
    if (storageId == null) {
      while (this.getStorageConfig().length > 0) {
        if (this.getStorageConfig().length <= 0) {
          var c = null;
        }
        c = this.getStorageConfig().array[0];
        0++;
        if (isDrone) {
        }
        // allowItem@5659
        if (this.allowItem(item, c.allowInput)) {
          qty = qty - c.s.<field48>(item);
          if (qty <= 0) {
            return true;
          }
        }
      }
      return false;
    }
    c = if (this.getStorageConfig().length <= storageId) {
      null;
    } else {
      this.getStorageConfig().array[storageId];
    };
    if (isDrone) {
    }
    // allowItem@5659
    if (this.allowItem(item, c.allowInput)) {
      if (qty <= c.s.<field48>(item)) {
      }
      return false;
    }
    return false;
  }

  function store(qty: st.ItemBase, storageId: Int, isDrone: other, _: other): Bool {
    isDrone = if (isDrone == null) {
      false;
    } else {
      isDrone;
    };
    if (0 > qty) {
      // thrown@23
      throw thrown("assert")
    }
    // canStore@5660
    if (!canStore(this, item, qty, storageId, isDrone)) {
      return false;
    }
    if (storageId == null) {
      while (this.getStorageConfig().length > 0) {
        if (this.getStorageConfig().length <= 0) {
          var c = null;
        }
        c = this.getStorageConfig().array[0];
        0++;
        if (reg11) {
        }
        // allowItem@5659
        if (this.allowItem(item, c.allowInput)) {
          var q = c.s.<field48>(item);
          if (qty <= q) {
            // store@7144
            c.s.store(item, qty);
            return true;
          }
          // store@7144
          c.s.store(item, q);
          qty = reg14 - reg19;
        }
      }
      // thrown@23
      throw thrown("assert")
    }
    c = if (this.getStorageConfig().length <= storageId) {
      null;
    } else {
      this.getStorageConfig().array[storageId];
    };
    if (reg11) {
    }
    // allowItem@5659
    if (this.allowItem(item, c.allowInput)) {
      // store@7144
      c.s.store(item, qty);
      return true;
    }
    return false;
  }

  function consume(qty: st.ItemBase, storageId: Int, isDrone: other, _: other): Bool {
    isDrone = if (isDrone == null) {
      false;
    } else {
      isDrone;
    };
    if (0 > qty) {
      // thrown@23
      throw thrown("assert")
    }
    // canConsume@5658
    if (!canConsume(this, item, qty, storageId, isDrone)) {
      return false;
    }
    if (storageId == null) {
      while (this.getStorageConfig().length > 0) {
        if (this.getStorageConfig().length <= 0) {
          var c = null;
        }
        c = this.getStorageConfig().array[0];
        0++;
        if (reg11) {
        }
        // allowItem@5659
        if (this.allowItem(item, c.allowOutput)) {
          // consumableCount@7141
          var q = c.s.consumableCount(item);
          if (qty <= q) {
            // consume@7145
            c.s.consume(item, qty);
            return true;
          }
          // consume@7145
          c.s.consume(item, q);
          qty = reg14 - reg19;
        }
      }
      // thrown@23
      throw thrown("assert")
    }
    c = if (this.getStorageConfig().length <= storageId) {
      null;
    } else {
      this.getStorageConfig().array[storageId];
    };
    if (reg11) {
    }
    // allowItem@5659
    if (this.allowItem(item, c.allowOutput)) {
      // consume@7145
      c.s.consume(item, qty);
      return true;
    }
    return false;
  }

  function playerStore__impl(qty: st.ItemBase, storageId: Int, _: other): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // canStore@5660
    if (canStore(this, item, qty, storageId, null)) {
      // tryConsume@7146
      if (p.storage.tryConsume(item, qty)) {
        // store@5661
        return store(this, item, reg6, storageId, null);
      }
    }
    return false;
  }

  function playerTake__impl(qty: st.ItemBase, storageId: Int, _: other): Bool {
    // getPlayer@5073
    var p = this.getPlayer();
    // consume@5662
    if (consume(this, item, qty, storageId, null)) {
      // store@7144
      p.storage.store(item, qty);
      return true;
    }
    return false;
  }

  function getModel(): hxd.res.Resource {
    if (this.inf.visual.model == null) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown(string(this) + " is missing model")
    }
    // load@14468
    return load(this.inf.visual.model);
  }

  function syncPosition() {
    // syncPosition@5388
    this.syncPosition();
    if (this.obj != null) {
      // setRotationQuat@3953
      this.obj.setRotationQuat(this.getRotation());
    }
  }

  function onRemove() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      if (this.planet != null) {
        // remove@7330
      }
      if (this.databaseFlags && 2 != 0) {
        // setOrbit@5624
        setOrbit(this, null, null, null, null);
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.planet != null) {
        // remove@74
        if (this.planet.groundBuildings.array.remove(this)) {
          if (this.planet.groundBuildings.obj != null) {
          }
        }
      }
    }
    // onRemove@5431
    this.onRemove();
  }

  function getDockPos(access: ent.Ship, _: other): other {
    // from@19646
    // getSystemPositionOrient@5628
    var pos = this.getSystemPositionOrient(1, from([unknown enum variant]));
    if (pos == null) {
      return {qw: 1, qx: 0, qy: 0, qz: 0, x: this.x, y: this.y, z: this.z};
    }
    // math_sqrt@15808
    // thrown@23
    throw thrown("assert")
    return pos;
  }

  function getUndockPos(access: ent.Ship, _: other): other {
    return this.getDockPos(ship, access);
  }

  function getUndockThrust(): Float {
    return 0;
  }

  function get2dCoordinates(_: h3d.VectorImpl): h2d.col.PointImpl {
    if (this.planet == null) {
      return new h2d.col.PointImpl@447(p.y - this.y, -p.x - this.x);
    }
    var pp.x = this.planet.x;
    var pp.y = this.planet.y;
    var pp.z = this.planet.z;
    var rot = this.getRotation();
    // initDirection@4347
    rot.initDirection(new h3d.VectorImpl@664(2 * rot.x * rot.z + rot.y * rot.w, 2 * rot.y * rot.z - rot.x * rot.w, 1 - 2 * rot.x * rot.x + rot.y * rot.y), new h3d.VectorImpl@664(1 - 2 * rot.y * rot.y + rot.z * rot.z, 2 * rot.x * rot.y + rot.z * rot.w, 2 * rot.x * rot.z - rot.y * rot.w));
    rot.x = -rot.x;
    rot.y = -rot.y;
    rot.z = -rot.z;
    // rawDistance@5420
    var r = this.rawDistance(this.planet);
    // math_atan2@16707
    var a = math_atan2(1, r);
    p = new h3d.VectorImpl@664(p.x - pp.x, p.y - pp.y, p.z - pp.z);
    // toMatrix@4363
    p.x = p.x * rot.toMatrix(null)._11 + p.y * rot.toMatrix(null)._21 + p.z * rot.toMatrix(null)._31 + rot.toMatrix(null)._41;
    p.y = p.x * rot.toMatrix(null)._12 + p.y * rot.toMatrix(null)._22 + p.z * rot.toMatrix(null)._32 + rot.toMatrix(null)._42;
    p.z = p.x * rot.toMatrix(null)._13 + p.y * rot.toMatrix(null)._23 + p.z * rot.toMatrix(null)._33 + rot.toMatrix(null)._43;
    if (p.x * p.x + p.y * p.y + p.z * p.z == 0) {
      return new h2d.col.PointImpl@447(0, 0);
    }
    // math_sqrt@15808
    var sph.x = math_sqrt(p.x * p.x + p.y * p.y + p.z * p.z);
    // math_acos@16705
    var sph.y = math_acos(p.z / sph.x);
    // math_atan2@16707
    var sph.z = math_atan2(p.y, p.x);
    return new h2d.col.PointImpl@447(-sph.y - 1.5707963267948966 / a, -sph.z / a);
  }

  function getCLID(): Int {
    return ent.$Building.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // addInt64@5123
    __ctx.addInt64(this.iid);
    // serialize@5505
    this.serialize(__ctx);
    // doSerialize@5700
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5506
    var schema = this.getSerializeSchema(true);
    // unshift@71
    schema.fieldsNames.unshift("iid");
    // unshift@71
    schema.fieldsTypes.unshift([unknown enum variant]);
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(ent.$Building.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5507
    this.markReferences(mark, from);
    if (this.elements != null) {
      if (this.elements == null) {
      }
      while (this.elements.array.length > 0) {
        reg5++;
        if (this.elements.array.length <= 0) {
          var __val = null;
        }
        __val = this.elements.array.array[0];
        if (__val != null) {
          __val.__bits1(mark, from);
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
    // clearReferences@5508
    this.clearReferences(mark);
    var __arr = this.elements;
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
          __val.__bits2(mark);
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@5452
    this.unserializeInit();
    this.lastVisibilityState = -1;
  }

  function unserialize(_: hxbit.Serializer) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_iid@5657
    // unserialize@5509
    this.unserialize(__ctx);
    // doUnserialize@5701
    doUnserialize(__ctx, this);
  }

  function __net_mark_iid(_: other): other {
    if (this.iid != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function get_networkPropIid(): Int {
    return 7;
  }

  function __net_mark_rotation(_: Float): Float {
    if (this.rotation != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    return v;
  }

  function get_networkPropRotation(): Int {
    return 8;
  }

  function __net_mark_elements(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.elements != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 9);
      }
    }
    return v;
  }

  function set_elements(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.elements != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 9);
      }
    }
    this.elements = v;
    return v;
  }

  function get_networkPropElements(): Int {
    return 9;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5515
        this.networkSetBitCond(b);
      case 7:
        // networkSetBit@5031
        this.networkSetBit(7);
      case 8:
        // networkSetBit@5031
        this.networkSetBit(8);
      case 9:
        // networkSetBit@5031
        this.networkSetBit(9);
    }
  }

  function dispatchSyncPosition() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 1);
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
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
        }
        return;
      }
    }
    // dispatchSyncPosition__impl@5626
    this.dispatchSyncPosition__impl();
  }

  function playerStore(qty: st.ItemBase, storageId: Int, onResult: other, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(2, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 2);
      // closure : <none>@20995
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>)) {
          continue;
        }
        if (item == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(qty);
        if (storageId == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addByte@5118
        this.__host.clients.array[0].ctx.addByte(1);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(storageId);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    // playerStore__impl@5663
    var _v = this.playerStore__impl(item, qty, storageId);
    if (onResult != null) {
    }
  }

  function playerTake(qty: st.ItemBase, storageId: Int, onResult: other, _: Function) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        var fieldName = this.networkGetName(3, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 3);
      // closure : <none>@20997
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>)) {
          continue;
        }
        if (item == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(qty);
        if (storageId == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        // addByte@5118
        this.__host.clients.array[0].ctx.addByte(1);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(storageId);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    // playerTake__impl@5664
    var _v = this.playerTake__impl(item, qty, storageId);
    if (onResult != null) {
    }
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5516
    this.networkFlush(ctx);
    if (b1 && 128 != 0) {
      // addInt64@5123
      ctx.addInt64(this.iid);
    }
    if (b1 && 256 != 0) {
      // addFloat@5124
      ctx.addFloat(this.rotation);
    }
    if (b1 && 512 != 0) {
      if (this.elements == null) {
      }
      if (this.elements.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.elements.array.length + 1);
        while (this.elements.array.length > 0) {
          if (this.elements.array.length <= 0) {
          }
          0++;
          if (this.elements.array.array[0] == null) {
          }
          if (this.elements.array.array[0]. == null) {
            this.elements.array.array[0]. = this.elements.array.array[0];
          }
          ctx.input(this.elements.array.array[0]);
        }
      }
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5517
    this.networkSync(ctx);
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // getInt64@362
      ctx.inPos = ctx.inPos + 8;
      var v1 = ctx.input.getInt64(ctx.inPos);
      // set_iid@5657
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 256 != 0) {
      this.__host.isSyncingProperty = 8;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_rotation@5616
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 512 != 0) {
      this.__host.isSyncingProperty = 9;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg16++;
          var e0 = ctx.usedStructs(ent.$Element, ent.$Element.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_elements@5684
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5518
    var mask = this.getVisibilityMask(groups) || 896;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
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
        // dispatchSyncPosition__impl@5626
        this.dispatchSyncPosition__impl();
      case 2:
        var item = null;
        var qty = null;
        var storageId = null;
        reg18++;
        __ctx.inPos = reg18;
        // get@351
        var v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // getInt@5133
        qty = __ctx.getInt();
        reg18++;
        __ctx.inPos = reg18;
        // get@351
        storageId = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          // getInt@5133
          __ctx.getInt();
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
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // playerStore__impl@5663
        var result = this.playerStore__impl(v0, qty, storageId);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
      case 3:
        item = null;
        qty = null;
        storageId = null;
        reg18++;
        __ctx.inPos = reg18;
        // get@351
        v0 = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@6700
          doUnserialize(__ctx);
        };
        // getInt@5133
        qty = __ctx.getInt();
        reg18++;
        __ctx.inPos = reg18;
        // get@351
        storageId = if (__ctx.input.get(__ctx.inPos) == 0) {
          null;
        } else {
          // getInt@5133
          __ctx.getInt();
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
        if (!this.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // playerTake__impl@5664
        result = this.playerTake__impl(v0, qty, storageId);
        // beginRPCResult@5295
        __clientResult.beginRPCResult();
        // addBool@5126
        __ctx.addBool(result);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PStruct("st.ItemBase");
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = PNull([unknown enum variant]);
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = PStruct("st.ItemBase");
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = PNull([unknown enum variant]);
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
    if (7 > id) {
      // networkGetName@5519
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "iid";
        return "rotation";
        return "elements";
        return "dispatchSyncPosition";
        return "playerStore";
        return "playerTake";
    }
  }
}

static function <none>(c: h3d.scene.Object): hrt.prefab.l3d.CameraSyncObject {
  // check@14
  if (hrt.prefab.l3d.$CameraSyncObject.check(c)) {
  }
  return null;
}

static function <none>(c: h3d.scene.Object): Bool {
  // isOfType@387
  if (!isOfType(c, hrt.prefab.fx.$FXAnimation)) {
    // isOfType@387
  }
  if (!isOfType(c, h3d.scene.$Skin)) {
  }
  return false;
}

static function <none>(o: hl.types.ArrayObj, _: h3d.scene.Object) {
  // isOfType@387
  if (!isOfType(reg1, h3d.scene.$Skin)) {
    while (reg1.children(null, false).length > 0) {
      if (reg1.children(null, false).length <= 0) {
        var m = null;
      }
      m = reg1.children(null, false).array[0];
      0++;
      // set_staticShadows@4573
    }
  }
  while (reg1.children.length > 0) {
    if (reg1.children.length <= 0) {
      var c = null;
    }
    c = reg1.children.array[0];
    0++;
    if (o.length <= 0) {
    }
    o.array[0](c);
  }
}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg7++;
  reg1.inPos = reg7;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
  }
  return true;
}

static function <none>(_: Function, _: hxbit.NetworkSerializer) {}

static function <none>(__ctx: Function, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg7++;
  reg1.inPos = reg7;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx != null) {
  }
  return true;
}

