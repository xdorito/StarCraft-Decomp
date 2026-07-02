// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.vlm.$VolumetricMesh extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.lastBakedProbeIndex = -1;
    this.strength = 1;
    this.useAlignedProb = false;
    this.shOrder = 1;
    var prim = new h3d.prim.Cube@4362(1, 1, 1, false);
    prim = new h3d.prim.Cube@4362();
    // __constructor__@4413
    __constructor__(this, prim, null, parent);
    this.shader = new hrt.shader.VolumetricLightmap@29074();
    // getShader@3478
    // removeShader@3476
    // addShader@3472
    // setPassName@3465
    this.material.passes.setPassName("volumetricLightmap");
    // set_blendSrc@3498
    // set_blendAlphaSrc@3500
    // set_blendDst@3499
    // set_blendAlphaDst@3501
    // set_culling@3494
    // depth@3468
    this.material.passes.depth(false, [unknown enum variant], null);
    // set_enableLights@3489
    // set_castShadows@4571
    // set_castShadows@4571
    this.material.passes.stencil = new h3d.mat.Stencil@688();
    var stencilValue = h3d.scene.pbr.$Renderer.LIGHTMAP_STENCIL;
    // setFunc@3511
    setFunc(this.material.passes.stencil, [unknown enum variant], stencilValue, reg29, reg31);
    // setOp@3510
    this.material.passes.stencil.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
    this.probeCount = new h3d.col.IPoint@22427(null, null, null);
    // set_voxelSize@35315
  }
}

class hrt.prefab.vlm.VolumetricMesh extends h3d.scene.Mesh {
  var lightProbeTexture: h3d.mat.Texture;
  var shOrder: Int;
  var voxelSize: h3d.VectorImpl;
  var probeCount: h3d.col.IPoint;
  var useAlignedProb: Bool;
  var strength: Float;
  var lastBakedProbeIndex: Int;
  var prim: h3d.prim.Cube;
  var shader: hrt.shader.VolumetricLightmap;

  static function __constructor__(parent: hrt.prefab.vlm.VolumetricMesh, _: h3d.scene.Object) {
    this.lastBakedProbeIndex = -1;
    this.strength = 1;
    this.useAlignedProb = false;
    this.shOrder = 1;
    var prim = new h3d.prim.Cube@4362(1, 1, 1, false);
    prim = new h3d.prim.Cube@4362();
    // __constructor__@4413
    __constructor__(this, prim, null, parent);
    this.shader = new hrt.shader.VolumetricLightmap@29074();
    // getShader@3478
    // removeShader@3476
    // addShader@3472
    // setPassName@3465
    this.material.passes.setPassName("volumetricLightmap");
    // set_blendSrc@3498
    // set_blendAlphaSrc@3500
    // set_blendDst@3499
    // set_blendAlphaDst@3501
    // set_culling@3494
    // depth@3468
    this.material.passes.depth(false, [unknown enum variant], null);
    // set_enableLights@3489
    // set_castShadows@4571
    // set_castShadows@4571
    this.material.passes.stencil = new h3d.mat.Stencil@688();
    var stencilValue = h3d.scene.pbr.$Renderer.LIGHTMAP_STENCIL;
    // setFunc@3511
    setFunc(this.material.passes.stencil, [unknown enum variant], stencilValue, reg29, reg31);
    // setOp@3510
    this.material.passes.stencil.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
    this.probeCount = new h3d.col.IPoint@22427(null, null, null);
    // set_voxelSize@35315
  }

  function set_voxelSize(_: h3d.VectorImpl): h3d.VectorImpl {
    this.voxelSize = newSize;
    // updateProbeCount@35323
    this.updateProbeCount();
    return this.voxelSize;
  }

  function clone(_: h3d.scene.Object): h3d.scene.Object {
    var vm = if (o == null) {
      new hrt.prefab.vlm.VolumetricMesh@29073(null);
    } else {
      o;
    };
    vm.shOrder = this.shOrder;
    vm.strength = this.strength;
    vm.useAlignedProb = this.useAlignedProb;
    if (this.lightProbeTexture != null) {
    }
    vm.lightProbeTexture = null;
    vm.probeCount.x = this.probeCount.x;
    vm.probeCount.y = this.probeCount.y;
    vm.probeCount.z = this.probeCount.z;
    vm.voxelSize.x = this.voxelSize.x;
    vm.voxelSize.y = this.voxelSize.y;
    vm.voxelSize.z = this.voxelSize.z;
    return vm;
  }

  function getProbeSH(pixels: h3d.col.IPoint, _: hxd.Pixels): hrt.prefab.vlm.SphericalHarmonic {
    if (this.lightProbeTexture == null) {
      return new hrt.prefab.vlm.SphericalHarmonic@29075(this.shOrder);
    }
    if (pixels == null) {
      // capturePixels@2621
      pixels = this.lightProbeTexture.capturePixels(null, null, null);
    }
    var sh = new hrt.prefab.vlm.SphericalHarmonic@29075(this.shOrder);
    var coefCount = this.shOrder * this.shOrder;
    while (coefCount > 0) {
      var c = 0;
      c++;
      var u = coords.x + this.probeCount.x * c;
      var v = coords.y + coords.z * this.probeCount.y;
      // getPixelF@2914
      var color = pixels.getPixelF(u, v, null);
      if (sh.coefR.length <= c) {
        // __expand@196
        sh.coefR.__expand(c);
      }
      sh.coefR.bytes[c << 3] = color.x;
      if (sh.coefG.length <= c) {
        // __expand@196
        sh.coefG.__expand(c);
      }
      sh.coefG.bytes[c << 3] = color.y;
      if (sh.coefB.length <= c) {
        // __expand@196
        sh.coefB.__expand(c);
      }
      sh.coefB.bytes[c << 3] = color.z;
    }
    return sh;
  }

  function getCoefCount(): Int {
    return this.shOrder * this.shOrder;
  }

  function getProbePosition(_: h3d.col.IPoint): h3d.VectorImpl {
    var probePos = new h3d.VectorImpl@664(coords.x / this.probeCount.x - 1, coords.y / this.probeCount.y - 1, coords.z / this.probeCount.z - 1);
    // localToGlobal@3900
    return probePos;
  }

  function getProbeCoords(_: Int): h3d.col.IPoint {
    var coords = new h3d.col.IPoint@22427(null, null, null);
    coords.z = i / this.probeCount.x * this.probeCount.y;
    coords.y = i - coords.z * this.probeCount.y * this.probeCount.x / this.probeCount.x;
    coords.x = i - coords.z * this.probeCount.y * this.probeCount.x - coords.y * this.probeCount.x;
    return coords;
  }

  function getProbeCount(): Int {
    return this.probeCount.x * this.probeCount.y * this.probeCount.z;
  }

  function onRemove() {
    // onRemove@4404
    this.onRemove();
    if (this.lightProbeTexture != null) {
      // dispose@2617
      this.lightProbeTexture.dispose();
      this.lightProbeTexture = null;
    }
  }

  function updateProbeCount() {
    // syncPos@3933
    this.syncPos();
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(this.absPos._11 * this.absPos._11 + this.absPos._12 * this.absPos._12 + this.absPos._13 * this.absPos._13);
    // math_sqrt@15808
    scale.y = math_sqrt(this.absPos._21 * this.absPos._21 + this.absPos._22 * this.absPos._22 + this.absPos._23 * this.absPos._23);
    // math_sqrt@15808
    scale.z = math_sqrt(this.absPos._31 * this.absPos._31 + this.absPos._32 * this.absPos._32 + this.absPos._33 * this.absPos._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    // math_floor@619
    // max@394
    // math_floor@619
    // max@394
    // math_floor@619
    // max@394
    this.probeCount.x = max(1, math_floor(scale.x / this.voxelSize.x)) + 1;
    this.probeCount.y = max(1, math_floor(scale.y / this.voxelSize.y)) + 1;
    this.probeCount.z = max(1, math_floor(scale.z / this.voxelSize.z)) + 1;
  }

  function load(_: haxe.io.Bytes): Bool {
    if (bytes.length == 0) {
      return false;
    }
    try {
      // run@23384
      bytes = run(bytes, null);
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    // thrown@23
    throw thrown(e)
    // getProbeCount@35321
    var count = this.getProbeCount();
    if (bytes.length != count * this.shOrder * this.shOrder * 4 * 4) {
      return false;
    }
    this.lastBakedProbeIndex = count;
    if (this.lightProbeTexture != null) {
      // dispose@2617
      this.lightProbeTexture.dispose();
    }
    [missing expr][0] = [unknown enum variant];
    this.lightProbeTexture = new h3d.mat.Texture@340(this.probeCount.x * this.shOrder * this.shOrder, this.probeCount.y * this.probeCount.z, [missing expr], [unknown enum variant]);
    return true;
  }

  function save(): haxe.io.Bytes {
    var data = if (this.lightProbeTexture == null) {
      // alloc@350
      alloc(0);
    } else {
      // capturePixels@2621
      this.lightProbeTexture.capturePixels(null, null, null).bytes;
    };
    // run@19256
    return run(data, 9);
  }

  function emit(_: h3d.scene.RenderContext) {
    if (this.lightProbeTexture != null) {
      // emit@4400
      this.emit(ctx);
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    if (this.lightProbeTexture == null) {
      return;
    }
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(this.absPos._11 * this.absPos._11 + this.absPos._12 * this.absPos._12 + this.absPos._13 * this.absPos._13);
    // math_sqrt@15808
    scale.y = math_sqrt(this.absPos._21 * this.absPos._21 + this.absPos._22 * this.absPos._22 + this.absPos._23 * this.absPos._23);
    // math_sqrt@15808
    scale.z = math_sqrt(this.absPos._31 * this.absPos._31 + this.absPos._32 * this.absPos._32 + this.absPos._33 * this.absPos._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    this.shader.constModified = true;
    this.shader.ORDER__ = this.shOrder;
    // getInvPos@3902
    // load@4183
    this.shader.lightmapInvPos__.load(this.getInvPos());
    this.shader.lightmapSize__.x = this.probeCount.x;
    this.shader.lightmapSize__.y = this.probeCount.y;
    this.shader.lightmapSize__.z = this.probeCount.z;
    this.shader.voxelSize__.x = scale.x / this.probeCount.x - 1;
    this.shader.voxelSize__.y = scale.y / this.probeCount.y - 1;
    this.shader.voxelSize__.z = scale.z / this.probeCount.z - 1;
    this.shader.lightProbeTexture__ = this.lightProbeTexture;
    // getInverseViewProj@4113
    // load@4183
    this.shader.cameraInverseViewProj__.load(ctx.camera.getInverseViewProj());
    this.shader.cameraPos__.x = ctx.camera.pos.x;
    this.shader.cameraPos__.y = ctx.camera.pos.y;
    this.shader.cameraPos__.z = ctx.camera.pos.z;
    this.shader.strength__ = this.strength;
  }

  function getWorldAlignment(_: hl.types.ArrayObj): h3d.VectorImpl {
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(this.absPos._11 * this.absPos._11 + this.absPos._12 * this.absPos._12 + this.absPos._13 * this.absPos._13);
    // math_sqrt@15808
    scale.y = math_sqrt(this.absPos._21 * this.absPos._21 + this.absPos._22 * this.absPos._22 + this.absPos._23 * this.absPos._23);
    // math_sqrt@15808
    scale.z = math_sqrt(this.absPos._31 * this.absPos._31 + this.absPos._32 * this.absPos._32 + this.absPos._33 * this.absPos._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    var result = new h3d.VectorImpl@664(scale.x / this.probeCount.x - 1, scale.y / this.probeCount.y - 1, scale.z / this.probeCount.z - 1);
    while (lightmaps.length > 0) {
      var i = 0;
      i++;
      if (lightmaps.length <= i) {
      }
      var lsc.x = 0;
      var lsc.y = 0;
      var lsc.z = 0;
      // math_sqrt@15808
      lsc.x = math_sqrt(lightmaps.array[i].absPos._11 * lightmaps.array[i].absPos._11 + lightmaps.array[i].absPos._12 * lightmaps.array[i].absPos._12 + lightmaps.array[i].absPos._13 * lightmaps.array[i].absPos._13);
      // math_sqrt@15808
      lsc.y = math_sqrt(lightmaps.array[i].absPos._21 * lightmaps.array[i].absPos._21 + lightmaps.array[i].absPos._22 * lightmaps.array[i].absPos._22 + lightmaps.array[i].absPos._23 * lightmaps.array[i].absPos._23);
      // math_sqrt@15808
      lsc.z = math_sqrt(lightmaps.array[i].absPos._31 * lightmaps.array[i].absPos._31 + lightmaps.array[i].absPos._32 * lightmaps.array[i].absPos._32 + lightmaps.array[i].absPos._33 * lightmaps.array[i].absPos._33);
      lsc.x = lsc.x * -1;
      lsc.y = lsc.y * -1;
      lsc.z = lsc.z * -1;
      if (lightmaps.length <= i) {
      }
      // max@394
      result.x = max(result.x, lsc.x / lightmaps.array[i].probeCount.x - 1);
      if (lightmaps.length <= i) {
      }
      // max@394
      result.y = max(result.y, lsc.y / lightmaps.array[i].probeCount.y - 1);
      if (lightmaps.length <= i) {
      }
      // max@394
      result.z = max(result.z, lsc.z / lightmaps.array[i].probeCount.z - 1);
    }
    return result;
  }

  function isInsideVolume(_: h3d.VectorImpl): Bool {
    var localPos = new h3d.VectorImpl@664(worldPos.x, worldPos.y, worldPos.z);
    // globalToLocal@3901
    return false;
  }
}

