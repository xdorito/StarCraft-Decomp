// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.Planet extends prefab.planet.HierarchicalSphere {
  var triplanarSharpness: Float;
  var triplanarMaterialSharpness: Float;
  var normalStrength: Float;
  var flattenPower: Float;
  var flattenNormalMin: Float;
  var subdivision: Int;
  var extraLODRadius: Float;
  var walkExtraLODRadius: Float;
  var extraSubdivision: Int;
  var extraDepth: Int;
  var walkExtraDepth: Int;
  var density: Float;
  var stampFlattenNormalMin: Float;
  var walkDisplacementFactor: Float;
  var materialGradientRange: Float;
  var normalSlopeThreshold: Float;
  var normalSlopeIntensity: Float;
  var normalSlopeSmoothness: Float;
  var poleIntensity: Float;
  var poleRange: Float;
  var lodFactor: Float;
  var heightMapTiling: Float;
  var heightMapFarTiling: Float;
  var heightScaleRatio: Float;
  var radius: Float;
  var debugTiling: Bool;
  var debugNormal: Bool;
  var debugTriplanar: Bool;
  var debugBiomeMaskNoise: Bool;
  var debugBiomeMask: Bool;
  var heightNearest: Bool;
  var normalNearest: Bool;
  var erosionNearest: Bool;
  var debugStamp: Bool;
  var debugWalk: Bool;
  var flatAlbedo: <none>;
  var flatGradPos: Float;
  var flatNormal: <none>;
  var flatPbr: <none>;
  var flatDisplacement: Float;
  var flatNormalStrength: Float;
  var flatEmissivePower: Float;
  var closeTiling: Float;
  var middleTiling: Float;
  var farTiling: Float;
  var materialClose: Float;
  var materialMiddle: Float;
  var materialFar: Float;
  var closeTilingWalk: Float;
  var middleTilingWalk: Float;
  var farTilingWalk: Float;
  var materialCloseWalk: Float;
  var materialMiddleWalk: Float;
  var materialFarWalk: Float;
  var erosionAlbedo: <none>;
  var erosionGradPos: Float;
  var erosionNormal: <none>;
  var erosionPbr: <none>;
  var erosionDisplacement: Float;
  var erosionNormalStrength: Float;
  var erosionEmissivePower: Float;
  var erosionLocalIntensity: Float;
  var erosionCloseTiling: Float;
  var erosionMiddleTiling: Float;
  var erosionFarTiling: Float;
  var erosionClose: Float;
  var erosionMiddle: Float;
  var erosionFar: Float;
  var erosionCloseTilingWalk: Float;
  var erosionMiddleTilingWalk: Float;
  var erosionFarTilingWalk: Float;
  var erosionCloseWalk: Float;
  var erosionMiddleWalk: Float;
  var erosionFarWalk: Float;
  var grassAlbedo: <none>;
  var grassGradPos: Float;
  var grassNormal: <none>;
  var grassPbr: <none>;
  var grassDisplacement: Float;
  var grassNormalStrength: Float;
  var grassEmissivePower: Float;
  var grassHueVarTiling: Float;
  var grassStart: Float;
  var grassEnd: Float;
  var grassCloseTiling: Float;
  var grassMiddleTiling: Float;
  var grassFarTiling: Float;
  var grassClose: Float;
  var grassMiddle: Float;
  var grassFar: Float;
  var grassCloseTilingWalk: Float;
  var grassMiddleTilingWalk: Float;
  var grassFarTilingWalk: Float;
  var grassCloseWalk: Float;
  var grassMiddleWalk: Float;
  var grassFarWalk: Float;
  var slopeAlbedo: <none>;
  var slopeGradPos: Float;
  var slopeNormal: <none>;
  var slopePbr: <none>;
  var slopeDisplacement: Float;
  var slopeNormalStrength: Float;
  var slopeFlattenReducePower: Float;
  var slopeEmissivePower: Float;
  var VERTICAL_SLOPE: Bool;
  var slopeCloseTiling: Float;
  var slopeMiddleTiling: Float;
  var slopeFarTiling: Float;
  var slopeClose: Float;
  var slopeMiddle: Float;
  var slopeFar: Float;
  var slopeCloseTilingWalk: Float;
  var slopeMiddleTilingWalk: Float;
  var slopeFarTilingWalk: Float;
  var slopeCloseWalk: Float;
  var slopeMiddleWalk: Float;
  var slopeFarWalk: Float;
  var colorGradient: Dynamic;
  var farColorGradient: Dynamic;
  var grassGradient: Dynamic;
  var propsGradient: Dynamic;
  var bigPropsGradient: Dynamic;
  var heightBlendPower: Float;
  var heightBlendSmoothness: Float;
  var erosionBlendSmoothness: Float;
  var heightMap: <none>;
  var erosionMap: <none>;
  var globalTexture: <none>;
  var flattenTexture: <none>;
  var flattenScale: Float;
  var biomeMaskNoiseTexture: <none>;
  var biomeMaskNoiseScale: Float;
  var biomeMaskNoiseIntensity: Float;
  var farStampGradientOffset: Float;
  var farStampOpacity: Float;
  var parallaxWalkRange: Float;
  var parallaxShipRange: Float;
  var parallaxFadeRatio: Float;
  var parallaxAmount: Float;
  var parallaxQuality: Int;
  var fancyColor: Int;
  var generationUID: Int;
  var gradientName: <none>;
  var externalBaseShaders: hl.types.ArrayObj;
  var stamps: hl.types.ArrayObj;
  var randomPropsConfig: other;
  static var NOT_GENERATED: Int;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.planet.Planet, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.stamps = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.externalBaseShaders = <none>(alloc_array([missing expr], 0));
    this.generationUID = -1;
    this.fancyColor = 16711935;
    this.parallaxQuality = 1;
    this.parallaxAmount = 0;
    this.parallaxFadeRatio = 0.5;
    this.parallaxShipRange = 75;
    this.parallaxWalkRange = 15;
    this.farStampOpacity = 0.5;
    this.farStampGradientOffset = 0.75;
    this.biomeMaskNoiseIntensity = 0;
    this.biomeMaskNoiseScale = 1;
    this.flattenScale = 1;
    this.erosionBlendSmoothness = 1;
    this.heightBlendSmoothness = 1;
    this.heightBlendPower = 5;
    this.slopeFarWalk = 2000;
    this.slopeMiddleWalk = 1000;
    this.slopeCloseWalk = 100;
    this.slopeFarTilingWalk = 2000;
    this.slopeMiddleTilingWalk = 1000;
    this.slopeCloseTilingWalk = 50;
    this.slopeFar = 2000;
    this.slopeMiddle = 1000;
    this.slopeClose = 100;
    this.slopeFarTiling = 2000;
    this.slopeMiddleTiling = 1000;
    this.slopeCloseTiling = 50;
    this.slopeEmissivePower = 0;
    this.slopeFlattenReducePower = 2;
    this.slopeNormalStrength = 1;
    this.slopeDisplacement = 100;
    this.slopeGradPos = 1;
    this.grassFarWalk = 2000;
    this.grassMiddleWalk = 1000;
    this.grassCloseWalk = 100;
    this.grassFarTilingWalk = 2000;
    this.grassMiddleTilingWalk = 1000;
    this.grassCloseTilingWalk = 50;
    this.grassFar = 2000;
    this.grassMiddle = 1000;
    this.grassClose = 100;
    this.grassFarTiling = 2000;
    this.grassMiddleTiling = 1000;
    this.grassCloseTiling = 50;
    this.grassEnd = 0.8;
    this.grassStart = 0.4;
    this.grassHueVarTiling = 60;
    this.grassEmissivePower = 0;
    this.grassNormalStrength = 1;
    this.grassDisplacement = 100;
    this.grassGradPos = 0;
    this.erosionFarWalk = 2000;
    this.erosionMiddleWalk = 1000;
    this.erosionCloseWalk = 100;
    this.erosionFarTilingWalk = 2000;
    this.erosionMiddleTilingWalk = 1000;
    this.erosionCloseTilingWalk = 50;
    this.erosionFar = 2000;
    this.erosionMiddle = 1000;
    this.erosionClose = 100;
    this.erosionFarTiling = 2000;
    this.erosionMiddleTiling = 1000;
    this.erosionCloseTiling = 50;
    this.erosionLocalIntensity = 1;
    this.erosionEmissivePower = 0;
    this.erosionNormalStrength = 1;
    this.erosionDisplacement = 100;
    this.erosionGradPos = 0.5;
    this.materialFarWalk = 2000;
    this.materialMiddleWalk = 1000;
    this.materialCloseWalk = 100;
    this.farTilingWalk = 2000;
    this.middleTilingWalk = 1000;
    this.closeTilingWalk = 50;
    this.materialFar = 2000;
    this.materialMiddle = 1000;
    this.materialClose = 100;
    this.farTiling = 2000;
    this.middleTiling = 1000;
    this.closeTiling = 50;
    this.flatEmissivePower = 0;
    this.flatNormalStrength = 1;
    this.flatDisplacement = 100;
    this.flatGradPos = 0;
    this.debugWalk = false;
    this.debugStamp = false;
    this.erosionNearest = false;
    this.normalNearest = false;
    this.heightNearest = false;
    this.debugBiomeMask = false;
    this.debugBiomeMaskNoise = false;
    this.debugTriplanar = false;
    this.debugNormal = false;
    this.debugTiling = false;
    this.radius = 64000;
    this.heightScaleRatio = 70;
    this.heightMapFarTiling = 2;
    this.heightMapTiling = 5;
    this.lodFactor = 1.5;
    this.poleRange = 0.01;
    this.poleIntensity = 1;
    this.normalSlopeSmoothness = 5;
    this.normalSlopeIntensity = 0.1;
    this.normalSlopeThreshold = 0.8;
    this.materialGradientRange = 0.2;
    this.walkDisplacementFactor = 10;
    this.stampFlattenNormalMin = 0.3;
    this.density = 100;
    this.walkExtraDepth = 4;
    this.extraDepth = 2;
    this.extraSubdivision = 50;
    this.walkExtraLODRadius = 3;
    this.extraLODRadius = 4;
    this.subdivision = 30;
    this.flattenNormalMin = 0.08;
    this.flattenPower = 2;
    this.normalStrength = 1.5;
    this.triplanarMaterialSharpness = 1;
    this.triplanarSharpness = 10;
    // __constructor__@7736
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.$Planet.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 162)[0] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "triplanarSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "triplanarMaterialSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[2] = {defaultValue: 1.5, hasSetter: false, meta: new dynobj@10325(), name: "normalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[3] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "flattenPower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[4] = {defaultValue: 0.08, hasSetter: false, meta: new dynobj@10325(), name: "flattenNormalMin", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[5] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "subdivision", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[6] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "extraLODRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[7] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "walkExtraLODRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[8] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "extraSubdivision", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[9] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "extraDepth", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[10] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "walkExtraDepth", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[11] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "density", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[12] = {defaultValue: 0.3, hasSetter: false, meta: new dynobj@10325(), name: "stampFlattenNormalMin", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[13] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "walkDisplacementFactor", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[14] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "materialGradientRange", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[15] = {defaultValue: 0.8, hasSetter: false, meta: new dynobj@10325(), name: "normalSlopeThreshold", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[16] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "normalSlopeIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[17] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "normalSlopeSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "poleIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[19] = {defaultValue: 0.01, hasSetter: false, meta: new dynobj@10325(), name: "poleRange", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[20] = {defaultValue: 1.5, hasSetter: false, meta: new dynobj@10325(), name: "lodFactor", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[21] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "heightMapTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[22] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "heightMapFarTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[23] = {defaultValue: 70, hasSetter: false, meta: new dynobj@10325(), name: "heightScaleRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[24] = {defaultValue: 64000, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[26] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugTriplanar", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugBiomeMaskNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugBiomeMask", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[30] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "heightNearest", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[31] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "normalNearest", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[32] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "erosionNearest", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[33] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugStamp", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[34] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flatAlbedo", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[35] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "flatGradPos", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[36] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flatNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[37] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flatPbr", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[38] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "flatDisplacement", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[39] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "flatNormalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[40] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "flatEmissivePower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[41] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "closeTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[42] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "middleTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[43] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "farTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[44] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "materialClose", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[45] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "materialMiddle", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[46] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "materialFar", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[47] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "closeTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[48] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "middleTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[49] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "farTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[50] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "materialCloseWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[51] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "materialMiddleWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[52] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "materialFarWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[53] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "erosionAlbedo", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[54] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "erosionGradPos", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[55] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "erosionNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[56] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "erosionPbr", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[57] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "erosionDisplacement", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[58] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "erosionNormalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[59] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "erosionEmissivePower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[60] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "erosionLocalIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[61] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "erosionCloseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[62] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "erosionMiddleTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[63] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "erosionFarTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[64] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "erosionClose", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[65] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "erosionMiddle", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[66] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "erosionFar", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[67] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "erosionCloseTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[68] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "erosionMiddleTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[69] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "erosionFarTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[70] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "erosionCloseWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[71] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "erosionMiddleWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[72] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "erosionFarWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[73] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "grassAlbedo", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[74] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "grassGradPos", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[75] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "grassNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[76] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "grassPbr", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[77] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "grassDisplacement", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[78] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "grassNormalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[79] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "grassEmissivePower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[80] = {defaultValue: 60, hasSetter: false, meta: new dynobj@10325(), name: "grassHueVarTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[81] = {defaultValue: 0.4, hasSetter: false, meta: new dynobj@10325(), name: "grassStart", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[82] = {defaultValue: 0.8, hasSetter: false, meta: new dynobj@10325(), name: "grassEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[83] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "grassCloseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[84] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "grassMiddleTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[85] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "grassFarTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[86] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "grassClose", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[87] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "grassMiddle", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[88] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "grassFar", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[89] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "grassCloseTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[90] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "grassMiddleTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[91] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "grassFarTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[92] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "grassCloseWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[93] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "grassMiddleWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[94] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "grassFarWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[95] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "slopeAlbedo", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[96] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "slopeGradPos", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[97] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "slopeNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[98] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "slopePbr", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[99] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "slopeDisplacement", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[100] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "slopeNormalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[101] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "slopeFlattenReducePower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[102] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "slopeEmissivePower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[103] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "VERTICAL_SLOPE", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[104] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "slopeCloseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[105] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "slopeMiddleTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[106] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "slopeFarTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[107] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "slopeClose", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[108] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "slopeMiddle", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[109] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "slopeFar", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[110] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "slopeCloseTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[111] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "slopeMiddleTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[112] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "slopeFarTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[113] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "slopeCloseWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[114] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "slopeMiddleWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[115] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "slopeFarWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[116] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "colorGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[117] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "farColorGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[118] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "grassGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[119] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "propsGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[120] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "bigPropsGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[121] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "heightBlendPower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[122] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "heightBlendSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[123] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "erosionBlendSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[124] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "heightMap", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[125] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "erosionMap", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[126] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "globalTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[127] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flattenTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[128] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "flattenScale", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[129] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "biomeMaskNoiseTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[130] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "biomeMaskNoiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[131] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "biomeMaskNoiseIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[132] = {defaultValue: 0.75, hasSetter: false, meta: new dynobj@10325(), name: "farStampGradientOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[133] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "farStampOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[134] = {defaultValue: 15, hasSetter: false, meta: new dynobj@10325(), name: "parallaxWalkRange", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[135] = {defaultValue: 75, hasSetter: false, meta: new dynobj@10325(), name: "parallaxShipRange", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[136] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "parallaxFadeRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[137] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "parallaxAmount", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[138] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "parallaxQuality", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[139] = {defaultValue: 16711935, hasSetter: false, meta: new dynobj@10325(), name: "fancyColor", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[140] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "generationUID", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[141] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "stamps", type: null};
      alloc_array([missing expr], 162)[142] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "SPHERE", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[143] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "OCCLUSION", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[144] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "DEBUG_SPIDER", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 162)[145] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 162)[146] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 162)[147] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[148] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[149] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[150] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[151] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[152] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[153] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[154] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 162)[155] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 162)[156] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 162)[157] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 162)[158] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 162)[159] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 162)[160] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 162)[161] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.$Planet.serializablePropsFields = <none>(alloc_array([missing expr], 162));
    }
    return prefab.planet.$Planet.serializablePropsFields;
  }

  static function emptyStamp(): other {
    return {heightScale: 1, latitude: 0, longitude: 0, mask: null, offset: 0, resmask: null, rotate: 0, size: 0, texture: null};
  }

  function isGenerated(): Bool {
    if (this.generationUID != -1) {
    }
    return false;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    if (this.randomPropsConfig == null) {
      var random = new hxd.Rand@940(this.generationUID);
      // createRandomConfig@39126
      this.randomPropsConfig = createRandomConfig(random, 0);
    }
    if (null == null) {
    } else {
      // closure : <none>@39136
    }
    // findAll@4790
    var randomProps = findAll(this, prefab.planet.props.$RandomProp, null.<none>, true, null);
    while (randomProps.length > 0) {
      if (randomProps.length <= 0) {
        var randomProp = null;
      }
      randomProp = randomProps.array[0];
      0++;
      randomProp.config = this.randomPropsConfig;
    }
    return new prefab.planet.PlanetObject@954(this, this.subdivision, parent3d);
  }

  function updateColorShift(_: prefab.planet.PlanetObject) {
    if (po.hsvTransform != null) {
      // dispose@2617
      po.hsvTransform.dispose();
      po.hsvTransform = null;
    }
    // getTextureType@31205
    if (getTextureType(this.colorGradient) != "gradient") {
      // fromColor@2883
      po.hsvTransform = fromColor(16711935, null);
      return;
    }
    // getGradientData@23894
    var gradientData = getGradientData(this.colorGradient);
    var farGradientData = if (this.farColorGradient != null) {
      // getGradientData@23894
      getGradientData(this.farColorGradient);
    } else {
      gradientData;
    };
    var resolution = farGradientData.resolution;
    var grassData = null;
    if (this.grassGradient != null) {
      // getTextureType@31205
      if (getTextureType(this.grassGradient) == "gradient") {
        // getGradientData@23894
        grassData = getGradientData(this.grassGradient);
      }
    }
    var computeHSVTransform = new prefab.planet.ComputeHSVTransform@33923();
    if (this.flatAlbedo != null) {
      // load@11797
      // toTexture@11785
    } else {
      // fromColor@2883
    }
    computeHSVTransform.flatMap__ = fromColor(16711935, null);
    if (this.erosionAlbedo != null) {
      // load@11797
      // toTexture@11785
    } else {
      // fromColor@2883
    }
    computeHSVTransform.erosionMap__ = fromColor(16711935, null);
    if (this.slopeAlbedo != null) {
      // load@11797
      // toTexture@11785
    } else {
      // fromColor@2883
    }
    computeHSVTransform.slopeMap__ = fromColor(16711935, null);
    if (grassData != null) {
      // textureFromData@25716
    } else {
      // fromColor@2883
    }
    computeHSVTransform.grassGradient__ = fromColor(16711935, null);
    if (farGradientData != null) {
      // textureFromData@25716
    } else {
      // fromColor@2883
    }
    computeHSVTransform.gradient__ = fromColor(16711935, null);
    if (farGradientData != null) {
      // textureFromData@25716
    } else {
      // fromColor@2883
    }
    computeHSVTransform.farGradient__ = fromColor(16711935, null);
    // toColorHSV@3669
    computeHSVTransform.fancyColor__ = new h3d.VectorImpl@664(this.fancyColor >> 16 && 255 * 0.00392156862745098, this.fancyColor >> 8 && 255 * 0.00392156862745098, this.fancyColor && 255 * 0.00392156862745098).toColorHSV();
    computeHSVTransform.fancyColor__.x = computeHSVTransform.fancyColor__.x / 6.283185307179586;
    computeHSVTransform.width__ = resolution;
    [missing expr][0] = [unknown enum variant];
    if ([missing expr] != null) {
    }
  }

  function getHeightScale(): Float {
    return this.heightScaleRatio * 0.01 * 0.1 * this.radius / this.heightMapTiling;
  }

  function updateShader(sh: prefab.planet.PlanetObject, _: prefab.planet.PlanetBaseVertexShader) {
    sh.planetRadius__ = this.radius;
    // getHeightScale@7740
    sh.heightScale__ = this.getHeightScale();
    sh.triplanarSharpness__ = this.triplanarSharpness;
    sh.heightCloseTiling__ = this.heightMapTiling;
    sh.heightFarTiling__ = this.heightMapFarTiling;
    if (this.globalTexture != null) {
      // load@11797
      // toTexture@11785
    } else {
      // fromColor@2883
    }
    sh.globalMap__ = fromColor(0, null);
    // set_wrap@2624
    if (this.flattenTexture != null) {
      // load@11797
      // toTexture@11785
    } else {
      // fromColor@2883
    }
    sh.flattenMap__ = fromColor(0, null);
    // set_wrap@2624
    sh.flattenScale__ = this.flattenScale;
    sh.poleIntensity__ = this.poleIntensity;
    sh.poleRange__ = this.poleRange;
    if (this.biomeMaskNoiseTexture != null) {
      // load@11797
      // toTexture@11785
    } else {
      // fromColor@2883
    }
    sh.biomeMaskNoiseMap__ = fromColor(0, null);
    // set_wrap@2624
    sh.biomeMaskNoiseScale__ = this.biomeMaskNoiseScale;
    sh.biomeMaskNoiseIntensity__ = this.biomeMaskNoiseIntensity;
    // toTexture@7802
    var heightMapTex = po.heightMap.toTexture();
    // set_wrap@2624
    sh.heightMap__ = heightMapTex;
    sh.waterHeightMapMask__ = heightMapTex;
    // hasWater@7398
    if (po.hasWater()) {
      // getWaterHeightMap@7400
      sh.heightMap__ = po.getWaterHeightMap();
      // getWaterHeightMapMask@7401
      sh.waterHeightMapMask__ = po.getWaterHeightMapMask();
    }
    sh.farStampGradientOffset__ = this.farStampGradientOffset;
    sh.farStampOpacity__ = this.farStampOpacity;
    sh.constModified = true;
    sh.stampCount__ = this.stamps.length;
    sh.stampMatrices__ = po.resources.stampMatrices;
    sh.stampInfos__ = po.resources.stampInfos;
    sh.stampHeights__ = po.resources.stampHeights;
    sh.stampMasks__ = po.resources.stampMasks;
    // set_waterErosion@7450
    // check@14
    var sPlanet = if (prefab.planet.$PlanetBaseShader.check(sh)) {
      sh;
    } else {
      null;
    };
    if (sPlanet != null) {
      sPlanet.constModified = true;
      sPlanet.materialCount__ = 4;
      sPlanet.materialParams__ = po.resources.materialParams;
      sPlanet.materialParamsWalk__ = po.resources.materialParamsWalk;
      sPlanet.constModified = true;
      sPlanet.VERTICAL_SLOPE__ = this.VERTICAL_SLOPE;
      sPlanet.albedos__ = po.resources.albedos;
      sPlanet.normals__ = po.resources.normals;
      sPlanet.pbrs__ = po.resources.pbrs;
      sPlanet.triplanarMaterialSharpness__ = this.triplanarMaterialSharpness;
      sPlanet.normalStrength__ = this.heightScaleRatio * 0.01 * this.normalStrength;
      sPlanet.heightBlendPower__ = this.heightBlendPower;
    }
    sPlanet.heightBlendSmoothness__ = 0.0000001;
    sPlanet.erosionBlendSmoothness__ = 0.0000001;
    // toTexture@7802
    sPlanet.erosionMap__ = po.erosionMap.toTexture();
    // set_wrap@2624
    sPlanet.erosionLocalIntensity__ = this.erosionLocalIntensity;
    sPlanet.hsvTransformTex__ = po.hsvTransform;
    sPlanet.gradientRange__ = this.materialGradientRange * 0.5;
    sPlanet.flatGradPos__ = this.flatGradPos;
    sPlanet.erosionGradPos__ = this.erosionGradPos;
    sPlanet.slopeGradPos__ = this.slopeGradPos;
    sPlanet.slopeFlattenReducePower__ = this.slopeFlattenReducePower;
    sPlanet.normalSlopeThreshold__ = this.normalSlopeThreshold;
    sPlanet.normalSlopeSmoothness__ = this.normalSlopeSmoothness;
    sPlanet.normalSlopeIntensity__ = this.normalSlopeIntensity;
    sPlanet.parallaxShipFadeRange__ = this.parallaxShipRange * this.parallaxFadeRatio;
    sPlanet.parallaxShipFadeStart__ = this.parallaxShipRange - sPlanet.parallaxShipFadeRange__;
    sPlanet.parallaxWalkFadeRange__ = this.parallaxWalkRange * this.parallaxFadeRatio;
    sPlanet.parallaxWalkFadeStart__ = this.parallaxWalkRange - sPlanet.parallaxWalkFadeRange__;
    sPlanet.parallaxAmount__ = this.parallaxAmount;
    sPlanet.constModified = true;
    if (0 > this.parallaxQuality) {
    } else {
      if (this.parallaxQuality > 3) {
      }
    }
    sPlanet.PARALLAX_QUALITY__ = this.parallaxQuality;
    sPlanet.grassStart__ = this.grassStart;
    sPlanet.grassEnd__ = this.grassEnd;
  }

  function updateInstance(_: <none>) {
    // updateInstance@7728
    this.updateInstance(propName);
    if (null == null) {
    } else {
      // closure : <none>@32440
    }
    // findAll@4790
    var curves = findAll(this, hrt.prefab.$Curve, null.<none>, null, null);
    // check@14
    var po = if (prefab.planet.$PlanetObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    // set_radius@7337
    // set_subdivision@7343
    po.curves = curves;
    po.extraDepth = this.extraDepth;
    // set_extraSubdivision@7342
    po.extraLODRadius = this.extraLODRadius;
    po.walkExtraDepth = this.walkExtraDepth;
    po.walkExtraLODRadius = this.walkExtraLODRadius;
    po.walkingParams = {lodFactor: this.lodFactor};
    po.flyingParams = {lodFactor: this.lodFactor};
    // set_density@7338
    po.flattenClose = this.radius * 0.1;
    po.flattenFar = this.radius * 0.5;
    po.flattenPower = this.flattenPower;
    po.flattenNormalMin = this.flattenNormalMin;
    po.stampFlattenNormalMin = this.stampFlattenNormalMin;
    var planetShader = po.planetShader;
    if (this.heightMap != null) {
      // load@11797
      // toImage@11788
    }
    po.heightMap = null;
    if (this.erosionMap != null) {
      // load@11797
      // toImage@11788
    }
    po.erosionMap = null;
    if (this.globalTexture != null) {
      // load@11797
      // toImage@11788
    }
    po.globalMap = null;
    if (this.flattenTexture != null) {
      // load@11797
      // toImage@11788
    }
    po.flattenMap = null;
    if (this.biomeMaskNoiseTexture != null) {
      // load@11797
      // toImage@11788
    }
    po.biomeMaskNoiseMap = null;
    // updateColorShift@7739
    this.updateColorShift(po);
    // loadPlanetResource@7404
    po.loadPlanetResource();
    // updateWalkingParams@7361
    po.updateWalkingParams();
    if (this.debugWalk) {
      // walking@7362
      po.walking(true);
    } else {
      // walking@7362
      po.walking(false);
    }
    planetShader.constModified = true;
    planetShader.DEBUG_TILING__ = this.debugTiling;
    planetShader.constModified = true;
    planetShader.NORMAL_GROUND_TRUTH__ = this.debugNormal;
    planetShader.constModified = true;
    planetShader.DEBUG_TRIPLANAR__ = this.debugTriplanar;
    planetShader.constModified = true;
    planetShader.DEBUG_BIOME_MASK_NOISE__ = this.debugBiomeMaskNoise;
    planetShader.constModified = true;
    planetShader.DEBUG_BIOME_MASK__ = this.debugBiomeMask;
    po.debugStamp = this.debugStamp;
    po.heightNearest = this.heightNearest;
    po.erosionNearest = this.erosionNearest;
    po.normalNearest = this.normalNearest;
    if (propName != "radius") {
    }
    if (propName == "subdivision") {
      // set_subdivision@7343
      // set_radius@7337
    }
    while (this.externalBaseShaders.length > 0) {
      if (this.externalBaseShaders.length <= 0) {
        var s = null;
      }
      s = this.externalBaseShaders.array[0];
      0++;
      // updateShader@7741
      this.updateShader(po, s);
    }
  }

  function postMakeInstance() {
    // postMakeInstance@4772
    this.postMakeInstance();
    if (null == null) {
    } else {
      // closure : <none>@31790
    }
    // findAll@4790
    var effects = findAll(this, hrt.prefab.rfx.$RendererFX, null.<none>, true, null);
    var po = this.local3d;
    // alloc_array@333
    // <none>@334
    po.effects = <none>(alloc_array([missing expr], 0));
    while (effects.length > 0) {
      if (effects.length <= 0) {
        var e = null;
      }
      e = effects.array[0];
      0++;
      // isOfType@387
      if (!isOfType(e._parent, prefab.$AmbianceVolume)) {
        // push@64
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@7729
    reg2.edit2(ctx);
    var addStampBtn = null;
    var removeStampBtn = null;
    var stampsEl = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Common Params");
    element = new hide.kit.Range@16892(element, "density", 1, 500);
    element = new hide.kit.Range@16892("Density [%]");
    element.fieldName = "density";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = reg2;
    // closure : <none>@39137
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.density = temp.0.get_value();
    };
    // closure : <none>@39138
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "subdivision", 2, 255);
    element = new hide.kit.Range@16892("Subdivision");
    element.int = true;
    element.fieldName = "subdivision";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39139
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.subdivision = temp.1.get_value();
    };
    // closure : <none>@39140
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "extraLODRadius", 1, 8);
    element = new hide.kit.Range@16892("Extra LODRadius");
    element.fieldName = "extraLODRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39141
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.extraLODRadius = temp.1.get_value();
    };
    // closure : <none>@39142
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "walkExtraLODRadius", 0, 4);
    element = new hide.kit.Range@16892("Walk Extra LODRadius");
    element.fieldName = "walkExtraLODRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39143
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.walkExtraLODRadius = temp.1.get_value();
    };
    // closure : <none>@39144
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "extraDepth", 0, 4);
    element = new hide.kit.Range@16892("Extra Depth");
    element.int = true;
    element.fieldName = "extraDepth";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39145
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.extraDepth = temp.1.get_value();
    };
    // closure : <none>@39146
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "walkExtraDepth", 0, 64);
    element = new hide.kit.Range@16892("Walk Extra Depth");
    element.int = true;
    element.fieldName = "walkExtraDepth";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39147
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.walkExtraDepth = temp.1.get_value();
    };
    // closure : <none>@39148
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "extraSubdivision", 0, 100);
    element = new hide.kit.Range@16892("Extra Subdivision");
    element.int = true;
    element.fieldName = "extraSubdivision";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39149
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.extraSubdivision = temp.1.get_value();
    };
    // closure : <none>@39150
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "triplanarSharpness", 1, 100);
    element = new hide.kit.Range@16892("Triplanar Sharpness");
    element.fieldName = "triplanarSharpness";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39151
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.triplanarSharpness = temp.1.get_value();
    };
    // closure : <none>@39152
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "triplanarMaterialSharpness", 1, 100);
    element = new hide.kit.Range@16892("Triplanar Material Sharpness");
    element.fieldName = "triplanarMaterialSharpness";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39153
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.triplanarMaterialSharpness = temp.1.get_value();
    };
    // closure : <none>@39154
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "normalStrength", 0, 1);
    element = new hide.kit.Range@16892("Normal Strength");
    element.fieldName = "normalStrength";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39155
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.normalStrength = temp.1.get_value();
    };
    // closure : <none>@39156
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "flattenPower", 0, 10);
    element = new hide.kit.Range@16892("Flatten Power");
    element.fieldName = "flattenPower";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39157
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flattenPower = temp.1.get_value();
    };
    // closure : <none>@39158
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "flattenNormalMin", 0, 1);
    element = new hide.kit.Range@16892("Flatten Normal Min");
    element.fieldName = "flattenNormalMin";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39159
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flattenNormalMin = temp.1.get_value();
    };
    // closure : <none>@39160
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "poleIntensity", 0, 1);
    element = new hide.kit.Range@16892("Pole Intensity");
    element.fieldName = "poleIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39161
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.poleIntensity = temp.1.get_value();
    };
    // closure : <none>@39162
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "poleRange", 0, 1);
    element = new hide.kit.Range@16892("Pole Range");
    element.fieldName = "poleRange";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39163
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.poleRange = temp.1.get_value();
    };
    // closure : <none>@39164
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "stampFlattenNormalMin", 0, 1);
    element = new hide.kit.Range@16892("Stamp Flatten Normal Min");
    element.fieldName = "stampFlattenNormalMin";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39165
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.stampFlattenNormalMin = temp.1.get_value();
    };
    // closure : <none>@39166
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "materialGradientRange", 0, 1);
    element = new hide.kit.Range@16892("Material Gradient Range");
    element.fieldName = "materialGradientRange";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39167
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.materialGradientRange = temp.1.get_value();
    };
    // closure : <none>@39168
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "normalSlopeThreshold", 0, 1);
    element = new hide.kit.Range@16892("Normal Slope Threshold");
    element.fieldName = "normalSlopeThreshold";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39169
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.normalSlopeThreshold = temp.1.get_value();
    };
    // closure : <none>@39170
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "normalSlopeSmoothness", 0, 1);
    element = new hide.kit.Range@16892("Normal Slope Smoothness");
    element.fieldName = "normalSlopeSmoothness";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39171
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.normalSlopeSmoothness = temp.1.get_value();
    };
    // closure : <none>@39172
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "normalSlopeIntensity", 0, 1);
    element = new hide.kit.Range@16892("Normal Slope Intensity");
    element.fieldName = "normalSlopeIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39173
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.normalSlopeIntensity = temp.1.get_value();
    };
    // closure : <none>@39174
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Terrain Height And Normal");
    element = new hide.kit.Range@16892(element, "lodFactor", 1, 4);
    element = new hide.kit.Range@16892("Lod Pow");
    element.fieldName = "lodFactor";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39175
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.lodFactor = temp.1.get_value();
    };
    // closure : <none>@39176
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "heightScaleRatio", 0, 200);
    element = new hide.kit.Range@16892("Height Scale [%]");
    element.fieldName = "heightScaleRatio";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39177
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightScaleRatio = temp.1.get_value();
    };
    // closure : <none>@39178
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "radius", 1000, 100000);
    element = new hide.kit.Range@16892("Radius");
    element.fieldName = "radius";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39179
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.radius = temp.1.get_value();
    };
    // closure : <none>@39180
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.File@16481(element, "heightMap");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "heightMap";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39181
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightMap = temp.1.get_value();
    };
    // closure : <none>@39182
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "erosionMap");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "erosionMap";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39183
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionMap = temp.1.get_value();
    };
    // closure : <none>@39184
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "globalTexture");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "globalTexture";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39185
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.globalTexture = temp.1.get_value();
    };
    // closure : <none>@39186
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "flattenTexture");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "flattenTexture";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39187
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flattenTexture = temp.1.get_value();
    };
    // closure : <none>@39188
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Range@16892(element, "flattenScale", 1, 10);
    element = new hide.kit.Range@16892("Flatten Scale");
    element.fieldName = "flattenScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39189
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flattenScale = temp.1.get_value();
    };
    // closure : <none>@39190
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.File@16481(element, "biomeMaskNoiseTexture");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "biomeMaskNoiseTexture";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39191
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.biomeMaskNoiseTexture = temp.1.get_value();
    };
    // closure : <none>@39192
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Range@16892(element, "biomeMaskNoiseScale", 1, 1000);
    element = new hide.kit.Range@16892("Biome Mask Noise Scale");
    element.fieldName = "biomeMaskNoiseScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39193
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.biomeMaskNoiseScale = temp.1.get_value();
    };
    // closure : <none>@39194
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "biomeMaskNoiseIntensity", 0, 1000);
    element = new hide.kit.Range@16892("Biome Mask Noise Intensity");
    element.fieldName = "biomeMaskNoiseIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39195
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.biomeMaskNoiseIntensity = temp.1.get_value();
    };
    // closure : <none>@39196
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "heightMapTiling", 0, 1);
    element = new hide.kit.Range@16892("Close Tiling");
    element.fieldName = "heightMapTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39197
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightMapTiling = temp.1.get_value();
    };
    // closure : <none>@39198
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "heightMapFarTiling", 0, 5);
    element = new hide.kit.Range@16892("Far Tiling");
    element.fieldName = "heightMapFarTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39199
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightMapFarTiling = temp.1.get_value();
    };
    // closure : <none>@39200
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "farStampGradientOffset", 0, 1);
    element = new hide.kit.Range@16892("Far Stamp Gradient Offset");
    element.fieldName = "farStampGradientOffset";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39201
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.farStampGradientOffset = temp.1.get_value();
    };
    // closure : <none>@39202
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "farStampOpacity", 0, 1);
    element = new hide.kit.Range@16892("Far Stamp Opacity");
    element.fieldName = "farStampOpacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39203
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.farStampOpacity = temp.1.get_value();
    };
    // closure : <none>@39204
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Props");
    element = new hide.kit.Texture@24885(element, "propsGradient");
    // set_label@24711
    element.fieldName = "propsGradient";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39205
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.propsGradient = temp.1.get_value();
    };
    // closure : <none>@39206
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Texture@24885(element, "bigPropsGradient");
    // set_label@24711
    element.fieldName = "bigPropsGradient";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39207
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.bigPropsGradient = temp.1.get_value();
    };
    // closure : <none>@39208
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Materials");
    element = new hide.kit.Texture@24885(element, "colorGradient");
    // set_label@24711
    element.fieldName = "colorGradient";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39209
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.colorGradient = temp.1.get_value();
    };
    // closure : <none>@39210
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Texture@24885(element, "farColorGradient");
    // set_label@24711
    element.fieldName = "farColorGradient";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39211
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.farColorGradient = temp.1.get_value();
    };
    // closure : <none>@39212
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Color@16489(element, "fancyColor");
    // set_label@24711
    element.fieldName = "fancyColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39213
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fancyColor = temp.1.get_value();
    };
    // closure : <none>@39214
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Texture@24885(element, "grassGradient");
    // set_label@24711
    element.fieldName = "grassGradient";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39215
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassGradient = temp.1.get_value();
    };
    // closure : <none>@39216
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Range@16892(element, "parallaxWalkRange", 0, 50);
    element = new hide.kit.Range@16892("Parallax Walk Range");
    element.fieldName = "parallaxWalkRange";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39217
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.parallaxWalkRange = temp.1.get_value();
    };
    // closure : <none>@39218
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "parallaxShipRange", 0, 150);
    element = new hide.kit.Range@16892("Parallax Ship Range");
    element.fieldName = "parallaxShipRange";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39219
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.parallaxShipRange = temp.1.get_value();
    };
    // closure : <none>@39220
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "parallaxFadeRatio", 0, 1);
    element = new hide.kit.Range@16892("Parallax Fade Ratio");
    element.fieldName = "parallaxFadeRatio";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39221
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.parallaxFadeRatio = temp.1.get_value();
    };
    // closure : <none>@39222
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "parallaxAmount", 0, 1);
    element = new hide.kit.Range@16892("Parallax Amount");
    element.fieldName = "parallaxAmount";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39223
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.parallaxAmount = temp.1.get_value();
    };
    // closure : <none>@39224
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "parallaxQuality", 0, 3);
    element = new hide.kit.Range@16892("Parallax Quality");
    element.int = true;
    element.fieldName = "parallaxQuality";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39225
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.parallaxQuality = temp.1.get_value();
    };
    // closure : <none>@39226
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "heightBlendPower", 0, 10);
    element = new hide.kit.Range@16892("Height Blend Power");
    element.fieldName = "heightBlendPower";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39227
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightBlendPower = temp.1.get_value();
    };
    // closure : <none>@39228
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "heightBlendSmoothness", 0, 1);
    element = new hide.kit.Range@16892("Height blend smoothness (Flat/Slope)");
    element.fieldName = "heightBlendSmoothness";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39229
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightBlendSmoothness = temp.1.get_value();
    };
    // closure : <none>@39230
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "erosionBlendSmoothness", 0, 1);
    element = new hide.kit.Range@16892("Height blend smoothness (Erosion)");
    element.fieldName = "erosionBlendSmoothness";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39231
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionBlendSmoothness = temp.1.get_value();
    };
    // closure : <none>@39232
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Flat Material");
    element = new hide.kit.File@16481(element, "flatAlbedo");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "flatAlbedo";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39233
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flatAlbedo = temp.1.get_value();
    };
    // closure : <none>@39234
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "flatNormal");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "flatNormal";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39235
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flatNormal = temp.1.get_value();
    };
    // closure : <none>@39236
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "flatPbr");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "flatPbr";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39237
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flatPbr = temp.1.get_value();
    };
    // closure : <none>@39238
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Range@16892(element, "flatNormalStrength", 0, 3);
    element = new hide.kit.Range@16892("Normal Strength");
    element.fieldName = "flatNormalStrength";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39239
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flatNormalStrength = temp.1.get_value();
    };
    // closure : <none>@39240
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "flatGradPos", 0, 1);
    element = new hide.kit.Range@16892("Grad Pos");
    element.fieldName = "flatGradPos";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39241
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flatGradPos = temp.1.get_value();
    };
    // closure : <none>@39242
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "flatDisplacement", 0, 100);
    element = new hide.kit.Range@16892("Displacement [%]");
    element.fieldName = "flatDisplacement";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39243
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flatDisplacement = temp.1.get_value();
    };
    // closure : <none>@39244
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "flatEmissivePower", 0, 10);
    element = new hide.kit.Range@16892("Emissive");
    element.fieldName = "flatEmissivePower";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39245
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flatEmissivePower = temp.1.get_value();
    };
    // closure : <none>@39246
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Flat Tilings (Ship)");
    element = new hide.kit.Range@16892(element, "closeTiling", 0, 10);
    element = new hide.kit.Range@16892("Close Tiling");
    element.fieldName = "closeTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39247
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.closeTiling = temp.1.get_value();
    };
    // closure : <none>@39248
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "middleTiling", 0, 10);
    element = new hide.kit.Range@16892("Middle Tiling");
    element.fieldName = "middleTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39249
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.middleTiling = temp.1.get_value();
    };
    // closure : <none>@39250
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "farTiling", 0, 10);
    element = new hide.kit.Range@16892("Far Tiling");
    element.fieldName = "farTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39251
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.farTiling = temp.1.get_value();
    };
    // closure : <none>@39252
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "materialClose", 0, 10);
    element = new hide.kit.Range@16892("Close Distance");
    element.fieldName = "materialClose";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39253
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.materialClose = temp.1.get_value();
    };
    // closure : <none>@39254
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "materialMiddle", 0, 10);
    element = new hide.kit.Range@16892("Middle Distance");
    element.fieldName = "materialMiddle";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39255
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.materialMiddle = temp.1.get_value();
    };
    // closure : <none>@39256
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "materialFar", 0, 10);
    element = new hide.kit.Range@16892("Far Distance");
    element.fieldName = "materialFar";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39257
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.materialFar = temp.1.get_value();
    };
    // closure : <none>@39258
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Flat Tilings (Walk)");
    element = new hide.kit.Range@16892(element, "closeTilingWalk", 0, 10);
    element = new hide.kit.Range@16892("Close Tiling Walk");
    element.fieldName = "closeTilingWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39259
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.closeTilingWalk = temp.1.get_value();
    };
    // closure : <none>@39260
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "middleTilingWalk", 0, 10);
    element = new hide.kit.Range@16892("Middle Tiling Walk");
    element.fieldName = "middleTilingWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39261
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.middleTilingWalk = temp.1.get_value();
    };
    // closure : <none>@39262
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "farTilingWalk", 0, 10);
    element = new hide.kit.Range@16892("Far Tiling Walk");
    element.fieldName = "farTilingWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39263
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.farTilingWalk = temp.1.get_value();
    };
    // closure : <none>@39264
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "materialCloseWalk", 0, 10);
    element = new hide.kit.Range@16892("Close Distance");
    element.fieldName = "materialCloseWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39265
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.materialCloseWalk = temp.1.get_value();
    };
    // closure : <none>@39266
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "materialMiddleWalk", 0, 10);
    element = new hide.kit.Range@16892("Middle Distance");
    element.fieldName = "materialMiddleWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39267
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.materialMiddleWalk = temp.1.get_value();
    };
    // closure : <none>@39268
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "materialFarWalk", 0, 10);
    element = new hide.kit.Range@16892("Far Distance");
    element.fieldName = "materialFarWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39269
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.materialFarWalk = temp.1.get_value();
    };
    // closure : <none>@39270
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Erosion Material (R)");
    element = new hide.kit.File@16481(element, "erosionAlbedo");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "erosionAlbedo";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39271
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionAlbedo = temp.1.get_value();
    };
    // closure : <none>@39272
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "erosionNormal");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "erosionNormal";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39273
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionNormal = temp.1.get_value();
    };
    // closure : <none>@39274
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "erosionPbr");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "erosionPbr";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39275
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionPbr = temp.1.get_value();
    };
    // closure : <none>@39276
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Range@16892(element, "erosionNormalStrength", 0, 3);
    element = new hide.kit.Range@16892("Normal Strength");
    element.fieldName = "erosionNormalStrength";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39277
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionNormalStrength = temp.1.get_value();
    };
    // closure : <none>@39278
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "erosionGradPos", 0, 1);
    element = new hide.kit.Range@16892("Grad Pos");
    element.fieldName = "erosionGradPos";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39279
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionGradPos = temp.1.get_value();
    };
    // closure : <none>@39280
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "erosionDisplacement", 0, 100);
    element = new hide.kit.Range@16892("Displacement [%]");
    element.fieldName = "erosionDisplacement";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39281
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionDisplacement = temp.1.get_value();
    };
    // closure : <none>@39282
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "erosionEmissivePower", 0, 10);
    element = new hide.kit.Range@16892("Emissive");
    element.fieldName = "erosionEmissivePower";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39283
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionEmissivePower = temp.1.get_value();
    };
    // closure : <none>@39284
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "erosionLocalIntensity", 0, 1);
    element = new hide.kit.Range@16892("Local Mask Intensity");
    element.fieldName = "erosionLocalIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39285
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionLocalIntensity = temp.1.get_value();
    };
    // closure : <none>@39286
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Erosion tilings (Ship)");
    element = new hide.kit.Range@16892(element, "erosionCloseTiling", 0, 10);
    element = new hide.kit.Range@16892("Close Tiling");
    element.fieldName = "erosionCloseTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39287
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionCloseTiling = temp.1.get_value();
    };
    // closure : <none>@39288
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "erosionMiddleTiling", 0, 10);
    element = new hide.kit.Range@16892("Middle Tiling");
    element.fieldName = "erosionMiddleTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39289
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionMiddleTiling = temp.1.get_value();
    };
    // closure : <none>@39290
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "erosionFarTiling", 0, 10);
    element = new hide.kit.Range@16892("Far Tiling");
    element.fieldName = "erosionFarTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39291
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionFarTiling = temp.1.get_value();
    };
    // closure : <none>@39292
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "erosionClose", 0, 10);
    element = new hide.kit.Range@16892("Close Dist");
    element.fieldName = "erosionClose";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39293
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionClose = temp.1.get_value();
    };
    // closure : <none>@39294
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "erosionMiddle", 0, 10);
    element = new hide.kit.Range@16892("Middle Dist");
    element.fieldName = "erosionMiddle";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39295
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionMiddle = temp.1.get_value();
    };
    // closure : <none>@39296
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "erosionFar", 0, 10);
    element = new hide.kit.Range@16892("Far Dist");
    element.fieldName = "erosionFar";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39297
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionFar = temp.1.get_value();
    };
    // closure : <none>@39298
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Slope Material (G)");
    element = new hide.kit.Checkbox@16484(element, "VERTICAL_SLOPE");
    // set_label@24711
    element.fieldName = "VERTICAL_SLOPE";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39299
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.VERTICAL_SLOPE = temp.1.get_value();
    };
    // closure : <none>@39300
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.File@16481(element, "slopeAlbedo");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "slopeAlbedo";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39301
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeAlbedo = temp.1.get_value();
    };
    // closure : <none>@39302
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "slopeNormal");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "slopeNormal";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39303
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeNormal = temp.1.get_value();
    };
    // closure : <none>@39304
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "slopePbr");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "slopePbr";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39305
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopePbr = temp.1.get_value();
    };
    // closure : <none>@39306
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Range@16892(element, "slopeNormalStrength", 0, 3);
    element = new hide.kit.Range@16892("Normal Strength");
    element.fieldName = "slopeNormalStrength";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39307
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeNormalStrength = temp.1.get_value();
    };
    // closure : <none>@39308
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeFlattenReducePower", 0, 3);
    element = new hide.kit.Range@16892("Flatten reduce Power");
    element.fieldName = "slopeFlattenReducePower";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39309
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeFlattenReducePower = temp.1.get_value();
    };
    // closure : <none>@39310
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeGradPos", 0, 1);
    element = new hide.kit.Range@16892("Grad Pos");
    element.fieldName = "slopeGradPos";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39311
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeGradPos = temp.1.get_value();
    };
    // closure : <none>@39312
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeDisplacement", 0, 100);
    element = new hide.kit.Range@16892("Displacement [%]");
    element.fieldName = "slopeDisplacement";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39313
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeDisplacement = temp.1.get_value();
    };
    // closure : <none>@39314
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeEmissivePower", 0, 10);
    element = new hide.kit.Range@16892("Emissive");
    element.fieldName = "slopeEmissivePower";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39315
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeEmissivePower = temp.1.get_value();
    };
    // closure : <none>@39316
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Slope Tilings (Ship)");
    element = new hide.kit.Range@16892(element, "slopeCloseTiling", 0, 10);
    element = new hide.kit.Range@16892("Close Tiling");
    element.fieldName = "slopeCloseTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39317
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeCloseTiling = temp.1.get_value();
    };
    // closure : <none>@39318
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeMiddleTiling", 0, 10);
    element = new hide.kit.Range@16892("Middle Tiling");
    element.fieldName = "slopeMiddleTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39319
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeMiddleTiling = temp.1.get_value();
    };
    // closure : <none>@39320
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeFarTiling", 0, 10);
    element = new hide.kit.Range@16892("Far Tiling");
    element.fieldName = "slopeFarTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39321
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeFarTiling = temp.1.get_value();
    };
    // closure : <none>@39322
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeClose", 0, 10);
    element = new hide.kit.Range@16892("Close Dist");
    element.fieldName = "slopeClose";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39323
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeClose = temp.1.get_value();
    };
    // closure : <none>@39324
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeMiddle", 0, 10);
    element = new hide.kit.Range@16892("Middle Dist");
    element.fieldName = "slopeMiddle";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39325
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeMiddle = temp.1.get_value();
    };
    // closure : <none>@39326
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeFar", 0, 10);
    element = new hide.kit.Range@16892("Far Dist");
    element.fieldName = "slopeFar";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39327
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeFar = temp.1.get_value();
    };
    // closure : <none>@39328
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Slope Tilings (Walk)");
    element = new hide.kit.Range@16892(element, "slopeCloseTilingWalk", 0, 10);
    element = new hide.kit.Range@16892("Close Tiling");
    element.fieldName = "slopeCloseTilingWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39329
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeCloseTilingWalk = temp.1.get_value();
    };
    // closure : <none>@39330
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeMiddleTilingWalk", 0, 10);
    element = new hide.kit.Range@16892("Middle Tiling");
    element.fieldName = "slopeMiddleTilingWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39331
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeMiddleTilingWalk = temp.1.get_value();
    };
    // closure : <none>@39332
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeFarTilingWalk", 0, 10);
    element = new hide.kit.Range@16892("Far Tiling");
    element.fieldName = "slopeFarTilingWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39333
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeFarTilingWalk = temp.1.get_value();
    };
    // closure : <none>@39334
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeCloseWalk", 0, 10);
    element = new hide.kit.Range@16892("Close Dist");
    element.fieldName = "slopeCloseWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39335
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeCloseWalk = temp.1.get_value();
    };
    // closure : <none>@39336
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeMiddleWalk", 0, 10);
    element = new hide.kit.Range@16892("Middle Dist");
    element.fieldName = "slopeMiddleWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39337
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeMiddleWalk = temp.1.get_value();
    };
    // closure : <none>@39338
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "slopeFarWalk", 0, 10);
    element = new hide.kit.Range@16892("Far Dist");
    element.fieldName = "slopeFarWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39339
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.slopeFarWalk = temp.1.get_value();
    };
    // closure : <none>@39340
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Grass Material");
    element = new hide.kit.Range@16892(element, "grassStart", 0, 1);
    element = new hide.kit.Range@16892("Grass Start");
    element.fieldName = "grassStart";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39341
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassStart = temp.1.get_value();
    };
    // closure : <none>@39342
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassEnd", 0, 1);
    element = new hide.kit.Range@16892("Grass End");
    element.fieldName = "grassEnd";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39343
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassEnd = temp.1.get_value();
    };
    // closure : <none>@39344
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.File@16481(element, "grassAlbedo");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "grassAlbedo";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39345
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassAlbedo = temp.1.get_value();
    };
    // closure : <none>@39346
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "grassNormal");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "grassNormal";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39347
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassNormal = temp.1.get_value();
    };
    // closure : <none>@39348
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.File@16481(element, "grassPbr");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "grassPbr";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39349
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassPbr = temp.1.get_value();
    };
    // closure : <none>@39350
    element.getFieldValue = reg2.<none>;
    element = new hide.kit.Range@16892(element, "grassNormalStrength", 0, 3);
    element = new hide.kit.Range@16892("Normal Strength");
    element.fieldName = "grassNormalStrength";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39351
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassNormalStrength = temp.1.get_value();
    };
    // closure : <none>@39352
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassGradPos", 0, 1);
    element = new hide.kit.Range@16892("Grad Pos");
    element.fieldName = "grassGradPos";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39353
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassGradPos = temp.1.get_value();
    };
    // closure : <none>@39354
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassDisplacement", 0, 100);
    element = new hide.kit.Range@16892("Dispalcement [%]");
    element.fieldName = "grassDisplacement";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39355
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassDisplacement = temp.1.get_value();
    };
    // closure : <none>@39356
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassEmissivePower", 0, 10);
    element = new hide.kit.Range@16892("Emissive");
    element.fieldName = "grassEmissivePower";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39357
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassEmissivePower = temp.1.get_value();
    };
    // closure : <none>@39358
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassHueVarTiling", 0, 100);
    element = new hide.kit.Range@16892("Color Variation Tiling");
    element.fieldName = "grassHueVarTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39359
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassHueVarTiling = temp.1.get_value();
    };
    // closure : <none>@39360
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Grass tilings (Ship)");
    element = new hide.kit.Range@16892(element, "grassCloseTiling", 0, 10);
    element = new hide.kit.Range@16892("Close Tiling");
    element.fieldName = "grassCloseTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39361
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassCloseTiling = temp.1.get_value();
    };
    // closure : <none>@39362
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassMiddleTiling", 0, 10);
    element = new hide.kit.Range@16892("Middle Tiling");
    element.fieldName = "grassMiddleTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39363
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassMiddleTiling = temp.1.get_value();
    };
    // closure : <none>@39364
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassFarTiling", 0, 10);
    element = new hide.kit.Range@16892("Far Tiling");
    element.fieldName = "grassFarTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39365
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassFarTiling = temp.1.get_value();
    };
    // closure : <none>@39366
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassClose", 0, 10);
    element = new hide.kit.Range@16892("Close Dist");
    element.fieldName = "grassClose";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39367
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassClose = temp.1.get_value();
    };
    // closure : <none>@39368
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassMiddle", 0, 10);
    element = new hide.kit.Range@16892("Middle Dist");
    element.fieldName = "grassMiddle";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39369
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassMiddle = temp.1.get_value();
    };
    // closure : <none>@39370
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassFar", 0, 10);
    element = new hide.kit.Range@16892("Far Dist");
    element.fieldName = "grassFar";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39371
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassFar = temp.1.get_value();
    };
    // closure : <none>@39372
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Grass tilings (Walk)");
    element = new hide.kit.Range@16892(element, "grassCloseTilingWalk", 0, 10);
    element = new hide.kit.Range@16892("Close Tiling");
    element.fieldName = "grassCloseTilingWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39373
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassCloseTilingWalk = temp.1.get_value();
    };
    // closure : <none>@39374
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassMiddleTilingWalk", 0, 10);
    element = new hide.kit.Range@16892("Middle Tiling");
    element.fieldName = "grassMiddleTilingWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39375
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassMiddleTilingWalk = temp.1.get_value();
    };
    // closure : <none>@39376
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassFarTilingWalk", 0, 10);
    element = new hide.kit.Range@16892("Far Tiling");
    element.fieldName = "grassFarTilingWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39377
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassFarTilingWalk = temp.1.get_value();
    };
    // closure : <none>@39378
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassCloseWalk", 0, 10);
    element = new hide.kit.Range@16892("Close Dist");
    element.fieldName = "grassCloseWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39379
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassCloseWalk = temp.1.get_value();
    };
    // closure : <none>@39380
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassMiddleWalk", 0, 10);
    element = new hide.kit.Range@16892("Middle Dist");
    element.fieldName = "grassMiddleWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39381
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassMiddleWalk = temp.1.get_value();
    };
    // closure : <none>@39382
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Range@16892(element, "grassFarWalk", 0, 10);
    element = new hide.kit.Range@16892("Far Dist");
    element.fieldName = "grassFarWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39383
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.grassFarWalk = temp.1.get_value();
    };
    // closure : <none>@39384
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Stamp");
    element = new hide.kit.Line@16459(element, "#Line:0");
    addStampBtn = new hide.kit.Button@16460(element, "addStampBtn", "+");
    removeStampBtn = new hide.kit.Button@16460(element, "removeStampBtn", "-");
    stampsEl = new hide.kit.Block@16912(element, "stampsEl");
    element = new hide.kit.Category@16470(__parent, null, "Debug");
    element = new hide.kit.Checkbox@16484(element, "DEBUG_SPIDER");
    // set_label@24711
    element.fieldName = "DEBUG_SPIDER";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39385
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.DEBUG_SPIDER = temp.1.get_value();
    };
    // closure : <none>@39386
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "SPHERE");
    // set_label@24711
    element.fieldName = "SPHERE";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39387
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.SPHERE = temp.1.get_value();
    };
    // closure : <none>@39388
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "OCCLUSION");
    // set_label@24711
    element.fieldName = "OCCLUSION";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39389
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.OCCLUSION = temp.1.get_value();
    };
    // closure : <none>@39390
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "debugTiling");
    // set_label@24711
    element.fieldName = "debugTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39391
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugTiling = temp.1.get_value();
    };
    // closure : <none>@39392
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "debugNormal");
    // set_label@24711
    element.fieldName = "debugNormal";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39393
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugNormal = temp.1.get_value();
    };
    // closure : <none>@39394
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "debugTriplanar");
    // set_label@24711
    element.fieldName = "debugTriplanar";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39395
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugTriplanar = temp.1.get_value();
    };
    // closure : <none>@39396
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "debugBiomeMaskNoise");
    // set_label@24711
    element.fieldName = "debugBiomeMaskNoise";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39397
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugBiomeMaskNoise = temp.1.get_value();
    };
    // closure : <none>@39398
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "debugBiomeMask");
    // set_label@24711
    element.fieldName = "debugBiomeMask";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39399
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugBiomeMask = temp.1.get_value();
    };
    // closure : <none>@39400
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "heightNearest");
    // set_label@24711
    element.fieldName = "heightNearest";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39401
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightNearest = temp.1.get_value();
    };
    // closure : <none>@39402
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "normalNearest");
    // set_label@24711
    element.fieldName = "normalNearest";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39403
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.normalNearest = temp.1.get_value();
    };
    // closure : <none>@39404
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "erosionNearest");
    // set_label@24711
    element.fieldName = "erosionNearest";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39405
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.erosionNearest = temp.1.get_value();
    };
    // closure : <none>@39406
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "debugStamp");
    // set_label@24711
    element.fieldName = "debugStamp";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39407
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugStamp = temp.1.get_value();
    };
    // closure : <none>@39408
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "debugWalk");
    // set_label@24711
    element.fieldName = "debugWalk";
    // set_value@24714
    // closure capture
    <construct0>().0 = reg2;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@39409
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugWalk = temp.1.get_value();
    };
    // closure : <none>@39410
    if (reg2.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = reg2.<none>.<none>;
    var _ = true;
    while (this.stamps.length > 0) {
      if (this.stamps.length <= 0) {
        var stamp = null;
      }
      stamp = this.stamps.array[0];
      0++;
      element = new hide.kit.Category@16470(stampsEl, null, "Stamp");
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
        // __expand@84
        element.__expand(0);
      }
      element.array[0] = new hide.kit.File@16481(element, "stamp.texture");
      if (element.length <= 0) {
      }
      element.array[0].type = "texture";
      if (element.length <= 0) {
      }
      // set_label@24711
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "texture";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = stamp;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@39411
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.texture = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@39412
      element.array[0].getFieldValue = stamp.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
        // __expand@84
        element.__expand(0);
      }
      element.array[0] = new hide.kit.File@16481(element, "stamp.mask");
      if (element.length <= 0) {
      }
      element.array[0].type = "texture";
      if (element.length <= 0) {
      }
      // set_label@24711
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "mask";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = stamp;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@39413
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.mask = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@39414
      element.array[0].getFieldValue = stamp.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "stamp.offset", 0, 10);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "offset";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = stamp;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@39415
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.offset = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@39416
      if (stamp.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = stamp.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "stamp.size", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "size";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = stamp;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@39417
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.size = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@39418
      if (stamp.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = stamp.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "stamp.latitude", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "latitude";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = stamp;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@39419
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.latitude = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@39420
      if (stamp.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = stamp.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "stamp.longitude", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "longitude";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = stamp;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@39421
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.longitude = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@39422
      if (stamp.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = stamp.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "stamp.rotate", 0, 1);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "rotate";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = stamp;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@39423
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.rotate = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@39424
      if (stamp.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = stamp.<none>.<none>;
      // alloc_array@333
      // <none>@334
      element = <none>(alloc_array([missing expr], 0));
      if (element.length <= 0) {
      }
      element.array[0] = new hide.kit.Range@16892(element, "stamp.heightScale", 0, 5);
      if (element.length <= 0) {
      }
      if (element.length <= 0) {
      }
      element.array[0].fieldName = "heightScale";
      if (element.length <= 0) {
      }
      // set_value@24714
      if (element.length <= 0) {
      }
      // closure capture
      <construct0>().0 = stamp;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@39425
      element.array[0].onFieldChange = (temp: other, _: Bool) -> {
        if (temp.1.length <= 0) {
        }
        // get_value@24713
        temp.0.heightScale = temp.1.array[0].get_value();
      };
      if (element.length <= 0) {
      }
      // closure : <none>@39426
      if (stamp.<none> == null) {
      }
      // closure : <none>@25250
      element.array[0].getFieldValue = stamp.<none>.<none>;
      _ = true;
    }
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@39427
    removeStampBtn.onClick = (_: other) -> {
      // pop@63
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@39428
    addStampBtn.onClick = (_: other) -> {
      // push@64
      // rebuildInspector@13383
      reg0.0.rebuildInspector();
    };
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
    // copyFromDynamic@7731
    this.copyFromDynamic(obj);
    if (obj["triplanarSharpness"] != null) {
    }
    this.triplanarSharpness = 10;
    if (obj["triplanarMaterialSharpness"] != null) {
    }
    this.triplanarMaterialSharpness = 1;
    if (obj["normalStrength"] != null) {
    }
    this.normalStrength = 1.5;
    if (obj["flattenPower"] != null) {
    }
    this.flattenPower = 2;
    if (obj["flattenNormalMin"] != null) {
    }
    this.flattenNormalMin = 0.08;
    if (obj["subdivision"] != null) {
    }
    this.subdivision = 30;
    if (obj["extraLODRadius"] != null) {
    }
    this.extraLODRadius = 4;
    if (obj["walkExtraLODRadius"] != null) {
    }
    this.walkExtraLODRadius = 3;
    if (obj["extraSubdivision"] != null) {
    }
    this.extraSubdivision = 50;
    if (obj["extraDepth"] != null) {
    }
    this.extraDepth = 2;
    if (obj["walkExtraDepth"] != null) {
    }
    this.walkExtraDepth = 4;
    if (obj["density"] != null) {
    }
    this.density = 100;
    if (obj["stampFlattenNormalMin"] != null) {
    }
    this.stampFlattenNormalMin = 0.3;
    if (obj["walkDisplacementFactor"] != null) {
    }
    this.walkDisplacementFactor = 10;
    if (obj["materialGradientRange"] != null) {
    }
    this.materialGradientRange = 0.2;
    if (obj["normalSlopeThreshold"] != null) {
    }
    this.normalSlopeThreshold = 0.8;
    if (obj["normalSlopeIntensity"] != null) {
    }
    this.normalSlopeIntensity = 0.1;
    if (obj["normalSlopeSmoothness"] != null) {
    }
    this.normalSlopeSmoothness = 5;
    if (obj["poleIntensity"] != null) {
    }
    this.poleIntensity = 1;
    if (obj["poleRange"] != null) {
    }
    this.poleRange = 0.01;
    if (obj["lodFactor"] != null) {
    }
    this.lodFactor = 1.5;
    if (obj["heightMapTiling"] != null) {
    }
    this.heightMapTiling = 5;
    if (obj["heightMapFarTiling"] != null) {
    }
    this.heightMapFarTiling = 2;
    if (obj["heightScaleRatio"] != null) {
    }
    this.heightScaleRatio = 70;
    if (obj["radius"] != null) {
    }
    this.radius = 64000;
    if (obj["debugTiling"] != null) {
    }
    if (obj["debugTiling"]) {
    }
    this.debugTiling = false;
    if (obj["debugNormal"] != null) {
    }
    if (obj["debugNormal"]) {
    }
    this.debugNormal = false;
    if (obj["debugTriplanar"] != null) {
    }
    if (obj["debugTriplanar"]) {
    }
    this.debugTriplanar = false;
    if (obj["debugBiomeMaskNoise"] != null) {
    }
    if (obj["debugBiomeMaskNoise"]) {
    }
    this.debugBiomeMaskNoise = false;
    if (obj["debugBiomeMask"] != null) {
    }
    if (obj["debugBiomeMask"]) {
    }
    this.debugBiomeMask = false;
    if (obj["heightNearest"] != null) {
    }
    if (obj["heightNearest"]) {
    }
    this.heightNearest = false;
    if (obj["normalNearest"] != null) {
    }
    if (obj["normalNearest"]) {
    }
    this.normalNearest = false;
    if (obj["erosionNearest"] != null) {
    }
    if (obj["erosionNearest"]) {
    }
    this.erosionNearest = false;
    if (obj["debugStamp"] != null) {
    }
    if (obj["debugStamp"]) {
    }
    this.debugStamp = false;
    this.flatAlbedo = obj["flatAlbedo"];
    if (obj["flatGradPos"] != null) {
    }
    this.flatGradPos = 0;
    this.flatNormal = obj["flatNormal"];
    this.flatPbr = obj["flatPbr"];
    if (obj["flatDisplacement"] != null) {
    }
    this.flatDisplacement = 100;
    if (obj["flatNormalStrength"] != null) {
    }
    this.flatNormalStrength = 1;
    if (obj["flatEmissivePower"] != null) {
    }
    this.flatEmissivePower = 0;
    if (obj["closeTiling"] != null) {
    }
    this.closeTiling = 50;
    if (obj["middleTiling"] != null) {
    }
    this.middleTiling = 1000;
    if (obj["farTiling"] != null) {
    }
    this.farTiling = 2000;
    if (obj["materialClose"] != null) {
    }
    this.materialClose = 100;
    if (obj["materialMiddle"] != null) {
    }
    this.materialMiddle = 1000;
    if (obj["materialFar"] != null) {
    }
    this.materialFar = 2000;
    if (obj["closeTilingWalk"] != null) {
    }
    this.closeTilingWalk = 50;
    if (obj["middleTilingWalk"] != null) {
    }
    this.middleTilingWalk = 1000;
    if (obj["farTilingWalk"] != null) {
    }
    this.farTilingWalk = 2000;
    if (obj["materialCloseWalk"] != null) {
    }
    this.materialCloseWalk = 100;
    if (obj["materialMiddleWalk"] != null) {
    }
    this.materialMiddleWalk = 1000;
    if (obj["materialFarWalk"] != null) {
    }
    this.materialFarWalk = 2000;
    this.erosionAlbedo = obj["erosionAlbedo"];
    if (obj["erosionGradPos"] != null) {
    }
    this.erosionGradPos = 0.5;
    this.erosionNormal = obj["erosionNormal"];
    this.erosionPbr = obj["erosionPbr"];
    if (obj["erosionDisplacement"] != null) {
    }
    this.erosionDisplacement = 100;
    if (obj["erosionNormalStrength"] != null) {
    }
    this.erosionNormalStrength = 1;
    if (obj["erosionEmissivePower"] != null) {
    }
    this.erosionEmissivePower = 0;
    if (obj["erosionLocalIntensity"] != null) {
    }
    this.erosionLocalIntensity = 1;
    if (obj["erosionCloseTiling"] != null) {
    }
    this.erosionCloseTiling = 50;
    if (obj["erosionMiddleTiling"] != null) {
    }
    this.erosionMiddleTiling = 1000;
    if (obj["erosionFarTiling"] != null) {
    }
    this.erosionFarTiling = 2000;
    if (obj["erosionClose"] != null) {
    }
    this.erosionClose = 100;
    if (obj["erosionMiddle"] != null) {
    }
    this.erosionMiddle = 1000;
    if (obj["erosionFar"] != null) {
    }
    this.erosionFar = 2000;
    if (obj["erosionCloseTilingWalk"] != null) {
    }
    this.erosionCloseTilingWalk = 50;
    if (obj["erosionMiddleTilingWalk"] != null) {
    }
    this.erosionMiddleTilingWalk = 1000;
    if (obj["erosionFarTilingWalk"] != null) {
    }
    this.erosionFarTilingWalk = 2000;
    if (obj["erosionCloseWalk"] != null) {
    }
    this.erosionCloseWalk = 100;
    if (obj["erosionMiddleWalk"] != null) {
    }
    this.erosionMiddleWalk = 1000;
    if (obj["erosionFarWalk"] != null) {
    }
    this.erosionFarWalk = 2000;
    this.grassAlbedo = obj["grassAlbedo"];
    if (obj["grassGradPos"] != null) {
    }
    this.grassGradPos = 0;
    this.grassNormal = obj["grassNormal"];
    this.grassPbr = obj["grassPbr"];
    if (obj["grassDisplacement"] != null) {
    }
    this.grassDisplacement = 100;
    if (obj["grassNormalStrength"] != null) {
    }
    this.grassNormalStrength = 1;
    if (obj["grassEmissivePower"] != null) {
    }
    this.grassEmissivePower = 0;
    if (obj["grassHueVarTiling"] != null) {
    }
    this.grassHueVarTiling = 60;
    if (obj["grassStart"] != null) {
    }
    this.grassStart = 0.4;
    if (obj["grassEnd"] != null) {
    }
    this.grassEnd = 0.8;
    if (obj["grassCloseTiling"] != null) {
    }
    this.grassCloseTiling = 50;
    if (obj["grassMiddleTiling"] != null) {
    }
    this.grassMiddleTiling = 1000;
    if (obj["grassFarTiling"] != null) {
    }
    this.grassFarTiling = 2000;
    if (obj["grassClose"] != null) {
    }
    this.grassClose = 100;
    if (obj["grassMiddle"] != null) {
    }
    this.grassMiddle = 1000;
    if (obj["grassFar"] != null) {
    }
    this.grassFar = 2000;
    if (obj["grassCloseTilingWalk"] != null) {
    }
    this.grassCloseTilingWalk = 50;
    if (obj["grassMiddleTilingWalk"] != null) {
    }
    this.grassMiddleTilingWalk = 1000;
    if (obj["grassFarTilingWalk"] != null) {
    }
    this.grassFarTilingWalk = 2000;
    if (obj["grassCloseWalk"] != null) {
    }
    this.grassCloseWalk = 100;
    if (obj["grassMiddleWalk"] != null) {
    }
    this.grassMiddleWalk = 1000;
    if (obj["grassFarWalk"] != null) {
    }
    this.grassFarWalk = 2000;
    this.slopeAlbedo = obj["slopeAlbedo"];
    if (obj["slopeGradPos"] != null) {
    }
    this.slopeGradPos = 1;
    this.slopeNormal = obj["slopeNormal"];
    this.slopePbr = obj["slopePbr"];
    if (obj["slopeDisplacement"] != null) {
    }
    this.slopeDisplacement = 100;
    if (obj["slopeNormalStrength"] != null) {
    }
    this.slopeNormalStrength = 1;
    if (obj["slopeFlattenReducePower"] != null) {
    }
    this.slopeFlattenReducePower = 2;
    if (obj["slopeEmissivePower"] != null) {
    }
    this.slopeEmissivePower = 0;
    if (obj["VERTICAL_SLOPE"] != null) {
    }
    if (obj["VERTICAL_SLOPE"]) {
    }
    this.VERTICAL_SLOPE = false;
    if (obj["slopeCloseTiling"] != null) {
    }
    this.slopeCloseTiling = 50;
    if (obj["slopeMiddleTiling"] != null) {
    }
    this.slopeMiddleTiling = 1000;
    if (obj["slopeFarTiling"] != null) {
    }
    this.slopeFarTiling = 2000;
    if (obj["slopeClose"] != null) {
    }
    this.slopeClose = 100;
    if (obj["slopeMiddle"] != null) {
    }
    this.slopeMiddle = 1000;
    if (obj["slopeFar"] != null) {
    }
    this.slopeFar = 2000;
    if (obj["slopeCloseTilingWalk"] != null) {
    }
    this.slopeCloseTilingWalk = 50;
    if (obj["slopeMiddleTilingWalk"] != null) {
    }
    this.slopeMiddleTilingWalk = 1000;
    if (obj["slopeFarTilingWalk"] != null) {
    }
    this.slopeFarTilingWalk = 2000;
    if (obj["slopeCloseWalk"] != null) {
    }
    this.slopeCloseWalk = 100;
    if (obj["slopeMiddleWalk"] != null) {
    }
    this.slopeMiddleWalk = 1000;
    if (obj["slopeFarWalk"] != null) {
    }
    this.slopeFarWalk = 2000;
    this.colorGradient = obj["colorGradient"];
    this.farColorGradient = obj["farColorGradient"];
    this.grassGradient = obj["grassGradient"];
    this.propsGradient = obj["propsGradient"];
    this.bigPropsGradient = obj["bigPropsGradient"];
    if (obj["heightBlendPower"] != null) {
    }
    this.heightBlendPower = 5;
    if (obj["heightBlendSmoothness"] != null) {
    }
    this.heightBlendSmoothness = 1;
    if (obj["erosionBlendSmoothness"] != null) {
    }
    this.erosionBlendSmoothness = 1;
    this.heightMap = obj["heightMap"];
    this.erosionMap = obj["erosionMap"];
    this.globalTexture = obj["globalTexture"];
    this.flattenTexture = obj["flattenTexture"];
    if (obj["flattenScale"] != null) {
    }
    this.flattenScale = 1;
    this.biomeMaskNoiseTexture = obj["biomeMaskNoiseTexture"];
    if (obj["biomeMaskNoiseScale"] != null) {
    }
    this.biomeMaskNoiseScale = 1;
    if (obj["biomeMaskNoiseIntensity"] != null) {
    }
    this.biomeMaskNoiseIntensity = 0;
    if (obj["farStampGradientOffset"] != null) {
    }
    this.farStampGradientOffset = 0.75;
    if (obj["farStampOpacity"] != null) {
    }
    this.farStampOpacity = 0.5;
    if (obj["parallaxWalkRange"] != null) {
    }
    this.parallaxWalkRange = 15;
    if (obj["parallaxShipRange"] != null) {
    }
    this.parallaxShipRange = 75;
    if (obj["parallaxFadeRatio"] != null) {
    }
    this.parallaxFadeRatio = 0.5;
    if (obj["parallaxAmount"] != null) {
    }
    this.parallaxAmount = 0;
    if (obj["parallaxQuality"] != null) {
    }
    this.parallaxQuality = 1;
    if (obj["fancyColor"] != null) {
    }
    this.fancyColor = 16711935;
    if (obj["generationUID"] != null) {
    }
    this.generationUID = -1;
    if (obj["stamps"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["stamps"];
      // alloc_array@333
      // <none>@334
      var target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        var idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.stamps = target;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@7732
    this.copyFromOther(obj);
    obj = obj;
    this.triplanarSharpness = obj.triplanarSharpness;
    this.triplanarMaterialSharpness = obj.triplanarMaterialSharpness;
    this.normalStrength = obj.normalStrength;
    this.flattenPower = obj.flattenPower;
    this.flattenNormalMin = obj.flattenNormalMin;
    this.subdivision = obj.subdivision;
    this.extraLODRadius = obj.extraLODRadius;
    this.walkExtraLODRadius = obj.walkExtraLODRadius;
    this.extraSubdivision = obj.extraSubdivision;
    this.extraDepth = obj.extraDepth;
    this.walkExtraDepth = obj.walkExtraDepth;
    this.density = obj.density;
    this.stampFlattenNormalMin = obj.stampFlattenNormalMin;
    this.walkDisplacementFactor = obj.walkDisplacementFactor;
    this.materialGradientRange = obj.materialGradientRange;
    this.normalSlopeThreshold = obj.normalSlopeThreshold;
    this.normalSlopeIntensity = obj.normalSlopeIntensity;
    this.normalSlopeSmoothness = obj.normalSlopeSmoothness;
    this.poleIntensity = obj.poleIntensity;
    this.poleRange = obj.poleRange;
    this.lodFactor = obj.lodFactor;
    this.heightMapTiling = obj.heightMapTiling;
    this.heightMapFarTiling = obj.heightMapFarTiling;
    this.heightScaleRatio = obj.heightScaleRatio;
    this.radius = obj.radius;
    this.debugTiling = obj.debugTiling;
    this.debugNormal = obj.debugNormal;
    this.debugTriplanar = obj.debugTriplanar;
    this.debugBiomeMaskNoise = obj.debugBiomeMaskNoise;
    this.debugBiomeMask = obj.debugBiomeMask;
    this.heightNearest = obj.heightNearest;
    this.normalNearest = obj.normalNearest;
    this.erosionNearest = obj.erosionNearest;
    this.debugStamp = obj.debugStamp;
    this.flatAlbedo = obj.flatAlbedo;
    this.flatGradPos = obj.flatGradPos;
    this.flatNormal = obj.flatNormal;
    this.flatPbr = obj.flatPbr;
    this.flatDisplacement = obj.flatDisplacement;
    this.flatNormalStrength = obj.flatNormalStrength;
    this.flatEmissivePower = obj.flatEmissivePower;
    this.closeTiling = obj.closeTiling;
    this.middleTiling = obj.middleTiling;
    this.farTiling = obj.farTiling;
    this.materialClose = obj.materialClose;
    this.materialMiddle = obj.materialMiddle;
    this.materialFar = obj.materialFar;
    this.closeTilingWalk = obj.closeTilingWalk;
    this.middleTilingWalk = obj.middleTilingWalk;
    this.farTilingWalk = obj.farTilingWalk;
    this.materialCloseWalk = obj.materialCloseWalk;
    this.materialMiddleWalk = obj.materialMiddleWalk;
    this.materialFarWalk = obj.materialFarWalk;
    this.erosionAlbedo = obj.erosionAlbedo;
    this.erosionGradPos = obj.erosionGradPos;
    this.erosionNormal = obj.erosionNormal;
    this.erosionPbr = obj.erosionPbr;
    this.erosionDisplacement = obj.erosionDisplacement;
    this.erosionNormalStrength = obj.erosionNormalStrength;
    this.erosionEmissivePower = obj.erosionEmissivePower;
    this.erosionLocalIntensity = obj.erosionLocalIntensity;
    this.erosionCloseTiling = obj.erosionCloseTiling;
    this.erosionMiddleTiling = obj.erosionMiddleTiling;
    this.erosionFarTiling = obj.erosionFarTiling;
    this.erosionClose = obj.erosionClose;
    this.erosionMiddle = obj.erosionMiddle;
    this.erosionFar = obj.erosionFar;
    this.erosionCloseTilingWalk = obj.erosionCloseTilingWalk;
    this.erosionMiddleTilingWalk = obj.erosionMiddleTilingWalk;
    this.erosionFarTilingWalk = obj.erosionFarTilingWalk;
    this.erosionCloseWalk = obj.erosionCloseWalk;
    this.erosionMiddleWalk = obj.erosionMiddleWalk;
    this.erosionFarWalk = obj.erosionFarWalk;
    this.grassAlbedo = obj.grassAlbedo;
    this.grassGradPos = obj.grassGradPos;
    this.grassNormal = obj.grassNormal;
    this.grassPbr = obj.grassPbr;
    this.grassDisplacement = obj.grassDisplacement;
    this.grassNormalStrength = obj.grassNormalStrength;
    this.grassEmissivePower = obj.grassEmissivePower;
    this.grassHueVarTiling = obj.grassHueVarTiling;
    this.grassStart = obj.grassStart;
    this.grassEnd = obj.grassEnd;
    this.grassCloseTiling = obj.grassCloseTiling;
    this.grassMiddleTiling = obj.grassMiddleTiling;
    this.grassFarTiling = obj.grassFarTiling;
    this.grassClose = obj.grassClose;
    this.grassMiddle = obj.grassMiddle;
    this.grassFar = obj.grassFar;
    this.grassCloseTilingWalk = obj.grassCloseTilingWalk;
    this.grassMiddleTilingWalk = obj.grassMiddleTilingWalk;
    this.grassFarTilingWalk = obj.grassFarTilingWalk;
    this.grassCloseWalk = obj.grassCloseWalk;
    this.grassMiddleWalk = obj.grassMiddleWalk;
    this.grassFarWalk = obj.grassFarWalk;
    this.slopeAlbedo = obj.slopeAlbedo;
    this.slopeGradPos = obj.slopeGradPos;
    this.slopeNormal = obj.slopeNormal;
    this.slopePbr = obj.slopePbr;
    this.slopeDisplacement = obj.slopeDisplacement;
    this.slopeNormalStrength = obj.slopeNormalStrength;
    this.slopeFlattenReducePower = obj.slopeFlattenReducePower;
    this.slopeEmissivePower = obj.slopeEmissivePower;
    this.VERTICAL_SLOPE = obj.VERTICAL_SLOPE;
    this.slopeCloseTiling = obj.slopeCloseTiling;
    this.slopeMiddleTiling = obj.slopeMiddleTiling;
    this.slopeFarTiling = obj.slopeFarTiling;
    this.slopeClose = obj.slopeClose;
    this.slopeMiddle = obj.slopeMiddle;
    this.slopeFar = obj.slopeFar;
    this.slopeCloseTilingWalk = obj.slopeCloseTilingWalk;
    this.slopeMiddleTilingWalk = obj.slopeMiddleTilingWalk;
    this.slopeFarTilingWalk = obj.slopeFarTilingWalk;
    this.slopeCloseWalk = obj.slopeCloseWalk;
    this.slopeMiddleWalk = obj.slopeMiddleWalk;
    this.slopeFarWalk = obj.slopeFarWalk;
    this.colorGradient = obj.colorGradient;
    this.farColorGradient = obj.farColorGradient;
    this.grassGradient = obj.grassGradient;
    this.propsGradient = obj.propsGradient;
    this.bigPropsGradient = obj.bigPropsGradient;
    this.heightBlendPower = obj.heightBlendPower;
    this.heightBlendSmoothness = obj.heightBlendSmoothness;
    this.erosionBlendSmoothness = obj.erosionBlendSmoothness;
    this.heightMap = obj.heightMap;
    this.erosionMap = obj.erosionMap;
    this.globalTexture = obj.globalTexture;
    this.flattenTexture = obj.flattenTexture;
    this.flattenScale = obj.flattenScale;
    this.biomeMaskNoiseTexture = obj.biomeMaskNoiseTexture;
    this.biomeMaskNoiseScale = obj.biomeMaskNoiseScale;
    this.biomeMaskNoiseIntensity = obj.biomeMaskNoiseIntensity;
    this.farStampGradientOffset = obj.farStampGradientOffset;
    this.farStampOpacity = obj.farStampOpacity;
    this.parallaxWalkRange = obj.parallaxWalkRange;
    this.parallaxShipRange = obj.parallaxShipRange;
    this.parallaxFadeRatio = obj.parallaxFadeRatio;
    this.parallaxAmount = obj.parallaxAmount;
    this.parallaxQuality = obj.parallaxQuality;
    this.fancyColor = obj.fancyColor;
    this.generationUID = obj.generationUID;
    this.stamps = obj.stamps;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@7733
    obj = this.copyToDynamic(obj);
    if (this.triplanarSharpness != 10) {
      obj["triplanarSharpness"] = this.triplanarSharpness;
    }
    if (this.triplanarMaterialSharpness != 1) {
      obj["triplanarMaterialSharpness"] = this.triplanarMaterialSharpness;
    }
    if (this.normalStrength != 1.5) {
      obj["normalStrength"] = this.normalStrength;
    }
    if (this.flattenPower != 2) {
      obj["flattenPower"] = this.flattenPower;
    }
    if (this.flattenNormalMin != 0.08) {
      obj["flattenNormalMin"] = this.flattenNormalMin;
    }
    if (this.subdivision != 30) {
      obj["subdivision"] = this.subdivision;
    }
    if (this.extraLODRadius != 4) {
      obj["extraLODRadius"] = this.extraLODRadius;
    }
    if (this.walkExtraLODRadius != 3) {
      obj["walkExtraLODRadius"] = this.walkExtraLODRadius;
    }
    if (this.extraSubdivision != 50) {
      obj["extraSubdivision"] = this.extraSubdivision;
    }
    if (this.extraDepth != 2) {
      obj["extraDepth"] = this.extraDepth;
    }
    if (this.walkExtraDepth != 4) {
      obj["walkExtraDepth"] = this.walkExtraDepth;
    }
    if (this.density != 100) {
      obj["density"] = this.density;
    }
    if (this.stampFlattenNormalMin != 0.3) {
      obj["stampFlattenNormalMin"] = this.stampFlattenNormalMin;
    }
    if (this.walkDisplacementFactor != 10) {
      obj["walkDisplacementFactor"] = this.walkDisplacementFactor;
    }
    if (this.materialGradientRange != 0.2) {
      obj["materialGradientRange"] = this.materialGradientRange;
    }
    if (this.normalSlopeThreshold != 0.8) {
      obj["normalSlopeThreshold"] = this.normalSlopeThreshold;
    }
    if (this.normalSlopeIntensity != 0.1) {
      obj["normalSlopeIntensity"] = this.normalSlopeIntensity;
    }
    if (this.normalSlopeSmoothness != 5) {
      obj["normalSlopeSmoothness"] = this.normalSlopeSmoothness;
    }
    if (this.poleIntensity != 1) {
      obj["poleIntensity"] = this.poleIntensity;
    }
    if (this.poleRange != 0.01) {
      obj["poleRange"] = this.poleRange;
    }
    if (this.lodFactor != 1.5) {
      obj["lodFactor"] = this.lodFactor;
    }
    if (this.heightMapTiling != 5) {
      obj["heightMapTiling"] = this.heightMapTiling;
    }
    if (this.heightMapFarTiling != 2) {
      obj["heightMapFarTiling"] = this.heightMapFarTiling;
    }
    if (this.heightScaleRatio != 70) {
      obj["heightScaleRatio"] = this.heightScaleRatio;
    }
    if (this.radius != 64000) {
      obj["radius"] = this.radius;
    }
    if (this.debugTiling != false) {
      obj["debugTiling"] = this.debugTiling;
    }
    if (this.debugNormal != false) {
      obj["debugNormal"] = this.debugNormal;
    }
    if (this.debugTriplanar != false) {
      obj["debugTriplanar"] = this.debugTriplanar;
    }
    if (this.debugBiomeMaskNoise != false) {
      obj["debugBiomeMaskNoise"] = this.debugBiomeMaskNoise;
    }
    if (this.debugBiomeMask != false) {
      obj["debugBiomeMask"] = this.debugBiomeMask;
    }
    if (this.heightNearest != false) {
      obj["heightNearest"] = this.heightNearest;
    }
    if (this.normalNearest != false) {
      obj["normalNearest"] = this.normalNearest;
    }
    if (this.erosionNearest != false) {
      obj["erosionNearest"] = this.erosionNearest;
    }
    if (this.debugStamp != false) {
      obj["debugStamp"] = this.debugStamp;
    }
    if (this.flatAlbedo != null) {
      obj["flatAlbedo"] = this.flatAlbedo;
    }
    if (this.flatGradPos != 0) {
      obj["flatGradPos"] = this.flatGradPos;
    }
    if (this.flatNormal != null) {
      obj["flatNormal"] = this.flatNormal;
    }
    if (this.flatPbr != null) {
      obj["flatPbr"] = this.flatPbr;
    }
    if (this.flatDisplacement != 100) {
      obj["flatDisplacement"] = this.flatDisplacement;
    }
    if (this.flatNormalStrength != 1) {
      obj["flatNormalStrength"] = this.flatNormalStrength;
    }
    if (this.flatEmissivePower != 0) {
      obj["flatEmissivePower"] = this.flatEmissivePower;
    }
    if (this.closeTiling != 50) {
      obj["closeTiling"] = this.closeTiling;
    }
    if (this.middleTiling != 1000) {
      obj["middleTiling"] = this.middleTiling;
    }
    if (this.farTiling != 2000) {
      obj["farTiling"] = this.farTiling;
    }
    if (this.materialClose != 100) {
      obj["materialClose"] = this.materialClose;
    }
    if (this.materialMiddle != 1000) {
      obj["materialMiddle"] = this.materialMiddle;
    }
    if (this.materialFar != 2000) {
      obj["materialFar"] = this.materialFar;
    }
    if (this.closeTilingWalk != 50) {
      obj["closeTilingWalk"] = this.closeTilingWalk;
    }
    if (this.middleTilingWalk != 1000) {
      obj["middleTilingWalk"] = this.middleTilingWalk;
    }
    if (this.farTilingWalk != 2000) {
      obj["farTilingWalk"] = this.farTilingWalk;
    }
    if (this.materialCloseWalk != 100) {
      obj["materialCloseWalk"] = this.materialCloseWalk;
    }
    if (this.materialMiddleWalk != 1000) {
      obj["materialMiddleWalk"] = this.materialMiddleWalk;
    }
    if (this.materialFarWalk != 2000) {
      obj["materialFarWalk"] = this.materialFarWalk;
    }
    if (this.erosionAlbedo != null) {
      obj["erosionAlbedo"] = this.erosionAlbedo;
    }
    if (this.erosionGradPos != 0.5) {
      obj["erosionGradPos"] = this.erosionGradPos;
    }
    if (this.erosionNormal != null) {
      obj["erosionNormal"] = this.erosionNormal;
    }
    if (this.erosionPbr != null) {
      obj["erosionPbr"] = this.erosionPbr;
    }
    if (this.erosionDisplacement != 100) {
      obj["erosionDisplacement"] = this.erosionDisplacement;
    }
    if (this.erosionNormalStrength != 1) {
      obj["erosionNormalStrength"] = this.erosionNormalStrength;
    }
    if (this.erosionEmissivePower != 0) {
      obj["erosionEmissivePower"] = this.erosionEmissivePower;
    }
    if (this.erosionLocalIntensity != 1) {
      obj["erosionLocalIntensity"] = this.erosionLocalIntensity;
    }
    if (this.erosionCloseTiling != 50) {
      obj["erosionCloseTiling"] = this.erosionCloseTiling;
    }
    if (this.erosionMiddleTiling != 1000) {
      obj["erosionMiddleTiling"] = this.erosionMiddleTiling;
    }
    if (this.erosionFarTiling != 2000) {
      obj["erosionFarTiling"] = this.erosionFarTiling;
    }
    if (this.erosionClose != 100) {
      obj["erosionClose"] = this.erosionClose;
    }
    if (this.erosionMiddle != 1000) {
      obj["erosionMiddle"] = this.erosionMiddle;
    }
    if (this.erosionFar != 2000) {
      obj["erosionFar"] = this.erosionFar;
    }
    if (this.erosionCloseTilingWalk != 50) {
      obj["erosionCloseTilingWalk"] = this.erosionCloseTilingWalk;
    }
    if (this.erosionMiddleTilingWalk != 1000) {
      obj["erosionMiddleTilingWalk"] = this.erosionMiddleTilingWalk;
    }
    if (this.erosionFarTilingWalk != 2000) {
      obj["erosionFarTilingWalk"] = this.erosionFarTilingWalk;
    }
    if (this.erosionCloseWalk != 100) {
      obj["erosionCloseWalk"] = this.erosionCloseWalk;
    }
    if (this.erosionMiddleWalk != 1000) {
      obj["erosionMiddleWalk"] = this.erosionMiddleWalk;
    }
    if (this.erosionFarWalk != 2000) {
      obj["erosionFarWalk"] = this.erosionFarWalk;
    }
    if (this.grassAlbedo != null) {
      obj["grassAlbedo"] = this.grassAlbedo;
    }
    if (this.grassGradPos != 0) {
      obj["grassGradPos"] = this.grassGradPos;
    }
    if (this.grassNormal != null) {
      obj["grassNormal"] = this.grassNormal;
    }
    if (this.grassPbr != null) {
      obj["grassPbr"] = this.grassPbr;
    }
    if (this.grassDisplacement != 100) {
      obj["grassDisplacement"] = this.grassDisplacement;
    }
    if (this.grassNormalStrength != 1) {
      obj["grassNormalStrength"] = this.grassNormalStrength;
    }
    if (this.grassEmissivePower != 0) {
      obj["grassEmissivePower"] = this.grassEmissivePower;
    }
    if (this.grassHueVarTiling != 60) {
      obj["grassHueVarTiling"] = this.grassHueVarTiling;
    }
    if (this.grassStart != 0.4) {
      obj["grassStart"] = this.grassStart;
    }
    if (this.grassEnd != 0.8) {
      obj["grassEnd"] = this.grassEnd;
    }
    if (this.grassCloseTiling != 50) {
      obj["grassCloseTiling"] = this.grassCloseTiling;
    }
    if (this.grassMiddleTiling != 1000) {
      obj["grassMiddleTiling"] = this.grassMiddleTiling;
    }
    if (this.grassFarTiling != 2000) {
      obj["grassFarTiling"] = this.grassFarTiling;
    }
    if (this.grassClose != 100) {
      obj["grassClose"] = this.grassClose;
    }
    if (this.grassMiddle != 1000) {
      obj["grassMiddle"] = this.grassMiddle;
    }
    if (this.grassFar != 2000) {
      obj["grassFar"] = this.grassFar;
    }
    if (this.grassCloseTilingWalk != 50) {
      obj["grassCloseTilingWalk"] = this.grassCloseTilingWalk;
    }
    if (this.grassMiddleTilingWalk != 1000) {
      obj["grassMiddleTilingWalk"] = this.grassMiddleTilingWalk;
    }
    if (this.grassFarTilingWalk != 2000) {
      obj["grassFarTilingWalk"] = this.grassFarTilingWalk;
    }
    if (this.grassCloseWalk != 100) {
      obj["grassCloseWalk"] = this.grassCloseWalk;
    }
    if (this.grassMiddleWalk != 1000) {
      obj["grassMiddleWalk"] = this.grassMiddleWalk;
    }
    if (this.grassFarWalk != 2000) {
      obj["grassFarWalk"] = this.grassFarWalk;
    }
    if (this.slopeAlbedo != null) {
      obj["slopeAlbedo"] = this.slopeAlbedo;
    }
    if (this.slopeGradPos != 1) {
      obj["slopeGradPos"] = this.slopeGradPos;
    }
    if (this.slopeNormal != null) {
      obj["slopeNormal"] = this.slopeNormal;
    }
    if (this.slopePbr != null) {
      obj["slopePbr"] = this.slopePbr;
    }
    if (this.slopeDisplacement != 100) {
      obj["slopeDisplacement"] = this.slopeDisplacement;
    }
    if (this.slopeNormalStrength != 1) {
      obj["slopeNormalStrength"] = this.slopeNormalStrength;
    }
    if (this.slopeFlattenReducePower != 2) {
      obj["slopeFlattenReducePower"] = this.slopeFlattenReducePower;
    }
    if (this.slopeEmissivePower != 0) {
      obj["slopeEmissivePower"] = this.slopeEmissivePower;
    }
    if (this.VERTICAL_SLOPE != false) {
      obj["VERTICAL_SLOPE"] = this.VERTICAL_SLOPE;
    }
    if (this.slopeCloseTiling != 50) {
      obj["slopeCloseTiling"] = this.slopeCloseTiling;
    }
    if (this.slopeMiddleTiling != 1000) {
      obj["slopeMiddleTiling"] = this.slopeMiddleTiling;
    }
    if (this.slopeFarTiling != 2000) {
      obj["slopeFarTiling"] = this.slopeFarTiling;
    }
    if (this.slopeClose != 100) {
      obj["slopeClose"] = this.slopeClose;
    }
    if (this.slopeMiddle != 1000) {
      obj["slopeMiddle"] = this.slopeMiddle;
    }
    if (this.slopeFar != 2000) {
      obj["slopeFar"] = this.slopeFar;
    }
    if (this.slopeCloseTilingWalk != 50) {
      obj["slopeCloseTilingWalk"] = this.slopeCloseTilingWalk;
    }
    if (this.slopeMiddleTilingWalk != 1000) {
      obj["slopeMiddleTilingWalk"] = this.slopeMiddleTilingWalk;
    }
    if (this.slopeFarTilingWalk != 2000) {
      obj["slopeFarTilingWalk"] = this.slopeFarTilingWalk;
    }
    if (this.slopeCloseWalk != 100) {
      obj["slopeCloseWalk"] = this.slopeCloseWalk;
    }
    if (this.slopeMiddleWalk != 1000) {
      obj["slopeMiddleWalk"] = this.slopeMiddleWalk;
    }
    if (this.slopeFarWalk != 2000) {
      obj["slopeFarWalk"] = this.slopeFarWalk;
    }
    if (this.colorGradient != null) {
      obj["colorGradient"] = this.colorGradient;
    }
    if (this.farColorGradient != null) {
      obj["farColorGradient"] = this.farColorGradient;
    }
    if (this.grassGradient != null) {
      obj["grassGradient"] = this.grassGradient;
    }
    if (this.propsGradient != null) {
      obj["propsGradient"] = this.propsGradient;
    }
    if (this.bigPropsGradient != null) {
      obj["bigPropsGradient"] = this.bigPropsGradient;
    }
    if (this.heightBlendPower != 5) {
      obj["heightBlendPower"] = this.heightBlendPower;
    }
    if (this.heightBlendSmoothness != 1) {
      obj["heightBlendSmoothness"] = this.heightBlendSmoothness;
    }
    if (this.erosionBlendSmoothness != 1) {
      obj["erosionBlendSmoothness"] = this.erosionBlendSmoothness;
    }
    if (this.heightMap != null) {
      obj["heightMap"] = this.heightMap;
    }
    if (this.erosionMap != null) {
      obj["erosionMap"] = this.erosionMap;
    }
    if (this.globalTexture != null) {
      obj["globalTexture"] = this.globalTexture;
    }
    if (this.flattenTexture != null) {
      obj["flattenTexture"] = this.flattenTexture;
    }
    if (this.flattenScale != 1) {
      obj["flattenScale"] = this.flattenScale;
    }
    if (this.biomeMaskNoiseTexture != null) {
      obj["biomeMaskNoiseTexture"] = this.biomeMaskNoiseTexture;
    }
    if (this.biomeMaskNoiseScale != 1) {
      obj["biomeMaskNoiseScale"] = this.biomeMaskNoiseScale;
    }
    if (this.biomeMaskNoiseIntensity != 0) {
      obj["biomeMaskNoiseIntensity"] = this.biomeMaskNoiseIntensity;
    }
    if (this.farStampGradientOffset != 0.75) {
      obj["farStampGradientOffset"] = this.farStampGradientOffset;
    }
    if (this.farStampOpacity != 0.5) {
      obj["farStampOpacity"] = this.farStampOpacity;
    }
    if (this.parallaxWalkRange != 15) {
      obj["parallaxWalkRange"] = this.parallaxWalkRange;
    }
    if (this.parallaxShipRange != 75) {
      obj["parallaxShipRange"] = this.parallaxShipRange;
    }
    if (this.parallaxFadeRatio != 0.5) {
      obj["parallaxFadeRatio"] = this.parallaxFadeRatio;
    }
    if (this.parallaxAmount != 0) {
      obj["parallaxAmount"] = this.parallaxAmount;
    }
    if (this.parallaxQuality != 1) {
      obj["parallaxQuality"] = this.parallaxQuality;
    }
    if (this.fancyColor != 16711935) {
      obj["fancyColor"] = this.fancyColor;
    }
    if (this.generationUID != -1) {
      obj["generationUID"] = this.generationUID;
    }
    if (this.stamps.length > 0) {
      if (this.stamps == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.stamps;
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["stamps"] = target;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@7734
    this.postCloneInit();
    this.debugWalk = false;
    // alloc_array@333
    // <none>@334
    this.externalBaseShaders = <none>(alloc_array([missing expr], 0));
  }
}

class prefab.planet.$Planet extends hl.Class {
  var NOT_GENERATED: Int;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.stamps = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.externalBaseShaders = <none>(alloc_array([missing expr], 0));
    this.generationUID = -1;
    this.fancyColor = 16711935;
    this.parallaxQuality = 1;
    this.parallaxAmount = 0;
    this.parallaxFadeRatio = 0.5;
    this.parallaxShipRange = 75;
    this.parallaxWalkRange = 15;
    this.farStampOpacity = 0.5;
    this.farStampGradientOffset = 0.75;
    this.biomeMaskNoiseIntensity = 0;
    this.biomeMaskNoiseScale = 1;
    this.flattenScale = 1;
    this.erosionBlendSmoothness = 1;
    this.heightBlendSmoothness = 1;
    this.heightBlendPower = 5;
    this.slopeFarWalk = 2000;
    this.slopeMiddleWalk = 1000;
    this.slopeCloseWalk = 100;
    this.slopeFarTilingWalk = 2000;
    this.slopeMiddleTilingWalk = 1000;
    this.slopeCloseTilingWalk = 50;
    this.slopeFar = 2000;
    this.slopeMiddle = 1000;
    this.slopeClose = 100;
    this.slopeFarTiling = 2000;
    this.slopeMiddleTiling = 1000;
    this.slopeCloseTiling = 50;
    this.slopeEmissivePower = 0;
    this.slopeFlattenReducePower = 2;
    this.slopeNormalStrength = 1;
    this.slopeDisplacement = 100;
    this.slopeGradPos = 1;
    this.grassFarWalk = 2000;
    this.grassMiddleWalk = 1000;
    this.grassCloseWalk = 100;
    this.grassFarTilingWalk = 2000;
    this.grassMiddleTilingWalk = 1000;
    this.grassCloseTilingWalk = 50;
    this.grassFar = 2000;
    this.grassMiddle = 1000;
    this.grassClose = 100;
    this.grassFarTiling = 2000;
    this.grassMiddleTiling = 1000;
    this.grassCloseTiling = 50;
    this.grassEnd = 0.8;
    this.grassStart = 0.4;
    this.grassHueVarTiling = 60;
    this.grassEmissivePower = 0;
    this.grassNormalStrength = 1;
    this.grassDisplacement = 100;
    this.grassGradPos = 0;
    this.erosionFarWalk = 2000;
    this.erosionMiddleWalk = 1000;
    this.erosionCloseWalk = 100;
    this.erosionFarTilingWalk = 2000;
    this.erosionMiddleTilingWalk = 1000;
    this.erosionCloseTilingWalk = 50;
    this.erosionFar = 2000;
    this.erosionMiddle = 1000;
    this.erosionClose = 100;
    this.erosionFarTiling = 2000;
    this.erosionMiddleTiling = 1000;
    this.erosionCloseTiling = 50;
    this.erosionLocalIntensity = 1;
    this.erosionEmissivePower = 0;
    this.erosionNormalStrength = 1;
    this.erosionDisplacement = 100;
    this.erosionGradPos = 0.5;
    this.materialFarWalk = 2000;
    this.materialMiddleWalk = 1000;
    this.materialCloseWalk = 100;
    this.farTilingWalk = 2000;
    this.middleTilingWalk = 1000;
    this.closeTilingWalk = 50;
    this.materialFar = 2000;
    this.materialMiddle = 1000;
    this.materialClose = 100;
    this.farTiling = 2000;
    this.middleTiling = 1000;
    this.closeTiling = 50;
    this.flatEmissivePower = 0;
    this.flatNormalStrength = 1;
    this.flatDisplacement = 100;
    this.flatGradPos = 0;
    this.debugWalk = false;
    this.debugStamp = false;
    this.erosionNearest = false;
    this.normalNearest = false;
    this.heightNearest = false;
    this.debugBiomeMask = false;
    this.debugBiomeMaskNoise = false;
    this.debugTriplanar = false;
    this.debugNormal = false;
    this.debugTiling = false;
    this.radius = 64000;
    this.heightScaleRatio = 70;
    this.heightMapFarTiling = 2;
    this.heightMapTiling = 5;
    this.lodFactor = 1.5;
    this.poleRange = 0.01;
    this.poleIntensity = 1;
    this.normalSlopeSmoothness = 5;
    this.normalSlopeIntensity = 0.1;
    this.normalSlopeThreshold = 0.8;
    this.materialGradientRange = 0.2;
    this.walkDisplacementFactor = 10;
    this.stampFlattenNormalMin = 0.3;
    this.density = 100;
    this.walkExtraDepth = 4;
    this.extraDepth = 2;
    this.extraSubdivision = 50;
    this.walkExtraLODRadius = 3;
    this.extraLODRadius = 4;
    this.subdivision = 30;
    this.flattenNormalMin = 0.08;
    this.flattenPower = 2;
    this.normalStrength = 1.5;
    this.triplanarMaterialSharpness = 1;
    this.triplanarSharpness = 10;
    // __constructor__@7736
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.$Planet.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 162)[0] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "triplanarSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "triplanarMaterialSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[2] = {defaultValue: 1.5, hasSetter: false, meta: new dynobj@10325(), name: "normalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[3] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "flattenPower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[4] = {defaultValue: 0.08, hasSetter: false, meta: new dynobj@10325(), name: "flattenNormalMin", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[5] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "subdivision", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[6] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "extraLODRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[7] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "walkExtraLODRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[8] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "extraSubdivision", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[9] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "extraDepth", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[10] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "walkExtraDepth", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[11] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "density", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[12] = {defaultValue: 0.3, hasSetter: false, meta: new dynobj@10325(), name: "stampFlattenNormalMin", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[13] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "walkDisplacementFactor", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[14] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "materialGradientRange", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[15] = {defaultValue: 0.8, hasSetter: false, meta: new dynobj@10325(), name: "normalSlopeThreshold", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[16] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "normalSlopeIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[17] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "normalSlopeSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "poleIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[19] = {defaultValue: 0.01, hasSetter: false, meta: new dynobj@10325(), name: "poleRange", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[20] = {defaultValue: 1.5, hasSetter: false, meta: new dynobj@10325(), name: "lodFactor", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[21] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "heightMapTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[22] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "heightMapFarTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[23] = {defaultValue: 70, hasSetter: false, meta: new dynobj@10325(), name: "heightScaleRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[24] = {defaultValue: 64000, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[26] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[27] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugTriplanar", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugBiomeMaskNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugBiomeMask", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[30] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "heightNearest", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[31] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "normalNearest", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[32] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "erosionNearest", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[33] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugStamp", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[34] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flatAlbedo", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[35] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "flatGradPos", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[36] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flatNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[37] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flatPbr", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[38] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "flatDisplacement", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[39] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "flatNormalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[40] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "flatEmissivePower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[41] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "closeTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[42] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "middleTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[43] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "farTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[44] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "materialClose", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[45] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "materialMiddle", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[46] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "materialFar", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[47] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "closeTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[48] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "middleTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[49] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "farTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[50] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "materialCloseWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[51] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "materialMiddleWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[52] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "materialFarWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[53] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "erosionAlbedo", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[54] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "erosionGradPos", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[55] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "erosionNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[56] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "erosionPbr", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[57] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "erosionDisplacement", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[58] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "erosionNormalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[59] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "erosionEmissivePower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[60] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "erosionLocalIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[61] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "erosionCloseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[62] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "erosionMiddleTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[63] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "erosionFarTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[64] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "erosionClose", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[65] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "erosionMiddle", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[66] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "erosionFar", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[67] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "erosionCloseTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[68] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "erosionMiddleTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[69] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "erosionFarTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[70] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "erosionCloseWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[71] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "erosionMiddleWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[72] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "erosionFarWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[73] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "grassAlbedo", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[74] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "grassGradPos", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[75] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "grassNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[76] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "grassPbr", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[77] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "grassDisplacement", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[78] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "grassNormalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[79] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "grassEmissivePower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[80] = {defaultValue: 60, hasSetter: false, meta: new dynobj@10325(), name: "grassHueVarTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[81] = {defaultValue: 0.4, hasSetter: false, meta: new dynobj@10325(), name: "grassStart", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[82] = {defaultValue: 0.8, hasSetter: false, meta: new dynobj@10325(), name: "grassEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[83] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "grassCloseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[84] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "grassMiddleTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[85] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "grassFarTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[86] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "grassClose", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[87] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "grassMiddle", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[88] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "grassFar", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[89] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "grassCloseTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[90] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "grassMiddleTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[91] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "grassFarTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[92] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "grassCloseWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[93] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "grassMiddleWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[94] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "grassFarWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[95] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "slopeAlbedo", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[96] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "slopeGradPos", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[97] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "slopeNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[98] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "slopePbr", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[99] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "slopeDisplacement", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[100] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "slopeNormalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[101] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "slopeFlattenReducePower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[102] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "slopeEmissivePower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[103] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "VERTICAL_SLOPE", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[104] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "slopeCloseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[105] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "slopeMiddleTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[106] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "slopeFarTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[107] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "slopeClose", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[108] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "slopeMiddle", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[109] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "slopeFar", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[110] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "slopeCloseTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[111] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "slopeMiddleTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[112] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "slopeFarTilingWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[113] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "slopeCloseWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[114] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "slopeMiddleWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[115] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "slopeFarWalk", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[116] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "colorGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[117] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "farColorGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[118] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "grassGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[119] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "propsGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[120] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "bigPropsGradient", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[121] = {defaultValue: 5, hasSetter: false, meta: new dynobj@10325(), name: "heightBlendPower", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[122] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "heightBlendSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[123] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "erosionBlendSmoothness", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[124] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "heightMap", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[125] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "erosionMap", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[126] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "globalTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[127] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flattenTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[128] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "flattenScale", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[129] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "biomeMaskNoiseTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[130] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "biomeMaskNoiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[131] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "biomeMaskNoiseIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[132] = {defaultValue: 0.75, hasSetter: false, meta: new dynobj@10325(), name: "farStampGradientOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[133] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "farStampOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[134] = {defaultValue: 15, hasSetter: false, meta: new dynobj@10325(), name: "parallaxWalkRange", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[135] = {defaultValue: 75, hasSetter: false, meta: new dynobj@10325(), name: "parallaxShipRange", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[136] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "parallaxFadeRatio", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[137] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "parallaxAmount", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[138] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "parallaxQuality", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[139] = {defaultValue: 16711935, hasSetter: false, meta: new dynobj@10325(), name: "fancyColor", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[140] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "generationUID", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[141] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "stamps", type: null};
      alloc_array([missing expr], 162)[142] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "SPHERE", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[143] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "OCCLUSION", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[144] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "DEBUG_SPIDER", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 162)[145] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 162)[146] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 162)[147] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[148] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[149] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[150] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[151] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[152] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[153] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 162)[154] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 162)[155] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 162)[156] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 162)[157] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 162)[158] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 162)[159] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 162)[160] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 162)[161] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.$Planet.serializablePropsFields = <none>(alloc_array([missing expr], 162));
    }
    return prefab.planet.$Planet.serializablePropsFields;
  }

  dynamic function emptyStamp(): other {
    return {heightScale: 1, latitude: 0, longitude: 0, mask: null, offset: 0, resmask: null, rotate: 0, size: 0, texture: null};
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.density = temp.0.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.density;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.subdivision = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Int {
  return reg0.subdivision;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.extraLODRadius = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.extraLODRadius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.walkExtraLODRadius = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.walkExtraLODRadius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.extraDepth = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Int {
  return reg0.extraDepth;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.walkExtraDepth = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Int {
  return reg0.walkExtraDepth;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.extraSubdivision = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Int {
  return reg0.extraSubdivision;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.triplanarSharpness = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.triplanarSharpness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.triplanarMaterialSharpness = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.triplanarMaterialSharpness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.normalStrength = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.normalStrength;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flattenPower = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.flattenPower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flattenNormalMin = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.flattenNormalMin;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.poleIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.poleIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.poleRange = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.poleRange;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stampFlattenNormalMin = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.stampFlattenNormalMin;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.materialGradientRange = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.materialGradientRange;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.normalSlopeThreshold = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.normalSlopeThreshold;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.normalSlopeSmoothness = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.normalSlopeSmoothness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.normalSlopeIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.normalSlopeIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.lodFactor = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.lodFactor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightScaleRatio = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.heightScaleRatio;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.radius = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.radius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightMap = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.heightMap;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionMap = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.erosionMap;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.globalTexture = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.globalTexture;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flattenTexture = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.flattenTexture;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flattenScale = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.flattenScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.biomeMaskNoiseTexture = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.biomeMaskNoiseTexture;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.biomeMaskNoiseScale = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.biomeMaskNoiseScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.biomeMaskNoiseIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.biomeMaskNoiseIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightMapTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.heightMapTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightMapFarTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.heightMapFarTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.farStampGradientOffset = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.farStampGradientOffset;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.farStampOpacity = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.farStampOpacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.propsGradient = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Dynamic {
  return reg0.propsGradient;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.bigPropsGradient = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Dynamic {
  return reg0.bigPropsGradient;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.colorGradient = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Dynamic {
  return reg0.colorGradient;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.farColorGradient = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Dynamic {
  return reg0.farColorGradient;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fancyColor = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Int {
  return reg0.fancyColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassGradient = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Dynamic {
  return reg0.grassGradient;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.parallaxWalkRange = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.parallaxWalkRange;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.parallaxShipRange = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.parallaxShipRange;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.parallaxFadeRatio = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.parallaxFadeRatio;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.parallaxAmount = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.parallaxAmount;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.parallaxQuality = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Int {
  return reg0.parallaxQuality;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightBlendPower = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.heightBlendPower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightBlendSmoothness = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.heightBlendSmoothness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionBlendSmoothness = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionBlendSmoothness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flatAlbedo = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.flatAlbedo;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flatNormal = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.flatNormal;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flatPbr = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.flatPbr;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flatNormalStrength = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.flatNormalStrength;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flatGradPos = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.flatGradPos;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flatDisplacement = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.flatDisplacement;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flatEmissivePower = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.flatEmissivePower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.closeTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.closeTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.middleTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.middleTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.farTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.farTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.materialClose = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.materialClose;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.materialMiddle = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.materialMiddle;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.materialFar = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.materialFar;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.closeTilingWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.closeTilingWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.middleTilingWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.middleTilingWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.farTilingWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.farTilingWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.materialCloseWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.materialCloseWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.materialMiddleWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.materialMiddleWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.materialFarWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.materialFarWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionAlbedo = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.erosionAlbedo;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionNormal = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.erosionNormal;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionPbr = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.erosionPbr;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionNormalStrength = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionNormalStrength;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionGradPos = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionGradPos;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionDisplacement = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionDisplacement;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionEmissivePower = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionEmissivePower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionLocalIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionLocalIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionCloseTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionCloseTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionMiddleTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionMiddleTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionFarTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionFarTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionClose = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionClose;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionMiddle = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionMiddle;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionFar = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.erosionFar;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.VERTICAL_SLOPE = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.VERTICAL_SLOPE;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeAlbedo = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.slopeAlbedo;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeNormal = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.slopeNormal;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopePbr = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.slopePbr;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeNormalStrength = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeNormalStrength;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeFlattenReducePower = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeFlattenReducePower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeGradPos = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeGradPos;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeDisplacement = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeDisplacement;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeEmissivePower = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeEmissivePower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeCloseTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeCloseTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeMiddleTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeMiddleTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeFarTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeFarTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeClose = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeClose;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeMiddle = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeMiddle;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeFar = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeFar;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeCloseTilingWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeCloseTilingWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeMiddleTilingWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeMiddleTilingWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeFarTilingWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeFarTilingWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeCloseWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeCloseWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeMiddleWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeMiddleWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.slopeFarWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.slopeFarWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassStart = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassStart;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassEnd = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassEnd;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassAlbedo = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.grassAlbedo;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassNormal = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.grassNormal;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassPbr = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): <none> {
  return reg0.grassPbr;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassNormalStrength = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassNormalStrength;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassGradPos = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassGradPos;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassDisplacement = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassDisplacement;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassEmissivePower = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassEmissivePower;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassHueVarTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassHueVarTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassCloseTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassCloseTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassMiddleTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassMiddleTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassFarTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassFarTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassClose = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassClose;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassMiddle = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassMiddle;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassFar = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassFar;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassCloseTilingWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassCloseTilingWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassMiddleTilingWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassMiddleTilingWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassFarTilingWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassFarTilingWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassCloseWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassCloseWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassMiddleWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassMiddleWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.grassFarWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Float {
  return reg0.grassFarWalk;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.DEBUG_SPIDER = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.DEBUG_SPIDER;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.SPHERE = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.SPHERE;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.OCCLUSION = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.OCCLUSION;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.debugTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugNormal = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.debugNormal;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugTriplanar = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.debugTriplanar;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugBiomeMaskNoise = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.debugBiomeMaskNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugBiomeMask = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.debugBiomeMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightNearest = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.heightNearest;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.normalNearest = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.normalNearest;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.erosionNearest = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.erosionNearest;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugStamp = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.debugStamp;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugWalk = temp.1.get_value();
}

static function <none>(_: prefab.planet.Planet): Bool {
  return reg0.debugWalk;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.texture = temp.1.array[0].get_value();
}

static function <none>(_: other): <none> {
  return reg0.texture;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.mask = temp.1.array[0].get_value();
}

static function <none>(_: other): <none> {
  return reg0.mask;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.offset = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.offset;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.size = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.latitude = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.latitude;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.longitude = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.longitude;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.rotate = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.rotate;
}

static function <none>(temp: other, _: Bool) {
  if (temp.1.length <= 0) {
  }
  // get_value@24713
  temp.0.heightScale = temp.1.array[0].get_value();
}

static function <none>(_: other): Float {
  return reg0.heightScale;
}

static function <none>(_: other) {
  // pop@63
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(_: other) {
  // push@64
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

