// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$Renderer extends hl.Class {
  var WIREFRAME: Bool;

  dynamic function __constructor__() {
    this.prevS3dOffset = null;
    this.showDensity = false;
    this.vertexDensity = new h3d.shader.VertexDensity@10398();
    this.underWater = false;
    this.dlssMode = [unknown enum variant];
    // alloc_array@333
    // <none>@334
    this.reservedMemTex = <none>(alloc_array([missing expr], 0));
    this.bakedAtmospherePower = 0;
    this.tmp = new h3d.VectorImpl@664(0, 0, 0);
    this.closestPlanet = null;
    this.lightScatterBlur = new h3d.pass.Blur@1219(null, null, null, null);
    this.lightScatterPass = new h3d.pass.ScreenFx@972(new prefab.LightScatteringShader@18536(), null);
    this.directLighting = new gfx.Direct@10394();
    this.indirectLighting = new gfx.Indirect@10393();
    this.lightScatterObjects = null;
    this.depthPrepass = false;
    this.debugOcclusion = false;
    alloc_array([missing expr], 0)[0] = [unknown enum variant];
    alloc_array([missing expr], 0)[1] = [unknown enum variant];
    alloc_array([missing expr], 0)[2] = [unknown enum variant];
    alloc_array([missing expr], 0)[3] = [unknown enum variant];
    alloc_array([missing expr], 0)[0] = Swiz(Value("output.propsMask", 1), null);
    this.propsMaskOutput = new h3d.pass.Output@905("propsMask", null);
    alloc_array([missing expr], 0)[0] = [unknown enum variant];
    alloc_array([missing expr], 0)[1] = [unknown enum variant];
    alloc_array([missing expr], 0)[2] = [unknown enum variant];
    alloc_array([missing expr], 0)[3] = [unknown enum variant];
    alloc_array([missing expr], 0)[0] = Swiz(Value("output.depth", 1), null);
    this.depthOutput = new h3d.pass.Output@905("depth", null);
    this.densityList = new hxsl.ShaderList@433(this.vertexDensity, null);
    this.pbrIndirect = this.indirectLighting;
    this.pbrProps = new gfx.PropsImport@18538();
    var ALPHA = h3d.scene.pbr.$Renderer.ALPHA;
    alloc_array([missing expr], 0)[0] = Value("output.color", null);
    alloc_array([missing expr], 0)[0] = Value("output.normal", 3);
    alloc_array([missing expr], 0)[1] = ALPHA;
    alloc_array([missing expr], 0)[1] = Vec4(this.allPasses);
    alloc_array([missing expr], 0)[0] = Value("output.metalness", null);
    alloc_array([missing expr], 0)[1] = Value("output.roughness", null);
    alloc_array([missing expr], 0)[2] = Const(0);
    alloc_array([missing expr], 0)[3] = ALPHA;
    alloc_array([missing expr], 0)[2] = Vec4(this.allPasses);
    alloc_array([missing expr], 0)[0] = Value("output.emissive", null);
    alloc_array([missing expr], 0)[1] = Value("output.custom1", null);
    alloc_array([missing expr], 0)[2] = Value("output.occlusion", null);
    alloc_array([missing expr], 0)[3] = ALPHA;
    alloc_array([missing expr], 0)[3] = Vec4(this.allPasses);
    alloc_array([missing expr], 0)[0] = Value("output.depth", null);
    alloc_array([missing expr], 0)[1] = Const(0);
    alloc_array([missing expr], 0)[2] = Const(0);
    alloc_array([missing expr], 0)[3] = ALPHA;
    alloc_array([missing expr], 0)[4] = Vec4(this.allPasses);
    alloc_array([missing expr], 0)[0] = Value("output.velocity", 2);
    alloc_array([missing expr], 0)[1] = Const(0);
    alloc_array([missing expr], 0)[2] = Const(0);
    alloc_array([missing expr], 0)[5] = Vec4(this.allPasses);
    this.output = new h3d.pass.Output@905("default", this.allPasses);
    alloc_array([missing expr], 0)[0] = [unknown enum variant];
    alloc_array([missing expr], 0)[1] = [unknown enum variant];
    alloc_array([missing expr], 0)[2] = [unknown enum variant];
    alloc_array([missing expr], 0)[0] = Swiz(Value("output.color", null), this.allPasses);
    alloc_array([missing expr], 0)[1] = Value("output.albedoStrength", 1);
    alloc_array([missing expr], 0)[0] = Vec4(this.allPasses);
    alloc_array([missing expr], 0)[0] = Value("output.normal", 3);
    alloc_array([missing expr], 0)[1] = Value("output.normalStrength", 1);
    alloc_array([missing expr], 0)[1] = Vec4(this.allPasses);
    alloc_array([missing expr], 0)[0] = Value("output.metalness", null);
    alloc_array([missing expr], 0)[1] = Value("output.roughness", null);
    alloc_array([missing expr], 0)[2] = Const(0);
    alloc_array([missing expr], 0)[3] = Value("output.pbrStrength", null);
    alloc_array([missing expr], 0)[2] = Vec4(this.allPasses);
    alloc_array([missing expr], 0)[0] = Value("output.emissive", null);
    alloc_array([missing expr], 0)[1] = Value("output.custom1", null);
    alloc_array([missing expr], 0)[2] = Value("output.occlusion", null);
    alloc_array([missing expr], 0)[3] = Value("output.emissiveStrength", null);
    alloc_array([missing expr], 0)[3] = Vec4(this.allPasses);
    this.decalsOutput = new h3d.pass.Output@905("emissiveDecal", this.allPasses);
    this.pbrDirect = this.directLighting;
    this.dlssSupported = h3d.$Engine.CURRENT.driver.<field59>(null);
  }
}

// <failed to decompile class gfx.Renderer>

static function <none>(e1: other, e2: other): Int {
  // isOfType@387
  if (isOfType(e1, prefab.planet.$PlanetVolumetricLighting)) {
    // isOfType@387
    if (isOfType(e2, prefab.planet.clouds.$CloudsVolumeRendering)) {
      return -1;
    }
  }
  // isOfType@387
  if (isOfType(e1, prefab.planet.clouds.$CloudsVolumeRendering)) {
    // isOfType@387
    if (isOfType(e2, prefab.planet.$PlanetVolumetricLighting)) {
      return 1;
    }
  }
  return 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(o: h3d.scene.Object): prefab.planet.atmosphere.AtmosphereObject {
  // check@14
  if (prefab.planet.atmosphere.$AtmosphereObject.check(o)) {
  }
  return null;
}

static function <none>(col: gfx.Renderer, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.ctx.camera.frustum, null);
}

