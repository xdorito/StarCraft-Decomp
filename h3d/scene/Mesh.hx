// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$Mesh extends hl.Class {
  var tmpMat: h3d.MatrixImpl;

  dynamic function screenRatio(bounds: h3d.col.Bounds, camera: h3d.Camera): Float {
    var worldCenter.x = 0;
    var worldCenter.y = 0;
    var worldCenter.z = 0;
    worldCenter.x = absPos._41;
    worldCenter.y = absPos._42;
    worldCenter.z = absPos._43;
    var worldScale.x = 0;
    var worldScale.y = 0;
    var worldScale.z = 0;
    // math_sqrt@15808
    worldScale.x = math_sqrt(absPos._11 * absPos._11 + absPos._12 * absPos._12 + absPos._13 * absPos._13);
    // math_sqrt@15808
    worldScale.y = math_sqrt(absPos._21 * absPos._21 + absPos._22 * absPos._22 + absPos._23 * absPos._23);
    // math_sqrt@15808
    worldScale.z = math_sqrt(absPos._31 * absPos._31 + absPos._32 * absPos._32 + absPos._33 * absPos._33);
    worldScale.x = worldScale.x * -1;
    worldScale.y = worldScale.y * -1;
    worldScale.z = worldScale.z * -1;
    if (bounds.xMin <= bounds.xMax) {
      if (bounds.yMin <= bounds.yMax) {
      }
    }
    // math_sqrt@15808
    // math_sqrt@15808
    var worldRadius = -math_sqrt(bounds.xMax - bounds.xMin * bounds.xMax - bounds.xMin + bounds.yMax - bounds.yMin * bounds.yMax - bounds.yMin + bounds.zMax - bounds.zMin * bounds.zMax - bounds.zMin) * 0.5 + math_sqrt(bounds.xMin + bounds.xMax * 0.5 * bounds.xMin + bounds.xMax * 0.5 + bounds.yMin + bounds.yMax * 0.5 * bounds.yMin + bounds.yMax * 0.5 + bounds.zMin + bounds.zMax * 0.5 * bounds.zMin + bounds.zMax * 0.5) * worldScale.x;
    worldRadius = math_sqrt(bounds.xMax - bounds.xMin * bounds.xMax - bounds.xMin + bounds.yMax - bounds.yMin * bounds.yMax - bounds.yMin + bounds.zMax - bounds.zMin * bounds.zMax - bounds.zMin) * 0.5 + math_sqrt(bounds.xMin + bounds.xMax * 0.5 * bounds.xMin + bounds.xMax * 0.5 + bounds.yMin + bounds.yMax * 0.5 * bounds.yMin + bounds.yMax * 0.5 + bounds.zMin + bounds.zMax * 0.5 * bounds.zMin + bounds.zMax * 0.5) * worldScale.x;
    // math_sqrt@15808
    var distanceFromCamera = math_sqrt(worldCenter.x - camera.pos.x * worldCenter.x - camera.pos.x + worldCenter.y - camera.pos.y * worldCenter.y - camera.pos.y + worldCenter.z - camera.pos.z * worldCenter.z - camera.pos.z);
    var screenMultiple = 0.5 * camera.mproj._22;
    screenMultiple = 0.5 * camera.mproj._11;
    var screenRadius = screenMultiple * worldRadius / camera.zNear;
    return screenRadius * 2;
  }

  dynamic function __constructor__(material: h3d.prim.Primitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    this.curScreenRatio = 1;
    this.forcedLod = -1;
    this.inheritLod = false;
    // __constructor__@3962
    __constructor__(this, parent);
    // set_primitive@4405
    if (material == null) {
      material = h3d.mat.$MaterialSetup.current.database();
      // set_props@4298
    }
    this.material = material;
  }
}

class h3d.scene.Mesh extends h3d.scene.Object {
  var primitive: h3d.prim.Primitive;
  var material: h3d.mat.Material;
  var inheritLod: Bool;
  var blendshapeInstance: h3d.prim.BlendshapeInstance;
  var forcedLod: Int;
  var curScreenRatio: Float;
  static var tmpMat: h3d.MatrixImpl;

  static function screenRatio(absPos: h3d.MatrixImpl, bounds: h3d.col.Bounds, camera: h3d.Camera): Float {
    var worldCenter.x = 0;
    var worldCenter.y = 0;
    var worldCenter.z = 0;
    worldCenter.x = absPos._41;
    worldCenter.y = absPos._42;
    worldCenter.z = absPos._43;
    var worldScale.x = 0;
    var worldScale.y = 0;
    var worldScale.z = 0;
    // math_sqrt@15808
    worldScale.x = math_sqrt(absPos._11 * absPos._11 + absPos._12 * absPos._12 + absPos._13 * absPos._13);
    // math_sqrt@15808
    worldScale.y = math_sqrt(absPos._21 * absPos._21 + absPos._22 * absPos._22 + absPos._23 * absPos._23);
    // math_sqrt@15808
    worldScale.z = math_sqrt(absPos._31 * absPos._31 + absPos._32 * absPos._32 + absPos._33 * absPos._33);
    worldScale.x = worldScale.x * -1;
    worldScale.y = worldScale.y * -1;
    worldScale.z = worldScale.z * -1;
    if (bounds.xMin <= bounds.xMax) {
      if (bounds.yMin <= bounds.yMax) {
      }
    }
    // math_sqrt@15808
    // math_sqrt@15808
    var worldRadius = -math_sqrt(bounds.xMax - bounds.xMin * bounds.xMax - bounds.xMin + bounds.yMax - bounds.yMin * bounds.yMax - bounds.yMin + bounds.zMax - bounds.zMin * bounds.zMax - bounds.zMin) * 0.5 + math_sqrt(bounds.xMin + bounds.xMax * 0.5 * bounds.xMin + bounds.xMax * 0.5 + bounds.yMin + bounds.yMax * 0.5 * bounds.yMin + bounds.yMax * 0.5 + bounds.zMin + bounds.zMax * 0.5 * bounds.zMin + bounds.zMax * 0.5) * worldScale.x;
    worldRadius = math_sqrt(bounds.xMax - bounds.xMin * bounds.xMax - bounds.xMin + bounds.yMax - bounds.yMin * bounds.yMax - bounds.yMin + bounds.zMax - bounds.zMin * bounds.zMax - bounds.zMin) * 0.5 + math_sqrt(bounds.xMin + bounds.xMax * 0.5 * bounds.xMin + bounds.xMax * 0.5 + bounds.yMin + bounds.yMax * 0.5 * bounds.yMin + bounds.yMax * 0.5 + bounds.zMin + bounds.zMax * 0.5 * bounds.zMin + bounds.zMax * 0.5) * worldScale.x;
    // math_sqrt@15808
    var distanceFromCamera = math_sqrt(worldCenter.x - camera.pos.x * worldCenter.x - camera.pos.x + worldCenter.y - camera.pos.y * worldCenter.y - camera.pos.y + worldCenter.z - camera.pos.z * worldCenter.z - camera.pos.z);
    var screenMultiple = 0.5 * camera.mproj._22;
    screenMultiple = 0.5 * camera.mproj._11;
    var screenRadius = screenMultiple * worldRadius / camera.zNear;
    return screenRadius * 2;
  }

  static function __constructor__(primitive: h3d.scene.Mesh, material: h3d.prim.Primitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    this.curScreenRatio = 1;
    this.forcedLod = -1;
    this.inheritLod = false;
    // __constructor__@3962
    __constructor__(this, parent);
    // set_primitive@4405
    if (material == null) {
      material = h3d.mat.$MaterialSetup.current.database();
      // set_props@4298
    }
    this.material = material;
  }

  function getMeshMaterials(): hl.types.ArrayObj {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.material;
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }

  function addBoundsRec(relativeTo: h3d.col.Bounds, _: h3d.MatrixImpl) {
    // addBoundsRec@3904
    this.addBoundsRec(b, relativeTo);
    if (this.primitive != null) {
    }
    if (this.flags && 512 != 0) {
      return;
    }
    var bounds = this.primitive.<field3>();
    if (relativeTo == null) {
      new h3d.col.Bounds@672().xMin = bounds.xMin;
      new h3d.col.Bounds@672().xMax = bounds.xMax;
      new h3d.col.Bounds@672().yMin = bounds.yMin;
      new h3d.col.Bounds@672().yMax = bounds.yMax;
      new h3d.col.Bounds@672().zMin = bounds.zMin;
      new h3d.col.Bounds@672().zMax = bounds.zMax;
      // transform@4245
      new h3d.col.Bounds@672().transform(this.absPos);
      b.xMin = new h3d.col.Bounds@672().xMin;
      b.xMax = new h3d.col.Bounds@672().xMax;
      b.yMin = new h3d.col.Bounds@672().yMin;
      b.yMax = new h3d.col.Bounds@672().yMax;
      b.zMin = new h3d.col.Bounds@672().zMin;
      b.zMax = new h3d.col.Bounds@672().zMax;
    } else {
      // multiply@4170
      h3d.scene.$Mesh.tmpMat.multiply(this.absPos, relativeTo);
      new h3d.col.Bounds@672().xMin = bounds.xMin;
      new h3d.col.Bounds@672().xMax = bounds.xMax;
      new h3d.col.Bounds@672().yMin = bounds.yMin;
      new h3d.col.Bounds@672().yMax = bounds.yMax;
      new h3d.col.Bounds@672().zMin = bounds.zMin;
      new h3d.col.Bounds@672().zMax = bounds.zMax;
      // transform@4245
      new h3d.col.Bounds@672().transform(h3d.scene.$Mesh.tmpMat);
      b.xMin = new h3d.col.Bounds@672().xMin;
      b.xMax = new h3d.col.Bounds@672().xMax;
      b.yMin = new h3d.col.Bounds@672().yMin;
      b.yMax = new h3d.col.Bounds@672().yMax;
      b.zMin = new h3d.col.Bounds@672().zMin;
      b.zMax = new h3d.col.Bounds@672().zMax;
    }
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    var m = if (o == null) {
      new h3d.scene.Mesh@794(null, this.material, null);
    } else {
      o;
    };
    // set_primitive@4405
    m.material = this.material.name(null);
    // clone@3908
    return m;
  }

  function getLocalCollider(): h3d.col.Collider {
    return this.primitive.refCount();
  }

  function draw(_: h3d.scene.RenderContext) {
    this.primitive.<field7>(0, this.getLodIndex());
    this.primitive.<field10>(ctx.engine);
  }

  function calcScreenRatio(_: h3d.scene.RenderContext) {
    if (this.primitive != null) {
    }
    if (this.primitive.<field12>() == 1) {
      return;
    }
    this.curScreenRatio = ctx.forcedScreenRatio;
    var bounds = this.primitive.<field3>();
    if (bounds == null) {
      this.curScreenRatio = 1;
      return;
    }
    // getAbsPos@3919
    // screenRatio@4412
    this.curScreenRatio = screenRatio(this.getAbsPos(), bounds, ctx.camera) * ctx.meshLodScale;
    if (this.inheritLod) {
      ctx.forcedScreenRatio = this.curScreenRatio;
    }
  }

  function emit(_: h3d.scene.RenderContext) {
    // calcScreenRatio@4399
    this.calcScreenRatio(ctx);
    if (this.primitive.<field12>() <= this.getLodIndex()) {
      return;
    }
    while (this.material.passes != null) {
      if (!this.material.passes.culled) {
        // emitPass@4033
        ctx.emitPass(this.material.passes, this).index = 0;
      }
    }
  }

  function getMaterialByName(_: <none>): h3d.mat.Material {
    if (this.material != null) {
      if (this.material.name == name) {
        return this.material;
      }
    }
    // getMaterialByName@3895
    return this.getMaterialByName(name);
  }

  function getMaterials(recursive: hl.types.ArrayObj, _: other): hl.types.ArrayObj {
    recursive = if (recursive == null) {
      true;
    } else {
      recursive;
    };
    if (a == null) {
      // alloc_array@333
      // <none>@334
      a = <none>(alloc_array([missing expr], 0));
    }
    if (this.material != null) {
      // indexOf@75
      if (0 > a.indexOf(this.material, null)) {
        // push@64
      }
    }
    // getMaterials@3899
    return this.getMaterials(a, recursive);
  }

  function onAdd() {
    // onAdd@3913
    this.onAdd();
    if (this.primitive != null) {
      this.primitive.<field4>();
    }
    if (this.blendshapeInstance != null) {
      // alloc@4651
      this.blendshapeInstance.alloc();
    }
  }

  function onRemove() {
    if (this.primitive != null) {
      this.primitive.<field5>();
    }
    if (this.blendshapeInstance != null) {
      // dispose@4652
      this.blendshapeInstance.dispose();
    }
    // onRemove@3914
    this.onRemove();
  }

  function set_primitive(_: h3d.prim.Primitive): h3d.prim.Primitive {
    if (prim != this.primitive) {
      if (this.flags && 32 != 0) {
        if (this.primitive != null) {
          this.primitive.<field5>();
        }
        if (prim != null) {
          prim.<field4>();
        }
      }
    }
    this.primitive = prim;
    return prim;
  }

  function getLodIndex(): Int {
    if (this.forcedLod > -1) {
      return this.forcedLod;
    }
    return this.primitive.<field13>(this.curScreenRatio);
  }

  function setBlendshapeWeight(weight: <none>, _: Float) {
    // getBlendshapeInstance@4411
    if (this.getBlendshapeInstance() != null) {
      // setBlendshapeWeight@4647
      this.getBlendshapeInstance().setBlendshapeWeight(name, weight);
    }
  }

  function setBlendshapeWeights(_: hl.types.ArrayBytes_Float) {
    // getBlendshapeInstance@4411
    if (this.getBlendshapeInstance() != null) {
      // setBlendshapeWeights@4648
      this.getBlendshapeInstance().setBlendshapeWeights(weights);
    }
  }

  function getBlenshapeNames(): hl.types.ArrayObj {
    // getBlendshapeInstance@4411
    if (this.getBlendshapeInstance() != null) {
    }
    var shapes = if (null != null) {
      null.shapes;
    } else {
      null;
    };
    if (shapes == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    while (shapes.length > 0) {
      if (shapes.length <= 0) {
        var s = null;
      }
      s = shapes.array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function hasBlendshapes(): Bool {
    if (this.blendshapeInstance != null) {
      return true;
    }
    // check@14
    var hmd = if (h3d.prim.$HMDModel.check(this.primitive)) {
      this.primitive;
    } else {
      null;
    };
    if (hmd != null) {
    }
    if (null != null) {
    }
    return false;
  }

  function getBlendshapeInstance(): h3d.prim.BlendshapeInstance {
    if (this.blendshapeInstance != null) {
      return this.blendshapeInstance;
    }
    // check@14
    var hmd = if (h3d.prim.$HMDModel.check(this.primitive)) {
      this.primitive;
    } else {
      null;
    };
    var bs = if (hmd != null) {
      hmd.blendshape;
    } else {
      null;
    };
    if (bs != null) {
      // getBlendshapeInstance@4676
      this.blendshapeInstance = bs.getBlendshapeInstance(this);
    } else {
      new dynobj@10325()["fileName"] = "h3d/scene/Mesh.hx";
      new dynobj@10325()["lineNumber"] = 201;
      new dynobj@10325()["className"] = "h3d.scene.Mesh";
      new dynobj@10325()["methodName"] = "getBlendshapeInstance";
      trace("Can't set blendshape weights because primitive has no blendshapes.");
    }
    return this.blendshapeInstance;
  }
}

