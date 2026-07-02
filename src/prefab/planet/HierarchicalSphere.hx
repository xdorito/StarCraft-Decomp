// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.HierarchicalSphere extends hrt.prefab.Object3D {
  var SPHERE: Bool;
  var OCCLUSION: Bool;
  var DEBUG_SPIDER: Bool;
  static var SURFACE_DENSITY: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.$HierarchicalSphere.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 20)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "SPHERE", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "OCCLUSION", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "DEBUG_SPIDER", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 20)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 20)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 20)[13] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 20)[14] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 20)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 20)[19] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.$HierarchicalSphere.serializablePropsFields = <none>(alloc_array([missing expr], 20));
    }
    return prefab.planet.$HierarchicalSphere.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.planet.HierarchicalSphere, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.OCCLUSION = false;
    this.SPHERE = true;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var obj = new prefab.planet.HierarchicalSphereObject@951(parent3d, 2);
    obj.lodFactor = 3;
    // set_density@7338
    return obj;
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    var obj = this.local3d;
    obj.SPHERE = this.SPHERE;
    obj.DEBUG_SPIDER = this.DEBUG_SPIDER;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["SPHERE"] != null) {
    }
    this.SPHERE = true;
    if (obj["OCCLUSION"] != null) {
    }
    if (obj["OCCLUSION"]) {
    }
    this.OCCLUSION = false;
    if (obj["DEBUG_SPIDER"] != null) {
    }
    if (obj["DEBUG_SPIDER"]) {
    }
    this.DEBUG_SPIDER = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.SPHERE = obj.SPHERE;
    this.OCCLUSION = obj.OCCLUSION;
    this.DEBUG_SPIDER = obj.DEBUG_SPIDER;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.SPHERE != true) {
      obj["SPHERE"] = this.SPHERE;
    }
    if (this.OCCLUSION != false) {
      obj["OCCLUSION"] = this.OCCLUSION;
    }
    if (this.DEBUG_SPIDER != false) {
      obj["DEBUG_SPIDER"] = this.DEBUG_SPIDER;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

class prefab.planet.HierarchicalSphereObject extends h3d.scene.Object {
  var highQuadPrimitive: prefab.planet.PlanetPrimitive;
  var lowQuadPrimitive: prefab.planet.PlanetPrimitive;
  var radius: Float;
  var density: Float;
  var occlusionSphere: h3d.col.Sphere;
  var SPHERE: Bool;
  var DEBUG_SPIDER: Bool;
  var lodFactor: Float;
  var clampDepth: Int;
  var depth: Int;
  var displacement: Float;
  var shipAbsPos: h3d.VectorImpl;
  var shipSphericalCoords: h3d.VectorImpl;
  var distToShip: Float;
  var debugSpider: h3d.scene.Mesh;
  var extraLODRadius: Float;
  var walkExtraLODRadius: Float;
  var extraDepth: Int;
  var walkExtraDepth: Int;
  var extraSubdivision: Int;
  var subdivision: Int;
  var subdivisionDelay: Float;
  var debugPhi: Float;
  var debugRadius: Float;

  static function __constructor__(parent: prefab.planet.HierarchicalSphereObject, subdivision: h3d.scene.Object, _: Int) {
    this.debugRadius = 0;
    this.debugPhi = 1.5707963267948966;
    this.extraSubdivision = 0;
    this.walkExtraDepth = 0;
    this.extraDepth = 0;
    this.walkExtraLODRadius = 0;
    this.extraLODRadius = 0;
    this.shipSphericalCoords = new h3d.VectorImpl@664(0, 0, 0);
    this.shipAbsPos = new h3d.VectorImpl@664(0, 0, 0);
    this.displacement = 0;
    this.clampDepth = -1;
    this.SPHERE = true;
    this.density = 1;
    this.occlusionSphere = new h3d.col.Sphere@953(null, null, null, null);
  }

  function set_radius(_: Float): Float {
    this.radius = v;
    // updateDepth@7339
    this.updateDepth();
    // getMaterials@3899
    while (this.getMaterials(null, true).length > 0) {
      if (this.getMaterials(null, true).length <= 0) {
        var m = null;
      }
      m = this.getMaterials(null, true).array[0];
      0++;
      // getShader@3478
      var s = m.passes.getShader(prefab.planet.$SpherifyingShader);
      if (s != null) {
        s.radius__ = this.radius;
        s.constModified = true;
        s.SPHERE__ = this.SPHERE;
      }
    }
    return this.radius;
  }

  function set_density(_: Float): Float {
    this.density = v;
    // updateDepth@7339
    this.updateDepth();
    return this.density;
  }

  function updateDepth() {
    // math_log@624
    // math_log@624
    // math_floor@619
    if (0 > math_floor(this.density * math_log(0.06283185307179587 * this.radius * 0.5) / math_log(2)) - 2) {
    }
    this.depth = math_floor(this.density * math_log(0.06283185307179587 * this.radius * 0.5) / math_log(2)) - 2;
    if (0 <= this.clampDepth) {
    }
    this.depth = this.depth;
  }

  function get_extraLODRadius(): Float {
    if ($Game._inst.me.persona.location.constructorIndex == 2) {
      var p = $Game._inst.me.persona.location.0;
      if (p.planetObj == this) {
        return this.walkExtraLODRadius;
      }
      return this.extraLODRadius;
    }
    return this.extraLODRadius;
  }

  function get_extraDepth(): Int {
    if ($Game._inst == null) {
      return this.extraDepth;
    }
    if ($Game._inst.me.persona.location.constructorIndex == 2) {
      var p = $Game._inst.me.persona.location.0;
      if (p.planetObj == this) {
        return this.walkExtraDepth;
      }
      return this.extraDepth;
    }
    return this.extraDepth;
  }

  function set_extraSubdivision(_: Int): Int {
    this.extraSubdivision = v;
    // initPrim@7349
    this.initPrim();
    return this.extraSubdivision;
  }

  function set_subdivision(_: Int): Int {
    this.subdivision = v;
    // initPrim@7349
    this.initPrim();
    // initFaces@7350
    this.initFaces();
    return this.subdivision;
  }

  function getOverlap(_: Int): Float {
    return 1 + 2 / this.subdivision;
  }

  function createDebugSpider() {
    if (this.debugSpider != null) {
      return;
    }
    var prim = new h3d.prim.Sphere@4977(100, 16, 16, null);
    prim = new h3d.prim.Sphere@4977();
    // addUVs@23885
    prim.addUVs();
    this.debugSpider = new h3d.scene.Mesh@794(prim, null, this);
    // setPassName@3465
    this.debugSpider.material.passes.setPassName("overlay");
  }

  function iterVisibleMeshes(_: Function) {}

  function setMaterial(s: h3d.mat.Material, _: hxsl.Shader) {
    // addShader@3472
  }

  function createFace(prim: h3d.scene.Object, _: h3d.prim.Primitive): prefab.planet.FaceObject {
    if (prim == null) {
    }
    return new prefab.planet.FaceObject@15703(prim, null, p);
  }

  function initPrim() {
    if (this.lowQuadPrimitive == null) {
      this.lowQuadPrimitive = new prefab.planet.PlanetPrimitive@952(this.subdivision);
    } else {
      // init@8040
      this.lowQuadPrimitive.init(this.subdivision);
    }
    if (this.highQuadPrimitive == null) {
      this.highQuadPrimitive = new prefab.planet.PlanetPrimitive@952(this.subdivision + this.extraSubdivision);
    } else {
      // init@8040
      this.highQuadPrimitive.init(this.subdivision + this.extraSubdivision);
    }
  }

  function initFaces() {
    var i = this.children.length;
    while (i > 0) {
      reg4--;
      if (this.children.length <= reg4) {
        var c = null;
      }
      c = this.children.array[reg4];
      // isOfType@387
      if (isOfType(c, prefab.planet.$FaceObject)) {
        if (c != null) {
          if (c.parent != null) {
            // removeChild@3915
            c.parent.removeChild(c);
          }
        }
      }
    }
    while (6 > 0) {
      i = 0;
      i++;
      var matrix = I();
      var shader = new prefab.planet.SpherifyingShader@15694();
      shader.constModified = true;
      shader.SPHERE__ = this.SPHERE;
      shader.radius__ = this.radius;
      var face = this.createFace(this, null);
      face.sphere = this;
      var d = 0.5;
      switch (i) {
        default:
          // thrown@23
          throw thrown("Not a face")
          face.orientation = [unknown enum variant];
          // rotate@4159
          matrix.rotate(0, -1.5707963267948966, 0);
          // translate@4157
          matrix.translate(-d, 0, 0);
        case 1:
          face.orientation = [unknown enum variant];
          // rotate@4159
          matrix.rotate(0, 1.5707963267948966, 0);
          // translate@4157
          matrix.translate(d, 0, 0);
        case 2:
          face.orientation = [unknown enum variant];
          // rotate@4159
          matrix.rotate(1.5707963267948966, 0, 0);
          // translate@4157
          matrix.translate(0, -reg26, 0);
        case 3:
          face.orientation = [unknown enum variant];
          // rotate@4159
          matrix.rotate(-1.5707963267948966, 0, 0);
          // translate@4157
          matrix.translate(0, reg26, 0);
        case 4:
          face.orientation = [unknown enum variant];
          // rotate@4159
          matrix.rotate(3.141592653589793, 0, 0);
          // translate@4157
          matrix.translate(0, 0, -reg33);
        case 5:
          face.orientation = [unknown enum variant];
          // translate@4157
          matrix.translate(0, 0, reg33);
      }
      face.matrix = matrix;
      face.level = 1;
      // subdivide@7418
      face.subdivide();
      shader.matrix__ = matrix;
      this.setMaterial(face.material, shader);
      // init@7413
      face.init();
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    this.debugRadius = this.debugRadius + ctx.elapsedTime;
    // math_sin@16701
    var debugRd = math_sin(this.debugRadius);
    this.debugPhi = this.debugPhi + ctx.elapsedTime * 0.5;
    // getAbsPos@3919
    var absPos = this.getAbsPos();
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(absPos._11 * absPos._11 + absPos._12 * absPos._12 + absPos._13 * absPos._13);
    // math_sqrt@15808
    scale.y = math_sqrt(absPos._21 * absPos._21 + absPos._22 * absPos._22 + absPos._23 * absPos._23);
    // math_sqrt@15808
    scale.z = math_sqrt(absPos._31 * absPos._31 + absPos._32 * absPos._32 + absPos._33 * absPos._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    this.occlusionSphere.x = absPos._41;
    this.occlusionSphere.y = absPos._42;
    this.occlusionSphere.z = absPos._43;
    this.occlusionSphere.r = this.radius - this.displacement * scale.x;
    this.shipAbsPos.x = ctx.scene.camera.pos.x;
    this.shipAbsPos.y = ctx.scene.camera.pos.y;
    this.shipAbsPos.z = ctx.scene.camera.pos.z;
    if (this.DEBUG_SPIDER) {
      // createDebugSpider@7345
      this.createDebugSpider();
    } else {
      if (this.debugSpider != null) {
        if (this.debugSpider != null) {
          if (this.debugSpider.parent != null) {
            // removeChild@3915
            this.debugSpider.parent.removeChild(this.debugSpider);
          }
        }
        this.debugSpider = null;
      }
    }
    if (this.debugSpider != null) {
    }
    // math_cos@16700
    // math_sin@16701
    var tmp.x = this.radius * 1.01 + debugRd * 1.99 * math_cos(this.debugPhi) * math_sin(1.5707963267948966);
    // math_sin@16701
    // math_sin@16701
    var tmp.y = this.radius * 1.01 + debugRd * 1.99 * math_sin(this.debugPhi) * math_sin(1.5707963267948966);
    // math_cos@16700
    var tmp.z = this.radius * 1.01 + debugRd * 1.99 * math_cos(1.5707963267948966);
    if (this.debugSpider.x != tmp.x) {
      if (true) {
        this.debugSpider.flags = this.debugSpider.flags || 1;
      } else {
        this.debugSpider.flags = this.debugSpider.flags && 1 ^ -1;
      }
      if (true) {
        if (this.debugSpider.flags && 131072 != 0) {
          this.debugSpider.flags = this.debugSpider.flags || 262144;
        }
      }
    }
    this.debugSpider.x = tmp.x;
    if (this.debugSpider.y != tmp.y) {
      if (true) {
        this.debugSpider.flags = this.debugSpider.flags || 1;
      } else {
        this.debugSpider.flags = this.debugSpider.flags && 1 ^ -1;
      }
      if (true) {
        if (this.debugSpider.flags && 131072 != 0) {
          this.debugSpider.flags = this.debugSpider.flags || 262144;
        }
      }
    }
    this.debugSpider.y = tmp.y;
    if (this.debugSpider.z != tmp.z) {
      if (true) {
        this.debugSpider.flags = this.debugSpider.flags || 1;
      } else {
        this.debugSpider.flags = this.debugSpider.flags && 1 ^ -1;
      }
      if (true) {
        if (this.debugSpider.flags && 131072 != 0) {
          this.debugSpider.flags = this.debugSpider.flags || 262144;
        }
      }
    }
    this.debugSpider.z = tmp.z;
    // getAbsPos@3919
    this.shipAbsPos.x = this.debugSpider.getAbsPos()._41;
    this.shipAbsPos.y = this.debugSpider.getAbsPos()._42;
    this.shipAbsPos.z = this.debugSpider.getAbsPos()._43;
    if ($Game._inst == null) {
      this.distToShip = 100 * $Const.NANOPARSEC_TO_DISTANCE;
    } else {
      if ($Game._inst.me.persona.location.constructorIndex == 2) {
        var p = $Game._inst.me.persona.location.0;
        if (p.planetObj == this) {
        } else {
          // getAbsPos@3919
          // math_sqrt@15808
        }
      } else {
        // getAbsPos@3919
        // math_sqrt@15808
      }
      this.distToShip = math_sqrt(this.getAbsPos()._41 - this.shipAbsPos.x * this.getAbsPos()._41 - this.shipAbsPos.x + this.getAbsPos()._42 - this.shipAbsPos.y * this.getAbsPos()._42 - this.shipAbsPos.y + this.getAbsPos()._43 - this.shipAbsPos.z * this.getAbsPos()._43 - this.shipAbsPos.z) - this.radius;
    }
    // getAbsPos@3919
    this.shipSphericalCoords.x = this.shipAbsPos.x - this.getAbsPos()._41;
    this.shipSphericalCoords.y = this.shipAbsPos.y - this.getAbsPos()._42;
    this.shipSphericalCoords.z = this.shipAbsPos.z - this.getAbsPos()._43;
    // math_sqrt@15808
    // math_acos@16705
    // math_atan2@16707
    this.shipSphericalCoords.x = math_sqrt(this.shipSphericalCoords.x * this.shipSphericalCoords.x + this.shipSphericalCoords.y * this.shipSphericalCoords.y + this.shipSphericalCoords.z * this.shipSphericalCoords.z);
    this.shipSphericalCoords.y = math_acos(this.shipSphericalCoords.z / math_sqrt(this.shipSphericalCoords.x * this.shipSphericalCoords.x + this.shipSphericalCoords.y * this.shipSphericalCoords.y + this.shipSphericalCoords.z * this.shipSphericalCoords.z));
    this.shipSphericalCoords.z = math_atan2(this.shipSphericalCoords.y, this.shipSphericalCoords.x);
  }

  function getVisibleSpherePortion(): Float {
    return 0.25;
  }

  function getHeightMapScale(): Float {
    return 0;
  }

  function onRemove() {
    // onRemove@3914
    this.onRemove();
    if (this.lowQuadPrimitive != null) {
      // dispose@4682
      this.lowQuadPrimitive.dispose();
    }
    if (this.highQuadPrimitive != null) {
      // dispose@4682
      this.highQuadPrimitive.dispose();
    }
  }
}

class prefab.planet.$HierarchicalSphereObject extends hl.Class {

  dynamic function __constructor__(subdivision: h3d.scene.Object, _: Int) {
    this.debugRadius = 0;
    this.debugPhi = 1.5707963267948966;
    this.extraSubdivision = 0;
    this.walkExtraDepth = 0;
    this.extraDepth = 0;
    this.walkExtraLODRadius = 0;
    this.extraLODRadius = 0;
    this.shipSphericalCoords = new h3d.VectorImpl@664(0, 0, 0);
    this.shipAbsPos = new h3d.VectorImpl@664(0, 0, 0);
    this.displacement = 0;
    this.clampDepth = -1;
    this.SPHERE = true;
    this.density = 1;
    this.occlusionSphere = new h3d.col.Sphere@953(null, null, null, null);
  }
}

class prefab.planet.$FaceObject extends hl.Class {
  var tmpVec: h3d.VectorImpl;
  var tmpMat: h3d.MatrixImpl;
  var tmpRay: h3d.col.Ray;

  dynamic function __constructor__(material: h3d.prim.Primitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    this.closestToCam = new h3d.VectorImpl@664(0, 0, 0);
    this.mainPassCulled = false;
    // __constructor__@4413
    __constructor__(this, primitive, material, parent);
    // allocPass@4560
    var debugOcclusion = this.material.allocPass("debugOcclusion", null);
    // set_depthTest@3497
    // set_culling@3494
    // setBlendMode@3467
    debugOcclusion.setBlendMode([unknown enum variant]);
    var sh = new shaders.DebugShader@33952();
    // setPriority@3343
    sh.setPriority(-10);
    // addShader@3472
    this.flags = this.flags || 128;
  }
}

class prefab.planet.$SpherifyingShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.matrix__ = new h3d.MatrixImpl@649();
    this.radius__ = 0;
    this.SPHERE__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

class prefab.planet.FaceObject extends h3d.scene.Mesh {
  var sphere: prefab.planet.HierarchicalSphereObject;
  var matrix: h3d.MatrixImpl;
  var orientation: other;
  var level: Int;
  var primitiveScale: Float;
  var obbMat: h3d.MatrixImpl;
  var mainPassCulled: Bool;
  var distToShip: Float;
  var closestToCam: h3d.VectorImpl;
  var minSphereDistance: Float;
  var g: h3d.scene.Graphics;
  static var tmpVec: h3d.VectorImpl;
  static var tmpMat: h3d.MatrixImpl;
  static var tmpRay: h3d.col.Ray;

  static function __constructor__(primitive: prefab.planet.FaceObject, material: h3d.prim.Primitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    this.closestToCam = new h3d.VectorImpl@664(0, 0, 0);
    this.mainPassCulled = false;
    // __constructor__@4413
    __constructor__(this, primitive, material, parent);
    // allocPass@4560
    var debugOcclusion = this.material.allocPass("debugOcclusion", null);
    // set_depthTest@3497
    // set_culling@3494
    // setBlendMode@3467
    debugOcclusion.setBlendMode([unknown enum variant]);
    var sh = new shaders.DebugShader@33952();
    // setPriority@3343
    sh.setPriority(-10);
    // addShader@3472
    this.flags = this.flags || 128;
  }

  function hasSubFace(): Bool {
    while (this.children.length > 0) {
      if (this.children.length <= 0) {
        var c = null;
      }
      c = this.children.array[0];
      0++;
      // isOfType@387
      if (isOfType(c, prefab.planet.$FaceObject)) {
        return true;
      }
    }
    return false;
  }

  function init() {
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    _this.x = this.matrix._41;
    _this.y = this.matrix._42;
    _this.z = this.matrix._43;
    // math_sqrt@15808
    var center.x = _this.x * 1 / math_sqrt(0);
    var center.y = _this.y * 1 / math_sqrt(0);
    var center.z = _this.z * 1 / math_sqrt(0);
    _this.x = 0;
    _this.y = 0;
    _this.z = 1;
    var axis = prefab.planet.$FaceObject.tmpVec;
    axis.x = _this.y * center.z - _this.z * center.y;
    axis.y = _this.z * center.x - _this.x * center.z;
    axis.z = _this.x * center.y - _this.y * center.x;
    // math_acos@16705
    var angle = math_acos(_this.x * center.x + _this.y * center.y + _this.z * center.z);
    var invRot = new h3d.MatrixImpl@649();
    // math_cos@16700
    // math_sin@16701
    // math_sqrt@15808
    invRot._11 = math_cos(-angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(-angle);
    invRot._12 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(-angle) - -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(-angle);
    invRot._13 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(-angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(-angle);
    invRot._14 = 0;
    invRot._21 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(-angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(-angle);
    invRot._22 = math_cos(-angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(-angle);
    invRot._23 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(-angle) - -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(-angle);
    invRot._24 = 0;
    invRot._31 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(-angle) - -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(-angle);
    invRot._32 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(-angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(-angle);
    invRot._33 = math_cos(-angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(-angle);
    invRot._34 = 0;
    invRot._41 = 0;
    invRot._42 = 0;
    invRot._43 = 0;
    invRot._44 = 1;
    var bounds.xMin = 100000000000000000000;
    var bounds.xMax = -100000000000000000000;
    var bounds.yMin = 100000000000000000000;
    var bounds.yMax = -100000000000000000000;
    var bounds.zMin = 100000000000000000000;
    var bounds.zMax = -100000000000000000000;
    var maxHeightScale = 1;
    // check@14
    if (prefab.planet.$PlanetObject.check(this.sphere)) {
    }
    if (null != null) {
    }
    var stamps = if (null != null) {
      null.stamps;
    } else {
      null;
    };
    if (stamps != null) {
      while (stamps.length > 0) {
        if (stamps.length <= 0) {
          var s = null;
        }
        s = stamps.array[0];
        0++;
        if (maxHeightScale <= s.heightScale) {
          maxHeightScale = s.heightScale;
        }
      }
    }
    while (4 > 0) {
      var i = 0;
      i++;
      _this.x = 0;
      _this.y = 0;
      _this.z = 0;
      // math_pow@620
      if (2 > i) {
      }
      if (i % 2 == 0) {
      }
      switch (this.orientation.constructorIndex) {
        case 0:
          _this.x = math_pow(0.5, this.level);
          _this.y = reg29;
          _this.z = 0;
        case 1:
          _this.x = 0;
          _this.y = _this.x;
          _this.z = _this.y;
        case 2:
          _this.x = _this.y;
          _this.y = 0;
          _this.z = _this.z;
      }
      _this.x = _this.x + _this.x;
      _this.y = _this.y + _this.y;
      _this.z = _this.z + _this.z;
      // math_sqrt@15808
      _this.x = _this.x * 1 / math_sqrt(0);
      _this.y = _this.y * 1 / math_sqrt(0);
      _this.z = _this.z * 1 / math_sqrt(0);
      _this.x = _this.x * this.sphere.radius;
      _this.y = _this.y * this.sphere.radius;
      _this.z = _this.z * this.sphere.radius;
      _this.x = _this.x * invRot._11 + _this.y * invRot._21 + _this.z * invRot._31;
      _this.y = _this.x * invRot._12 + _this.y * invRot._22 + _this.z * invRot._32;
      _this.z = _this.x * invRot._13 + _this.y * invRot._23 + _this.z * invRot._33;
      bounds.xMin = _this.x;
      bounds.xMax = bounds.xMin;
      bounds.yMin = _this.y;
      bounds.yMax = bounds.yMin;
      bounds.zMin = _this.z;
      bounds.zMax = bounds.zMin;
      var belowCorner.x = _this.x * 1 - this.sphere.displacement * 2 * maxHeightScale / this.sphere.radius;
      var belowCorner.y = _this.y * 1 - this.sphere.displacement * 2 * maxHeightScale / this.sphere.radius;
      var belowCorner.z = _this.z * 1 - this.sphere.displacement * 2 * maxHeightScale / this.sphere.radius;
      bounds.xMin = belowCorner.x;
      bounds.xMax = bounds.xMin;
      bounds.yMin = belowCorner.y;
      bounds.yMax = bounds.yMin;
      bounds.zMin = belowCorner.z;
      bounds.zMax = bounds.zMin;
      var aboveCorner.x = _this.x * 1 + this.sphere.displacement * 2 * maxHeightScale / this.sphere.radius;
      var aboveCorner.y = _this.y * 1 + this.sphere.displacement * 2 * maxHeightScale / this.sphere.radius;
      var aboveCorner.z = _this.z * 1 + this.sphere.displacement * 2 * maxHeightScale / this.sphere.radius;
      bounds.xMin = aboveCorner.x;
      bounds.xMax = bounds.xMin;
      bounds.yMin = aboveCorner.y;
      bounds.yMax = bounds.yMin;
      bounds.zMin = aboveCorner.z;
      bounds.zMax = bounds.zMin;
    }
    this.obbMat = invRot;
    // initScale@4154
    this.obbMat.initScale(bounds.xMax - bounds.xMin, bounds.yMax - bounds.yMin, bounds.zMax - bounds.zMin);
    var bCenter.x = bounds.xMin + bounds.xMax * 0.5;
    var bCenter.y = bounds.yMin + bounds.yMax * 0.5;
    var bCenter.z = bounds.zMin + bounds.zMax * 0.5;
    // translate@4157
    this.obbMat.translate(bCenter.x, bCenter.y, bCenter.z);
    // rotateAxis@4160
    this.obbMat.rotateAxis(axis, angle);
    var obb = new h3d.col.OrientedBounds@3464();
    // setMatrix@16951
    obb.setMatrix(this.obbMat);
    // set_cullingCollider@3855
  }

  function createGraphics() {
    this.g = new h3d.scene.Graphics@2284(null);
    // setPassName@3465
    this.g.material.passes.setPassName("afterTonemapping");
    // set_depthTest@3497
    // set_depthWrite@3495
    // setBlendMode@3467
    this.g.material.passes.setBlendMode([unknown enum variant]);
    this.g.material.passes.layer = this.level;
    // getScene@3918
    // addChild@3909
    this.getScene().addChild(this.g);
  }

  function selectPrimitive(): prefab.planet.PlanetPrimitive {
    // get_extraDepth@7341
    if (this.sphere.depth + this.sphere.get_extraDepth() > this.level) {
      return this.sphere.lowQuadPrimitive;
    }
    // hasExtraDetails@7416
    if (this.hasExtraDetails()) {
      return this.sphere.highQuadPrimitive;
    }
    return this.sphere.lowQuadPrimitive;
  }

  function hasExtraDetails(): Bool {
    if (this.sphere.depth > this.level) {
      return false;
    }
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    _this.x = this.matrix._41;
    _this.y = this.matrix._42;
    _this.z = this.matrix._43;
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    var v.x = 0;
    var v.y = 0;
    var v.z = 0;
    // math_pow@620
    if (0 % 2 == 0) {
    }
    switch (this.orientation.constructorIndex) {
      case 0:
        v.x = -math_pow(0.5, this.level);
        v.y = math_pow(0.5, this.level);
        v.z = 0;
      case 1:
        v.x = 0;
        v.y = v.x;
        v.z = v.y;
      case 2:
        v.x = v.y;
        v.y = 0;
        v.z = v.z;
    }
    // get_extraLODRadius@7340
    _this.x = _this.x + v.x * this.sphere.get_extraLODRadius();
    _this.y = _this.y + v.y * this.sphere.get_extraLODRadius();
    _this.z = _this.z + v.z * this.sphere.get_extraLODRadius();
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    // math_acos@16705
    var maxAngle = math_acos(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z);
    // getAbsPos@3919
    var spherePos.x = 0;
    var spherePos.y = 0;
    var spherePos.z = 0;
    spherePos.x = this.sphere.getAbsPos()._41;
    spherePos.y = this.sphere.getAbsPos()._42;
    spherePos.z = this.sphere.getAbsPos()._43;
    // math_sqrt@15808
    _this.x = this.sphere.shipAbsPos.x - spherePos.x * 1 / math_sqrt(0);
    _this.y = this.sphere.shipAbsPos.y - spherePos.y * 1 / math_sqrt(0);
    _this.z = this.sphere.shipAbsPos.z - spherePos.z * 1 / math_sqrt(0);
    // math_acos@16705
    return false;
  }

  function getOffset(l: Int, _: Int): h3d.VectorImpl {
    var v = new h3d.VectorImpl@664(0, 0, 0);
    // math_pow@620
    var p = math_pow(0.5, l);
    var x = if (2 > i) {
      -p;
    } else {
      p;
    };
    var y = if (i % 2 == 0) {
      -x;
    } else {
      x;
    };
    switch (this.orientation.constructorIndex) {
      case 0:
        v.x = x;
        v.y = y;
        v.z = 0;
      case 1:
        v.x = 0;
        v.y = x;
        v.z = y;
      case 2:
        v.x = x;
        v.y = 0;
        v.z = y;
    }
    return v;
  }

  function subdivide() {
    var nextLevel = this.level + 1;
    while (4 > 0) {
      var i = 0;
      i++;
      var face = this.sphere.lowQuadPrimitive(this, null);
      face.orientation = this.orientation;
      // clone@4182
      var m = this.matrix.clone();
      face.matrix = m;
      face.level = nextLevel;
      face.sphere = this.sphere;
      // math_pow@620
      face.primitiveScale = math_pow(0.5, this.level);
      var shader = new prefab.planet.SpherifyingShader@15694();
      var s = face.primitiveScale * this.sphere.name(face.level);
      var v.x = 0;
      var v.y = 0;
      var v.z = 0;
      // math_pow@620
      if (2 > i) {
      }
      if (i % 2 == 0) {
      }
      switch (this.orientation.constructorIndex) {
        case 0:
          v.x = math_pow(0.5, nextLevel);
          v.y = reg18;
          v.z = 0;
        case 1:
          v.x = 0;
          v.y = v.x;
          v.z = v.y;
        case 2:
          v.x = v.y;
          v.y = 0;
          v.z = v.z;
      }
      // translate@4157
      m.translate(v.x, v.y, v.z);
      var tmpMatrix = new h3d.MatrixImpl@649();
      // initScale@4154
      tmpMatrix.initScale(s, reg27, reg28);
      tmpMatrix._11 = tmpMatrix._11 * m._11 + tmpMatrix._12 * m._21 + tmpMatrix._13 * m._31;
      tmpMatrix._12 = tmpMatrix._11 * m._12 + tmpMatrix._12 * m._22 + tmpMatrix._13 * m._32;
      tmpMatrix._13 = tmpMatrix._11 * m._13 + tmpMatrix._12 * m._23 + tmpMatrix._13 * m._33;
      tmpMatrix._14 = 0;
      tmpMatrix._21 = tmpMatrix._21 * m._11 + tmpMatrix._22 * m._21 + tmpMatrix._23 * m._31;
      tmpMatrix._22 = tmpMatrix._21 * m._12 + tmpMatrix._22 * m._22 + tmpMatrix._23 * m._32;
      tmpMatrix._23 = tmpMatrix._21 * m._13 + tmpMatrix._22 * m._23 + tmpMatrix._23 * m._33;
      tmpMatrix._24 = 0;
      tmpMatrix._31 = tmpMatrix._31 * m._11 + tmpMatrix._32 * m._21 + tmpMatrix._33 * m._31;
      tmpMatrix._32 = tmpMatrix._31 * m._12 + tmpMatrix._32 * m._22 + tmpMatrix._33 * m._32;
      tmpMatrix._33 = tmpMatrix._31 * m._13 + tmpMatrix._32 * m._23 + tmpMatrix._33 * m._33;
      tmpMatrix._34 = 0;
      tmpMatrix._41 = tmpMatrix._41 * m._11 + tmpMatrix._42 * m._21 + tmpMatrix._43 * m._31 + m._41;
      tmpMatrix._42 = tmpMatrix._41 * m._12 + tmpMatrix._42 * m._22 + tmpMatrix._43 * m._32 + m._42;
      tmpMatrix._43 = tmpMatrix._41 * m._13 + tmpMatrix._42 * m._23 + tmpMatrix._43 * m._33 + m._43;
      tmpMatrix._44 = 1;
      shader.radius__ = this.sphere.radius;
      shader.constModified = true;
      shader.SPHERE__ = this.sphere.SPHERE;
      shader.matrix__ = tmpMatrix;
      this.sphere.highQuadPrimitive(face.material, shader);
      // init@7413
      face.init();
    }
  }

  function emit(_: h3d.scene.RenderContext) {
    // hasSubFace@7412
    if (!this.hasSubFace()) {
      // selectPrimitive@7415
      // set_primitive@4405
      // emit@4400
      this.emit(ctx);
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    reg2.sync(ctx);
    var obb = this.cullingCollider;
    // getAbsPos@3919
    // multiply3x4@4168
    prefab.planet.$FaceObject.tmpMat.multiply3x4(this.obbMat, reg2.getAbsPos());
    // setMatrix@16951
    obb.setMatrix(prefab.planet.$FaceObject.tmpMat);
    // inFrustum@16957
    this.mainPassCulled = !obb.inFrustum(ctx.camera.frustum, null);
    if (this.level > 1) {
      if (!this.mainPassCulled) {
        this.mainPassCulled = true;
        while (8 > 0) {
          var i = 0;
          i++;
          var cartesian.x = obb.centerX + obb.xx * i && 1 * 2 - 1 * obb.hx + obb.yx * i >> 1 && 1 * 2 - 1 * obb.hy + obb.zx * i >> 2 && 1 * 2 - 1 * obb.hz;
          var cartesian.y = obb.centerY + obb.xy * i && 1 * 2 - 1 * obb.hx + obb.yy * i >> 1 && 1 * 2 - 1 * obb.hy + obb.zy * i >> 2 && 1 * 2 - 1 * obb.hz;
          var cartesian.z = obb.centerZ + obb.xz * i && 1 * 2 - 1 * obb.hx + obb.yz * i >> 1 && 1 * 2 - 1 * obb.hy + obb.zz * i >> 2 && 1 * 2 - 1 * obb.hz;
          var _this.x = 0;
          var _this.y = 0;
          var _this.z = 0;
          _this.x = this.sphere.shipAbsPos.x;
          _this.y = this.sphere.shipAbsPos.y;
          _this.z = this.sphere.shipAbsPos.z;
          _this.x = _this.x - cartesian.x;
          _this.y = _this.y - cartesian.y;
          _this.z = _this.z - cartesian.z;
          var dSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
          // math_sqrt@15808
          _this.x = _this.x * 1 / math_sqrt(0);
          _this.y = _this.y * 1 / math_sqrt(0);
          _this.z = _this.z * 1 / math_sqrt(0);
          var ray = prefab.planet.$FaceObject.tmpRay;
          ray.px = cartesian.x;
          ray.py = cartesian.y;
          ray.pz = cartesian.z;
          ray.lx = _this.x;
          ray.ly = _this.y;
          ray.lz = _this.z;
          // rayIntersection@6541
          var t = this.sphere.occlusionSphere.rayIntersection(ray, false);
          var occluded = true;
          occluded = false;
          if (!occluded) {
            this.mainPassCulled = false;
          }
        }
      }
    }
    // set_culled@3492
    // getPass@4559
    var occlusion = this.material.getPass("debugOcclusion");
    if (occlusion != null) {
      // set_culled@3492
    }
    // math_sqrt@15808
    var localCenter.x = this.matrix._41 * 1 / math_sqrt(0) * this.sphere.radius;
    var localCenter.y = this.matrix._42 * 1 / math_sqrt(0) * this.sphere.radius;
    var localCenter.z = this.matrix._43 * 1 / math_sqrt(0) * this.sphere.radius;
    // getAbsPos@3919
    _this.x = localCenter.x + this.sphere.getAbsPos()._41;
    _this.y = localCenter.y + this.sphere.getAbsPos()._42;
    _this.z = localCenter.z + this.sphere.getAbsPos()._43;
    // math_sqrt@15808
    var sphereDistance = math_sqrt(this.sphere.shipAbsPos.x - _this.x * this.sphere.shipAbsPos.x - _this.x + this.sphere.shipAbsPos.y - _this.y * this.sphere.shipAbsPos.y - _this.y + this.sphere.shipAbsPos.z - _this.z * this.sphere.shipAbsPos.z - _this.z);
    this.distToShip = sphereDistance;
    this.material.passes.layer = sphereDistance;
    // dimension@16960
    var wantSubdivide = true;
    wantSubdivide = false;
    var maxDepth = this.sphere.depth;
    // hasExtraDetails@7416
    if (reg2.hasExtraDetails()) {
      // get_extraDepth@7341
      maxDepth = maxDepth + this.sphere.get_extraDepth();
    }
    if (wantSubdivide) {
    }
    if (maxDepth > this.level) {
      // hasSubFace@7412
      if (!reg2.hasSubFace()) {
        if (!this.mainPassCulled) {
          // subdivide@7418
          reg2.subdivide();
        }
      }
    } else {
      if (this.level > 1) {
        i = 0;
        while (this.children.length > i) {
          if (this.children.length <= i) {
            var c = null;
          }
          c = this.children.array[i];
          // check@14
          if (prefab.planet.$FaceObject.check(c)) {
          }
          if (null != null) {
            // removeChild@3915
            reg2.removeChild(c);
          }
          i++;
        }
      }
    }
    if (this.g != null) {
      if (this.sphere.debugSpider != null) {
        if (!this.mainPassCulled) {
          // hasSubFace@7412
        }
      }
      if (reg2.hasSubFace()) {
        // clear@4446
        this.g.clear();
        if (this.g != null) {
          if (this.g.parent != null) {
            // removeChild@3915
            this.g.parent.removeChild(this.g);
          }
        }
        this.g = null;
      }
    } else {
      if (this.sphere.debugSpider != null) {
        // hasSubFace@7412
        if (!reg2.hasSubFace()) {
          if (!this.mainPassCulled) {
            // createGraphics@7414
            reg2.createGraphics();
          }
        }
      }
    }
    if (this.g != null) {
      // clear@4446
      this.g.clear();
      if (this.g.flags && 2 != 0) {
        _this.x = 0;
        _this.y = 0;
        _this.z = 0;
        _this.x = 0 * 0.00392156862745098 + this.level / this.sphere.depth * 255 * 0.00392156862745098 - 0 * 0.00392156862745098;
        _this.y = 0 * 0.00392156862745098 + this.level / this.sphere.depth * 0 * 0.00392156862745098 - 0 * 0.00392156862745098;
        _this.z = 0 * 0.00392156862745098 + this.level / this.sphere.depth * 0 * 0.00392156862745098 - 0 * 0.00392156862745098;
      }
    }
    // lineStyle@4447
    this.g.lineStyle(5, -16777216 || _this.x * 255 + 0.499 << 16 || _this.y * 255 + 0.499 << 8 || _this.z * 255 + 0.499, this.level / this.sphere.depth);
    var gPos.x = this.sphere.shipAbsPos.x;
    var gPos.y = this.sphere.shipAbsPos.y;
    var gPos.z = this.sphere.shipAbsPos.z;
    // moveTo@4451
    this.g.moveTo(gPos.x - ctx.scene.x, gPos.y - ctx.scene.y, gPos.z - ctx.scene.z);
    // getAbsPos@3919
    // math_sqrt@15808
    gPos.x = gPos.x - this.sphere.getAbsPos()._41 * 1 / math_sqrt(0);
    gPos.y = gPos.y - this.sphere.getAbsPos()._42 * 1 / math_sqrt(0);
    gPos.z = gPos.z - this.sphere.getAbsPos()._43 * 1 / math_sqrt(0);
    gPos.x = gPos.x * this.sphere.radius;
    gPos.y = gPos.y * this.sphere.radius;
    gPos.z = gPos.z * this.sphere.radius;
    // getAbsPos@3919
    var groundPos.x = gPos.x + this.sphere.getAbsPos()._41;
    var groundPos.y = gPos.y + this.sphere.getAbsPos()._42;
    var groundPos.z = gPos.z + this.sphere.getAbsPos()._43;
    // lineTo@4453
    this.g.lineTo(groundPos.x - ctx.scene.x, groundPos.y - ctx.scene.y, groundPos.z - ctx.scene.z);
    // lineTo@4453
    this.g.lineTo(this.closestToCam.x - ctx.scene.x, this.closestToCam.y - ctx.scene.y, this.closestToCam.z - ctx.scene.z);
  }

  function onRemove() {
    // onRemove@4404
    this.onRemove();
    if (this.g != null) {
      // clear@4446
      this.g.clear();
      if (this.g != null) {
        if (this.g.parent != null) {
          // removeChild@3915
          this.g.parent.removeChild(this.g);
        }
      }
    }
  }
}

