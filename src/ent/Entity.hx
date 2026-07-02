// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class ent.Entity>

class ent.$Entity extends hl.Class {
  var EMPTY_BOUNDS: h3d.col.Bounds;
  var NULL_ANIM: hxd.res.Any;
  var __clid: Int;

  dynamic function createObjectFromModel(): h3d.scene.Object {
    if (model == null) {
      // thrown@23
      throw thrown("No model defined")
    }
    // check@14
    var any = if (hxd.res.$Any.check(model)) {
      model;
    } else {
      null;
    };
    var obj = null;
    if (any != null) {
      // get_extension@3432
      if (any.entry.get_extension() != null) {
        if (any.entry.get_extension().length == 3) {
          // string_compare@2484
        }
      }
      if (string_compare(any.entry.get_extension().bytes, "fbx", any.entry.get_extension().length) != 0) {
        if (any.entry.get_extension() != null) {
          if (any.entry.get_extension().length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(any.entry.get_extension().bytes, "prefab", any.entry.get_extension().length) != 0) {
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Unsupported model " + string(any))
        // toModel@11784
        model = any.toModel();
        // loadModel@13674
        obj = $Game._inst.cache.loadModel(model);
      } else {
        // toPrefab@11790
        model = any.toPrefab();
        obj = new h3d.scene.Object@653(null);
        // loadPrefab@13681
      }
    }
    return obj;
  }

  dynamic function doSerialize(__this: ent.Entity) {
    // addFloat@5124
    __ctx.addFloat(__this.x);
    // addFloat@5124
    __ctx.addFloat(__this.y);
    // addFloat@5124
    __ctx.addFloat(__this.z);
    if (!__ctx.forSave) {
      // addInt@5121
      __ctx.addInt(__this.instanceID);
    }
  }

  dynamic function __constructor__(_: shiro.db.State) {
    this.dirtyBounds = true;
    this.outlineSize = 1;
    this.baseAnimSpeed = 1;
    this.inWorldDistance = 0;
    // __constructor__@5334
    __constructor__(this, parentState);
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
    // getClass@15771
    if (getClass(this) == ent.$Entity) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doUnserialize(__this: ent.Entity) {
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    if (!__ctx.forSave) {
      // getInt@5133
      // set_instanceID@5367
    }
  }
}

static function <none>(f: hl.types.ArrayObj, e: Float, _: ent.Entity): Bool {
  if (f.length <= 0) {
    // __expand@84
    f.__expand(0);
  }
  f.array[0] = reg2;
  return true;
}

static function <none>(d: Function, e: Float, o: ent.Entity, _: h3d.scene.Object): Bool {
  return d(e, o);
}

static function <none>(o: h3d.scene.Object): Bool {
  if (o.name == "Collide") {
    o.flags = o.flags && 2 ^ -1;
  }
  // isOfType@387
  if (!isOfType(o, hrt.prefab.fx.$FXAnimation)) {
    // isOfType@387
    if (!isOfType(o, h3d.scene.pbr.$Decal)) {
      // isOfType@387
    }
  }
  if (isOfType(o, h3d.scene.$MeshBatch)) {
    o.flags = o.flags || 1024;
    if (true) {
      o.flags = o.flags || 512;
    } else {
      o.flags = o.flags && 512 ^ -1;
    }
  }
  return false;
}

static function <none>(o: other, _: h3d.scene.Object) {
  if (reg1.cullingCollider != null) {
    var debugObj = reg1.cullingCollider.<field6>();
    // addChild@3909
    o.1.debugCulling.addChild(debugObj);
    while (debugObj.children(null, null).length > 0) {
      if (debugObj.children(null, null).length <= 0) {
        var m = null;
      }
      m = debugObj.children(null, null).array[0];
      0++;
      // set_depthWrite@3495
      // set_depthTest@3497
      // setPassName@3465
      m.passes.setPassName("overlay");
      // setBlendMode@3467
      m.passes.setBlendMode([unknown enum variant]);
      var fresnel = new shaders.utils.Fresnel@13145();
      fresnel.constModified = true;
      fresnel.ALPHA__ = true;
      fresnel.bias__ = 0;
      fresnel.scale__ = 1;
      fresnel.power__ = 2;
      fresnel.color__.x = 1;
      fresnel.color__.y = 1;
      fresnel.color__.z = 1;
      // addShader@3472
      // set_castShadows@4571
    }
  }
  while (reg1.children.length > 0) {
    if (reg1.children.length <= 0) {
      var c = null;
    }
    c = reg1.children.array[0];
    0++;
    if (o.0.length <= 0) {
    }
    o.0.array[0](c);
  }
}

static function <none>(o: Function, _: h3d.scene.Object): h3d.scene.Object {
  if (o(reg1)) {
    return reg1;
  }
  return null;
}

static function <none>(o: other, _: h3d.scene.Object): h3d.scene.Object {
  if (o.0(reg1)) {
    return reg1;
  }
  // indexOf@75
  if (0 <= o.1.indexOf(reg1, null)) {
    return null;
  }
  while (reg1.children.length > 0) {
    reg11++;
    if (reg1.children.length <= 0) {
      var c = null;
    }
    c = reg1.children.array[0];
    if (o.2.length <= 0) {
    }
    var v = o.2.array[0](c);
    if (v != null) {
      return v;
    }
  }
  return null;
}

static function <none>(o: <none>, _: h3d.scene.Object): Bool {
  if (reg1.name == o) {
  }
  return false;
}

static function <none>(e: ent.Entity, _: hxd.Event) {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
  } else {
    // thrown@23
    throw thrown("Can't access game on server")
  }
  // onOverEvent@13186
  get_value(st.$State.CURRENT_MODE).0.ctrl.onOverEvent(e, reg1);
}

static function <none>(obj: other, _: h3d.scene.Object) {
  // isOfType@387
  if (!isOfType(reg1, hrt.prefab.fx.$FXAnimation)) {
    // isOfType@387
  }
  if (isOfType(reg1, h3d.scene.$Graphics)) {
    return;
  }
  if (!obj.0) {
    // check@14
    if (h3d.scene.$Mesh.check(reg1)) {
    }
    if (null != null) {
      // toMesh@3922
      // isOfType@387
      if (isOfType(reg1.toMesh().primitive, h3d.prim.$Polygon)) {
        return;
      }
    }
  }
  while (reg1.children(null, false).length > 0) {
    if (reg1.children(null, false).length <= 0) {
      var m = null;
    }
    m = reg1.children(null, false).array[0];
    0++;
    if (m.passes.depthTest != [unknown enum variant]) {
    }
    if (m.passes.culling == [unknown enum variant]) {
      continue;
    }
    if (m.passes.depthTest != [unknown enum variant]) {
    }
    if (m.passes.depthTest == [unknown enum variant]) {
      continue;
    }
    // push@64
  }
  while (reg1.children.length > 0) {
    reg16++;
    if (reg1.children.length <= 0) {
      var o = null;
    }
    o = reg1.children.array[0];
    if (obj.2.length <= 0) {
    }
    obj.2.array[0](o);
  }
}

static function <none>(): Bool {
  return false;
}

static function <none>(_: other) {
  reg0.1.allowBreakCurrentAnim = null;
  reg0.0();
}

