// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.pbr.$Renderer extends hl.Class {
  var LIGHTMAP_STENCIL: Int;
  var ALPHA: other;
  var resources: haxe.ds.EnumValueMap;
  var constants: other;
  var viewToViewPrev: h3d.MatrixImpl;
  var tmp: h3d.MatrixImpl;
  var clipToPrevClip: h3d.MatrixImpl;
  var prevClipToClip: h3d.MatrixImpl;

  dynamic function __constructor__(_: h3d.scene.pbr.Environment) {
    this.hzbPass = new h3d.pass.ScreenFx@972(new h3d.shader.HZB@18502(), null);
    [missing expr][0] = Value("output.color", null);
    [missing expr][0] = Value("output.depth", null);
    [missing expr][1] = Const(0);
    [missing expr][2] = Const(0);
    [missing expr][3] = h3d.scene.pbr.$Renderer.ALPHA;
    [missing expr][1] = Vec4(null);
    [missing expr][0] = Value("output.velocity", 2);
    [missing expr][1] = Const(0);
    [missing expr][2] = Const(0);
    [missing expr][2] = Vec4(null);
    this.colorDepthVelocityOutput = new h3d.pass.Output@905("colorDepthVelocityOutput", null);
    [missing expr][0] = Value("output.color", null);
    [missing expr][0] = Value("output.depth", null);
    [missing expr][1] = Const(0);
    [missing expr][2] = Const(0);
    [missing expr][3] = h3d.scene.pbr.$Renderer.ALPHA;
    [missing expr][1] = Vec4(null);
    this.colorDepthOutput = new h3d.pass.Output@905("colorDepth", null);
    [missing expr][0] = [unknown enum variant];
    [missing expr][1] = [unknown enum variant];
    [missing expr][2] = [unknown enum variant];
    [missing expr][0] = Swiz(Value("output.color", null), null);
    [missing expr][1] = Value("output.albedoStrength", 1);
    [missing expr][0] = Vec4(null);
    [missing expr][0] = Value("output.normal", 3);
    [missing expr][1] = Value("output.normalStrength", 1);
    [missing expr][1] = Vec4(null);
    [missing expr][0] = Value("output.metalness", null);
    [missing expr][1] = Value("output.roughness", null);
    [missing expr][2] = Value("output.occlusion", null);
    [missing expr][3] = Value("output.pbrStrength", null);
    [missing expr][2] = Vec4(null);
    [missing expr][0] = Value("output.emissive", null);
    [missing expr][1] = Value("output.custom1", null);
    [missing expr][2] = Value("output.custom2", null);
    [missing expr][3] = Value("output.emissiveStrength", null);
    [missing expr][3] = Vec4(null);
    this.decalsOutput = new h3d.pass.Output@905("decals", null);
    [missing expr][0] = Value("output.color", null);
    [missing expr][0] = Value("output.normal", 3);
    [missing expr][1] = h3d.scene.pbr.$Renderer.ALPHA;
    [missing expr][1] = Vec4(null);
    [missing expr][0] = Value("output.metalness", null);
    [missing expr][1] = Value("output.roughness", null);
    [missing expr][2] = Value("output.occlusion", null);
    [missing expr][3] = h3d.scene.pbr.$Renderer.ALPHA;
    [missing expr][2] = Vec4(null);
    [missing expr][0] = Value("output.emissive", null);
    [missing expr][1] = Value("output.custom1", null);
    [missing expr][2] = Value("output.custom2", null);
    [missing expr][3] = h3d.scene.pbr.$Renderer.ALPHA;
    [missing expr][3] = Vec4(null);
    [missing expr][0] = Value("output.depth", null);
    [missing expr][1] = Const(0);
    [missing expr][2] = Const(0);
    [missing expr][3] = h3d.scene.pbr.$Renderer.ALPHA;
    [missing expr][4] = Vec4(null);
    [missing expr][0] = Value("output.velocity", 2);
    [missing expr][1] = Const(0);
    [missing expr][2] = Const(0);
    [missing expr][5] = Vec4(null);
    this.output = new h3d.pass.Output@905("default", null);
    this.debugShadowMapIndex = 1;
    this.enableTransparency = false;
    this.displayMode = "Pbr";
    this.toneMode = "Reinhard";
    this.skyMode = "Hide";
    this.textures = {albedo: null, depth: null, hdr: null, ldr: null, normal: null, other: null, pbr: null, velocity: null};
    this.indirectEnv = true;
    this.performance = new h3d.pass.ScreenFx@972(new h3d.shader.pbr.PerformanceViewer@18503(), null);
    this.enableFXAA = true;
    this.pbrAlphaMask = new h3d.shader.pbr.AlphaMask@10390();
    this.pbrProps = new h3d.shader.pbr.PropsImport@10389();
    this.pbrDirect = new h3d.shader.pbr.Direct@10388();
    this.pbrIndirect = new h3d.shader.pbr.Indirect@10387();
    this.fxaa = new h3d.pass.FXAA@10385();
    this.depthCopy = new h3d.pass.ScreenFx@972(new h3d.scene.pbr.DepthCopy@18504(), null);
    this.tonemap = new h3d.pass.ScreenFx@972(new h3d.shader.pbr.ToneMapping@17999(), null);
    this.pbrOut = new h3d.pass.ScreenFx@972(new h3d.shader.ScreenShader@973(), null);
    this.slides = new h3d.pass.ScreenFx@972(new h3d.shader.pbr.Slides@18505(), null);
    // __constructor__@4338
    __constructor__(this);
    this.env = env;
    this.defaultPass = new h3d.pass.Output@905("color", null);
    // addShader@3472
    // addShader@3472
    // addShader@3472
    // set_blendSrc@3498
    // set_blendAlphaSrc@3500
    // set_blendDst@3499
    // set_blendAlphaDst@3501
    this.pbrOut.pass.stencil = new h3d.mat.Stencil@688();
    // setOp@3510
    this.pbrOut.pass.stencil.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
    // setFunc@3511
    setFunc(this.pbrOut.pass.stencil, [unknown enum variant], h3d.scene.pbr.$Renderer.LIGHTMAP_STENCIL, h3d.scene.pbr.$Renderer.LIGHTMAP_STENCIL, h3d.scene.pbr.$Renderer.LIGHTMAP_STENCIL);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // refreshProps@14508
    this.refreshProps();
  }
}

class h3d.scene.pbr.$DepthCopy extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.depthTextureChannel__ = [unknown enum variant];
    // __constructor__@6575
    __constructor__(this);
  }
}

// <failed to decompile class h3d.scene.pbr.Renderer>

static function <none>(col: h3d.scene.pbr.Renderer, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.ctx.camera.frustum, null);
}

static function <none>(col: h3d.scene.pbr.Renderer, _: h3d.col.Collider): Bool {
  return reg1.<field2>(col.ctx.camera.frustum, null);
}

// <failed to decompile function <none>@26554>

