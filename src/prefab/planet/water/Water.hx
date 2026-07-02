// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.water.Water extends prefab.planet.HierarchicalSphere {
  var waterLevel: Float;
  var height: Float;
  var triplanarSharpness: Float;
  var envBlur: Float;
  var specularRoughness: Float;
  var specularColor: Int;
  var specularRoughness2: Float;
  var specularColor2: Int;
  var metalness: Float;
  var normalStrength: Float;
  var normalDistance: Float;
  var waveNormal: <none>;
  var flowMap: <none>;
  var flowIntensity: Float;
  var flowTiling: Float;
  var waveNormalScale: Float;
  var waveFarNormalScale: Float;
  var waveSpeed: Float;
  var waveFarSpeed: Float;
  var waveDisplacementTiling: Float;
  var waveFadeDeepness: Float;
  var foamProfile: Dynamic;
  var foamSize: Float;
  var foamDistance: Float;
  var foamSpeed: Float;
  var foamStartDuration: Float;
  var foamStartDelay: Float;
  var foamEndDuration: Float;
  var foamEndDelay: Float;
  var foamMicroNoise: <none>;
  var foamMicroNoiseTiling: Float;
  var foamMicroNoiseIntensity: Float;
  var foamMacroNoise: <none>;
  var foamMacroNoiseTiling: Float;
  var foamMacroNoiseIntensity: Float;
  var underWaterColor: Dynamic;
  var underWaterDist: Float;
  var underWaterMinOpacity: Float;
  var underWaterScrollSpeed: Float;
  var underWaterDistoScale: Float;
  var underWaterDisto: <none>;
  var underWaterDistoIntensity: Float;
  var underWaterExtinction: Float;
  var underWaterSkyMult: Float;
  var causticIntensity: Float;
  var causticTexture: <none>;
  var causticScale: Float;
  var causticScale2: Float;
  var causticSpeed: Float;
  var causticSpeed2: Float;
  var causticRange: Float;
  var chromaticAberration: Float;
  var color: Dynamic;
  var colorNoise: <none>;
  var colorNoiseIntensity: Float;
  var colorNoiseScale: Float;
  var waterDistanceOpacity: Float;
  var waterDistanceColor: Float;
  var opacity: Dynamic;
  var waterMinOpacity: Float;
  var sssIntensity: Float;
  var sssThreshold: Float;
  var refractionIndex: Float;
  var distortionIntensity: Float;
  var fresnelIntensity: Float;
  var fresnelSharpness: Float;
  var histogramSelectRange: Float;
  var blur1Intensity: Int;
  var blur1Radius: Int;
  var blur2Intensity: Int;
  var blur2Radius: Int;
  var shoreOffset: Float;
  var trenchIntensity: Float;
  var flattenIntensity: Float;
  var colorAdd: Int;
  var materialBlendDist: Float;
  var heightMapFromFar: Float;
  var underWaterShaftIntensity: Float;
  var underWaterShaftLacunarity: Float;
  var underWaterShaftSpeed: Float;
  var underWaterShaftFrequency: Float;
  var underWaterShaftSpeedMult: Float;
  var underWaterShaftOctaves: Int;
  var underWaterShaftPersistence: Float;
  var underWaterShaftDistance: Float;
  var underWaterShaftMaxDepth: Float;
  var waterErosion: other;
  var waterPreprocessSettings: other;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.planet.water.Water, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.underWaterShaftMaxDepth = 2000;
    this.underWaterShaftDistance = 200;
    this.underWaterShaftPersistence = 0.5;
    this.underWaterShaftOctaves = 3;
    this.underWaterShaftSpeedMult = 1.1;
    this.underWaterShaftFrequency = 180;
    this.underWaterShaftSpeed = 1;
    this.underWaterShaftLacunarity = 2;
    this.underWaterShaftIntensity = 1;
    this.heightMapFromFar = 0.3;
    this.materialBlendDist = 300;
    this.colorAdd = 0;
    this.flattenIntensity = 1;
    this.trenchIntensity = 1;
    this.shoreOffset = 1;
    this.blur2Radius = 4;
    this.blur2Intensity = 6;
    this.blur1Radius = 4;
    this.blur1Intensity = 8;
    this.histogramSelectRange = 0.12;
    this.fresnelSharpness = 1;
    this.fresnelIntensity = 1;
    this.distortionIntensity = 25;
    this.refractionIndex = 1.33;
    this.sssThreshold = 0;
    this.sssIntensity = 1;
    this.waterMinOpacity = 0.1;
    this.waterDistanceColor = 500;
    this.waterDistanceOpacity = 500;
    this.colorNoiseScale = 100;
    this.colorNoiseIntensity = 0.2;
    this.chromaticAberration = 0.01;
    this.causticRange = 300;
    this.causticSpeed2 = 0.2;
    this.causticSpeed = 0.1;
    this.causticScale2 = 2;
    this.causticScale = 1;
    this.causticIntensity = 1;
    this.underWaterSkyMult = 30;
    this.underWaterExtinction = 1;
    this.underWaterDistoIntensity = 0.1;
    this.underWaterDistoScale = 1;
    this.underWaterScrollSpeed = 0.3;
    this.underWaterMinOpacity = 0.3;
    this.underWaterDist = 1000;
    this.foamMacroNoiseIntensity = 0.5;
    this.foamMacroNoiseTiling = 1;
    this.foamMicroNoiseIntensity = 0.5;
    this.foamMicroNoiseTiling = 2;
    this.foamEndDelay = 0.1;
    this.foamEndDuration = 0.1;
    this.foamStartDelay = 0.1;
    this.foamStartDuration = 0.1;
    this.foamSpeed = 0.05;
    this.foamDistance = 2.5;
    this.foamSize = 0.1;
    this.waveFadeDeepness = 1000;
    this.waveDisplacementTiling = 10;
    this.waveFarSpeed = 0.1;
    this.waveSpeed = 1;
    this.waveFarNormalScale = 1;
    this.waveNormalScale = 1;
    this.normalDistance = 1000;
    this.normalStrength = 1;
    this.metalness = 0;
    this.specularColor2 = 16777215;
    this.specularRoughness2 = 0.8;
    this.specularColor = 10526880;
    this.specularRoughness = 0.25;
    this.envBlur = 0;
    this.triplanarSharpness = 10;
    this.height = 70;
    this.waterLevel = 0.5;
    // __constructor__@7736
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.water.$Water.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 106)[0] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "waterLevel", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[1] = {defaultValue: 70, hasSetter: false, meta: new dynobj@10325(), name: "height", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[2] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "triplanarSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "envBlur", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[4] = {defaultValue: 0.25, hasSetter: false, meta: new dynobj@10325(), name: "specularRoughness", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[5] = {defaultValue: 10526880, hasSetter: false, meta: new dynobj@10325(), name: "specularColor", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[6] = {defaultValue: 0.8, hasSetter: false, meta: new dynobj@10325(), name: "specularRoughness2", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[7] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "specularColor2", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "metalness", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "normalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[10] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "normalDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "waveNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flowMap", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flowIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flowTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveNormalScale", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveFarNormalScale", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[18] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "waveFarSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[19] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "waveDisplacementTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[20] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "waveFadeDeepness", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[21] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "foamProfile", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[22] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "foamSize", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[23] = {defaultValue: 2.5, hasSetter: false, meta: new dynobj@10325(), name: "foamDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[24] = {defaultValue: 0.05, hasSetter: false, meta: new dynobj@10325(), name: "foamSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[25] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "foamStartDuration", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[26] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "foamStartDelay", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[27] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "foamEndDuration", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[28] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "foamEndDelay", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[29] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "foamMicroNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[30] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "foamMicroNoiseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[31] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "foamMicroNoiseIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[32] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "foamMacroNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[33] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "foamMacroNoiseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[34] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "foamMacroNoiseIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[35] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "underWaterColor", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[36] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "underWaterDist", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[37] = {defaultValue: 0.3, hasSetter: false, meta: new dynobj@10325(), name: "underWaterMinOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[38] = {defaultValue: 0.3, hasSetter: false, meta: new dynobj@10325(), name: "underWaterScrollSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[39] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterDistoScale", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[40] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "underWaterDisto", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[41] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterDistoIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[42] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterExtinction", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[43] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "underWaterSkyMult", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[44] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "causticIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[45] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "causticTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[46] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "causticScale", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[47] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "causticScale2", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[48] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "causticSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[49] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "causticSpeed2", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[50] = {defaultValue: 300, hasSetter: false, meta: new dynobj@10325(), name: "causticRange", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[51] = {defaultValue: 0.01, hasSetter: false, meta: new dynobj@10325(), name: "chromaticAberration", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[52] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[53] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "colorNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[54] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "colorNoiseIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[55] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "colorNoiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[56] = {defaultValue: 500, hasSetter: false, meta: new dynobj@10325(), name: "waterDistanceOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[57] = {defaultValue: 500, hasSetter: false, meta: new dynobj@10325(), name: "waterDistanceColor", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[58] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "opacity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[59] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "waterMinOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[60] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "sssIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[61] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "sssThreshold", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[62] = {defaultValue: 1.33, hasSetter: false, meta: new dynobj@10325(), name: "refractionIndex", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[63] = {defaultValue: 25, hasSetter: false, meta: new dynobj@10325(), name: "distortionIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[64] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fresnelIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[65] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fresnelSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[66] = {defaultValue: 0.12, hasSetter: false, meta: new dynobj@10325(), name: "histogramSelectRange", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[67] = {defaultValue: 8, hasSetter: false, meta: new dynobj@10325(), name: "blur1Intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[68] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "blur1Radius", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[69] = {defaultValue: 6, hasSetter: false, meta: new dynobj@10325(), name: "blur2Intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[70] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "blur2Radius", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[71] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "shoreOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[72] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "trenchIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[73] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "flattenIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[74] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "colorAdd", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[75] = {defaultValue: 300, hasSetter: false, meta: new dynobj@10325(), name: "materialBlendDist", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[76] = {defaultValue: 0.3, hasSetter: false, meta: new dynobj@10325(), name: "heightMapFromFar", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[77] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[78] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftLacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[79] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[80] = {defaultValue: 180, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftFrequency", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[81] = {defaultValue: 1.1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftSpeedMult", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[82] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftOctaves", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[83] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftPersistence", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[84] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[85] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftMaxDepth", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[86] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "SPHERE", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[87] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "OCCLUSION", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[88] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "DEBUG_SPIDER", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 106)[89] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 106)[90] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 106)[91] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[92] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[93] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[94] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[95] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[96] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[97] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[98] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 106)[99] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 106)[100] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 106)[101] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 106)[102] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 106)[103] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 106)[104] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 106)[105] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.water.$Water.serializablePropsFields = <none>(alloc_array([missing expr], 106));
    }
    return prefab.planet.water.$Water.serializablePropsFields;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    return new prefab.planet.water.WaterObject@955(this, 50, parent3d);
  }

  function createTextureArray(): h3d.mat.TextureArray {
    // closure : <none>@40167
    var genPixels = (data: other) -> {
      var xScale = if (data.isVertical) {
        0;
      } else {
        1;
      };
      var yScale = 1 - xScale;
      // alloc@2929
      var pixels = alloc(data.resolution * xScale + yScale, xScale + data.resolution * yScale, [unknown enum variant]);
      var vec = new h3d.Vector4Impl@323(0, 0, 0, 1);
      while (data.resolution > 0) {
        var x = 0;
        x++;
      }
      return pixels;
    };
    var colorData = if (this.color != null) {
      // getGradientData@23894
      getGradientData(this.color);
    } else {
      null;
    };
    var opacityData = if (this.opacity != null) {
      // getGradientData@23894
      getGradientData(this.opacity);
    } else {
      null;
    };
    var foamData = if (this.foamProfile != null) {
      // getGradientData@23894
      getGradientData(this.foamProfile);
    } else {
      null;
    };
    var res = if (colorData != null) {
      colorData.resolution;
    } else {
      if (opacityData != null) {
        opacityData.resolution;
      } else {
        if (foamData != null) {
          foamData.resolution;
        } else {
          2;
        };
      };
    };
    var t = new h3d.mat.TextureArray@958(res, 1, 3, null, null);
    if (colorData != null) {
      var pixels = genPixels(colorData);
      t = new h3d.mat.TextureArray@958(pixels, 0, 0);
      // dispose@2916
      pixels.dispose();
    }
    // uploadPixels@2616
    t.uploadPixels(genPixels(colorData), 0, 0);
    if (opacityData != null) {
      // uploadPixels@2616
      t.uploadPixels(genPixels(opacityData), 0, 1);
    }
    if (foamData != null) {
      // uploadPixels@2616
      t.uploadPixels(genPixels(foamData), 0, 2);
    }
    return t;
  }

  function updateDepthShader(_: prefab.planet.water.WaterDepthShader) {
    s.distanceOpacity__ = this.waterDistanceOpacity;
    s.minOpacity__ = this.waterMinOpacity;
    s.distanceColor__ = this.waterDistanceColor;
    if (this.colorNoise == null) {
      // fromColor@2883
    } else {
      // load@11797
      // toTexture@11785
    }
    s.colorNoise__ = hxd.res.$Loader.currentInstance.load(this.colorNoise).toTexture();
    // set_wrap@2624
    s.colorNoiseScale__ = this.colorNoiseScale;
    s.colorNoiseIntensity__ = this.colorNoiseIntensity;
    // createTextureArray@8022
    s.gradients__ = this.createTextureArray();
    s.foamSize__ = this.foamSize;
    s.foamSpeed__ = this.foamSpeed;
    s.foamDistance__ = this.foamDistance;
    s.foamStartDelay__ = this.foamStartDelay;
    s.foamStartDuration__ = this.foamStartDuration;
    s.foamEndDelay__ = this.foamEndDelay;
    s.foamEndDuration__ = this.foamEndDuration;
    if (this.foamMicroNoise == null) {
      // fromColor@2883
    } else {
      // getTextureFromValue@31532
    }
    s.foamMicroNoise__ = getTextureFromValue(this.foamMicroNoise, [unknown enum variant]);
    s.foamMicroNoiseTiling__ = this.foamMicroNoiseTiling * 0.01;
    s.foamMicroNoiseIntensity__ = this.foamMicroNoiseIntensity;
    if (this.foamMacroNoise == null) {
      // fromColor@2883
    } else {
      // getTextureFromValue@31532
    }
    s.foamMacroNoise__ = getTextureFromValue(this.foamMacroNoise, [unknown enum variant]);
    s.foamMacroNoiseTiling__ = this.foamMacroNoiseTiling * 0.001;
    s.foamMacroNoiseIntensity__ = this.foamMacroNoiseIntensity;
  }

  function updateSurfaceShader(_: prefab.planet.water.WaterSurfaceShader) {
    s.distanceOpacity__ = this.waterDistanceOpacity;
    s.minOpacity__ = this.waterMinOpacity;
    s.sssIntensity__ = this.sssIntensity;
    s.sssThreshold__ = this.sssThreshold;
    s.refractionIndex__ = this.refractionIndex;
    s.distortionIntensity__ = this.distortionIntensity;
    s.fresnelIntensity__ = this.fresnelIntensity;
    s.fresnelSharpness__ = this.fresnelSharpness;
    s.specularRoughness__ = this.specularRoughness;
    s.specularColor__ = new h3d.VectorImpl@664(this.specularColor >> 16 && 255 * 0.00392156862745098, this.specularColor >> 8 && 255 * 0.00392156862745098, this.specularColor && 255 * 0.00392156862745098);
    s.specularRoughness2__ = this.specularRoughness2;
    s.specularColor2__ = new h3d.VectorImpl@664(this.specularColor2 >> 16 && 255 * 0.00392156862745098, this.specularColor2 >> 8 && 255 * 0.00392156862745098, this.specularColor2 && 255 * 0.00392156862745098);
    s.envBlur__ = this.envBlur;
    if (this.underWaterColor == null) {
      // fromColor@2883
    } else {
      // getTextureFromValue@31532
    }
    s.underWaterColor__ = getTextureFromValue(this.underWaterColor, [unknown enum variant]);
  }

  function updateShader(wo: prefab.planet.water.WaterBaseShader, _: prefab.planet.water.WaterObject) {
    s.waveHeight__ = this.height;
    s.triplanarSharpness__ = this.triplanarSharpness;
    s.waterHeight__ = this.waterLevel;
    s.waveFadeDeepness__ = this.waveFadeDeepness;
    if (this.waveNormal == null) {
      // fromColor@2883
    } else {
      // getTextureFromValue@31532
    }
    s.waveNormal__ = getTextureFromValue(this.waveNormal, [unknown enum variant]);
    s.waveNormalScale__ = this.waveNormalScale;
    s.waveFarNormalScale__ = this.waveFarNormalScale;
    s.waveSpeed__ = this.waveSpeed;
    s.waveFarSpeed__ = this.waveFarSpeed;
    if (this.flowMap == null) {
      // fromColor@2883
    } else {
      // getTextureFromValue@31532
    }
    s.flowMap__ = getTextureFromValue(this.flowMap, [unknown enum variant]);
    s.flowIntensity__ = this.flowIntensity;
    s.flowTiling__ = this.flowTiling;
    s.waveDisplacementTiling__ = this.waveDisplacementTiling;
    s.heightMapFromFar__ = this.heightMapFromFar;
  }

  function updatePlanetShader(_: prefab.planet.PlanetBaseVertexShader) {
    // set_waterErosion@7450
    s.heightFarTiling__ = s.heightCloseTiling__;
    // check@14
    var wo = if (prefab.planet.water.$WaterObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    if (wo != null) {
      if (wo.waterHeightMap != null) {
        s.heightMap__ = wo.waterHeightMap;
        s.waterHeightMapMask__ = wo.waterHeightMapMask;
      }
    }
  }

  function getWaterHeightMap(): h3d.mat.Texture {
    // check@14
    var wo = if (prefab.planet.water.$WaterObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    if (wo != null) {
      return wo.waterHeightMap;
    }
    return null;
  }

  function getWaterHeightMapMask(): h3d.mat.Texture {
    // check@14
    var wo = if (prefab.planet.water.$WaterObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    if (wo != null) {
      return wo.waterHeightMapMask;
    }
    return null;
  }

  function updateInstance(_: <none>) {
    // updateInstance@7728
    this.updateInstance(propName);
    this.waterErosion = {colorAdd: this.colorAdd, flattenIntensity: this.flattenIntensity, materialBlendDist: this.materialBlendDist, shoreOffset: this.shoreOffset, trenchIntensity: this.trenchIntensity, waterLevel: this.waterLevel};
    this.waterPreprocessSettings = {blur1Intensity: this.blur1Intensity, blur1Radius: this.blur1Radius, blur2Intensity: this.blur2Intensity, blur2Radius: this.blur2Radius, histogramSelectRange: this.histogramSelectRange};
    // check@14
    var wo = if (prefab.planet.water.$WaterObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    var po = wo.planetObject;
    if (po != null) {
    }
    wo.lodFactor = 3;
    var planetRadius = if (po != null) {
      po.radius;
    } else {
      64000;
    };
    // getLevel@7811
    // set_radius@7337
    // set_subdivision@7343
    if (po != null) {
      // getInfo@7796
      var texSize = po.heightMap.getInfo();
      [missing expr][0] = [unknown enum variant];
      [missing expr][1] = [unknown enum variant];
      [missing expr][2] = [unknown enum variant];
      [missing expr][3] = [unknown enum variant];
      // clear@2612
      wo.waterHeightMap.clear(0, null, null);
      // set_wrap@2624
      if (po.heightNearest) {
      }
      // set_filter@2623
      // toTexture@7802
      // run@18504
      run(po.heightMap.toTexture(), wo.waterHeightMap, null, null, null, null, null);
      // getScene@3918
      if (this.shared.root3d.getScene() != null) {
      }
      var ctx = $Game._inst.s3d.ctx;
      [missing expr][0] = [unknown enum variant];
      [missing expr][1] = [unknown enum variant];
      [missing expr][2] = [unknown enum variant];
      [missing expr][3] = [unknown enum variant];
      var tmp = new h3d.mat.Texture@340(texSize.width, texSize.height, [missing expr], [unknown enum variant]);
      tmp = new h3d.mat.Texture@340(0, null, null);
      // set_wrap@2624
      if (po.heightNearest) {
      }
      // set_filter@2623
      // run@18504
      run(wo.waterHeightMap, tmp, null, null, null, null, null);
      var blurPass = new h3d.pass.Blur@1219(null, null, null, null);
      blurPass = new h3d.pass.Blur@1219(this.blur1Radius);
      // set_gain@9330
      // set_quality@9329
      var i = 0;
      while (this.blur1Intensity > i) {
        i++;
        // apply@9335
        blurPass.apply(ctx, tmp, null);
      }
      [missing expr][0] = [unknown enum variant];
      [missing expr][1] = [unknown enum variant];
      [missing expr][2] = [unknown enum variant];
      [missing expr][3] = [unknown enum variant];
      var mask = new h3d.mat.Texture@340(texSize.width, texSize.height, [missing expr], [unknown enum variant]);
      mask = new h3d.mat.Texture@340(0, null, null);
      // set_wrap@2624
      if (po.heightNearest) {
      }
      // set_filter@2623
      // setName@2608
      mask.setName("WaterHeightMapMask");
      // getHeightScale@7740
      var heightScale = po.planetPrefab.getHeightScale();
      var waterLevel = this.waterErosion.waterLevel - this.waterErosion.shoreOffset / heightScale;
      var histogramSelectCS = new prefab.planet.water.HistogramSelectComputeShader@34628();
      histogramSelectCS.src__ = tmp;
      histogramSelectCS.dest__ = mask;
      histogramSelectCS.position__ = waterLevel;
      histogramSelectCS.range__ = this.histogramSelectRange;
      var x = if (1 > mask.width + 15 >> 4) {
        1;
      } else {
        mask.width + 15 >> 4;
      };
      var y = if (1 > mask.height + 15 >> 4) {
        1;
      } else {
        mask.height + 15 >> 4;
      };
      // computeDispatch@4037
      computeDispatch(ctx, histogramSelectCS, x, y, 1, null);
      // set_radius@9328
      // set_gain@9330
      // set_quality@9329
      i = 0;
      while (this.blur2Intensity > i) {
        i++;
        // apply@9335
        blurPass.apply(ctx, mask, null);
      }
      wo.waterHeightMapMask = mask;
    }
    // updateShader@8025
    this.updateShader(wo.waterDepthShader, wo);
    // updateDepthShader@8023
    this.updateDepthShader(wo.waterDepthShader);
    // updatePlanetShader@8026
    this.updatePlanetShader(wo.waterDepthShader);
    // updateShader@8025
    this.updateShader(wo.vertexWaterShader, wo);
    // updateSurfaceShader@8024
    this.updateSurfaceShader(wo.waterSurfaceShader);
    // updatePlanetShader@8026
    this.updatePlanetShader(wo.vertexWaterShader);
    if (po != null) {
      // updatePlanetShader@8026
      this.updatePlanetShader(po.planetShader);
      // updatePlanetShader@8026
      this.updatePlanetShader(po.depthOnlyPlanetShader);
      // updatePlanetShader@8026
      this.updatePlanetShader(po.vertexPlanetShader);
    }
  }

  function postMakeInstance() {
    // postMakeInstance@4772
    this.postMakeInstance();
    // check@14
    var wo = if (prefab.planet.water.$WaterObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    var po = wo.planetObject;
    if (po != null) {
      // getSpawnersShaders@7360
      var spawnersShaders = po.getSpawnersShaders();
      while (spawnersShaders.length > 0) {
        if (spawnersShaders.length <= 0) {
          var s = null;
        }
        s = spawnersShaders.array[0];
        0++;
        if (s != null) {
          // updatePlanetShader@8026
          this.updatePlanetShader(s);
        }
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@7729
    this.edit2(ctx);
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Shape");
    element = new hide.kit.Category@16470(element, null, "Geometry");
    element = new hide.kit.Slider@16839(element, "waterLevel");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    element.unit = "m";
    // set_label@24711
    element.fieldName = "waterLevel";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@40184
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.waterLevel = temp.0.get_value();
    };
    // closure : <none>@40185
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "heightMapFromFar", 0, 1);
    element = new hide.kit.Range@16892("Height Map From Far");
    element.fieldName = "heightMapFromFar";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40186
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightMapFromFar = temp.1.get_value();
    };
    // closure : <none>@40187
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "triplanarSharpness", 0, 4);
    element = new hide.kit.Range@16892("Triplanar Sharpness");
    element.fieldName = "triplanarSharpness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40188
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.triplanarSharpness = temp.1.get_value();
    };
    // closure : <none>@40189
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(element, null, "Erosion");
    element = new hide.kit.Slider@16839(element, "shoreOffset");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    element.unit = "m";
    // set_label@24711
    element.fieldName = "shoreOffset";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40190
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.shoreOffset = temp.1.get_value();
    };
    // closure : <none>@40191
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "trenchIntensity", 0, 5000);
    element = new hide.kit.Range@16892("Trench Intensity");
    element.fieldName = "trenchIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40192
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.trenchIntensity = temp.1.get_value();
    };
    // closure : <none>@40193
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "flattenIntensity", 0, 5000);
    element = new hide.kit.Range@16892("Flatten Intensity");
    element.fieldName = "flattenIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40194
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flattenIntensity = temp.1.get_value();
    };
    // closure : <none>@40195
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "materialBlendDist", 0, 1000);
    element = new hide.kit.Range@16892("Material Blend Dist");
    element.fieldName = "materialBlendDist";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40196
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.materialBlendDist = temp.1.get_value();
    };
    // closure : <none>@40197
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "colorAdd");
    // set_label@24711
    element.fieldName = "colorAdd";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40198
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.colorAdd = temp.1.get_value();
    };
    // closure : <none>@40199
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(element, null, "HeightMap Preprocess");
    element = new hide.kit.Range@16892(element, "histogramSelectRange", 0, 1);
    element = new hide.kit.Range@16892("Histogram Select Range");
    element.fieldName = "histogramSelectRange";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40200
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.histogramSelectRange = temp.1.get_value();
    };
    // closure : <none>@40201
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blur1Intensity", 0, 15);
    element = new hide.kit.Range@16892("Blur 1Intensity");
    element.int = true;
    element.fieldName = "blur1Intensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40202
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blur1Intensity = temp.1.get_value();
    };
    // closure : <none>@40203
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blur1Radius", 0, 10);
    element = new hide.kit.Range@16892("Blur 1Radius");
    element.int = true;
    element.fieldName = "blur1Radius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40204
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blur1Radius = temp.1.get_value();
    };
    // closure : <none>@40205
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blur2Intensity", 0, 15);
    element = new hide.kit.Range@16892("Blur 2Intensity");
    element.int = true;
    element.fieldName = "blur2Intensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40206
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blur2Intensity = temp.1.get_value();
    };
    // closure : <none>@40207
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blur2Radius", 0, 10);
    element = new hide.kit.Range@16892("Blur 2Radius");
    element.int = true;
    element.fieldName = "blur2Radius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40208
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blur2Radius = temp.1.get_value();
    };
    // closure : <none>@40209
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Material");
    element = new hide.kit.Category@16470(element, null, "Color");
    element = new hide.kit.Texture@24885(element, "color");
    // set_label@24711
    element.fieldName = "color";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40210
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.color = temp.1.get_value();
    };
    // closure : <none>@40211
    element.getFieldValue = this.<none>;
    element = new hide.kit.File@16481(element, "colorNoise");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "colorNoise";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40212
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.colorNoise = temp.1.get_value();
    };
    // closure : <none>@40213
    element.getFieldValue = this.<none>;
    element = new hide.kit.Slider@16839(element, "colorNoiseScale");
    // set_label@24711
    element.fieldName = "colorNoiseScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40214
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.colorNoiseScale = temp.1.get_value();
    };
    // closure : <none>@40215
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "colorNoiseIntensity", 0, 1);
    element = new hide.kit.Range@16892("Color Noise Intensity");
    element.fieldName = "colorNoiseIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40216
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.colorNoiseIntensity = temp.1.get_value();
    };
    // closure : <none>@40217
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "waterDistanceColor", 0, 1000);
    element = new hide.kit.Range@16892("Distance color [m]");
    element.fieldName = "waterDistanceColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40218
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waterDistanceColor = temp.1.get_value();
    };
    // closure : <none>@40219
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(element, null, "Transparency");
    element = new hide.kit.Texture@24885(element, "opacity");
    // set_label@24711
    element.fieldName = "opacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40220
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.opacity = temp.1.get_value();
    };
    // closure : <none>@40221
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "waterDistanceOpacity", 0, 1000);
    element = new hide.kit.Range@16892("Distance opacity [m]");
    element.fieldName = "waterDistanceOpacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40222
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waterDistanceOpacity = temp.1.get_value();
    };
    // closure : <none>@40223
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "waterMinOpacity", 0, 1);
    element = new hide.kit.Range@16892("Min opacity");
    element.fieldName = "waterMinOpacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40224
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waterMinOpacity = temp.1.get_value();
    };
    // closure : <none>@40225
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "distortionIntensity", 0, 1);
    element = new hide.kit.Range@16892("Distortion Intensity");
    element.fieldName = "distortionIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40226
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.distortionIntensity = temp.1.get_value();
    };
    // closure : <none>@40227
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "refractionIndex", 0, 2);
    element = new hide.kit.Range@16892("Refraction Index");
    element.fieldName = "refractionIndex";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40228
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.refractionIndex = temp.1.get_value();
    };
    // closure : <none>@40229
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "fresnelIntensity", 0, 1);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "fresnelIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40230
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fresnelIntensity = temp.1.get_value();
    };
    // closure : <none>@40231
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "fresnelSharpness", 0, 4);
    element = new hide.kit.Range@16892("Sharpness");
    element.fieldName = "fresnelSharpness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40232
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fresnelSharpness = temp.1.get_value();
    };
    // closure : <none>@40233
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(element, null, "Shading");
    element = new hide.kit.Range@16892(element, "envBlur", 0, 10);
    element = new hide.kit.Range@16892("Env Blur");
    element.fieldName = "envBlur";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40234
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.envBlur = temp.1.get_value();
    };
    // closure : <none>@40235
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "specularRoughness", 0, 1);
    element = new hide.kit.Range@16892("Specular Roughness");
    element.fieldName = "specularRoughness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40236
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.specularRoughness = temp.1.get_value();
    };
    // closure : <none>@40237
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "specularColor");
    // set_label@24711
    element.fieldName = "specularColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40238
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.specularColor = temp.1.get_value();
    };
    // closure : <none>@40239
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "specularRoughness2", 0, 1);
    element = new hide.kit.Range@16892("Specular Roughness 2");
    element.fieldName = "specularRoughness2";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40240
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.specularRoughness2 = temp.1.get_value();
    };
    // closure : <none>@40241
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "specularColor2");
    // set_label@24711
    element.fieldName = "specularColor2";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40242
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.specularColor2 = temp.1.get_value();
    };
    // closure : <none>@40243
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "sssIntensity", 0, 1);
    element = new hide.kit.Range@16892("Sss Intensity");
    element.fieldName = "sssIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40244
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sssIntensity = temp.1.get_value();
    };
    // closure : <none>@40245
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "sssThreshold", 0, 1);
    element = new hide.kit.Range@16892("Sss Threshold");
    element.fieldName = "sssThreshold";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40246
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sssThreshold = temp.1.get_value();
    };
    // closure : <none>@40247
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Waves");
    element = new hide.kit.File@16481(element, "flowMap");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "flowMap";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40248
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flowMap = temp.1.get_value();
    };
    // closure : <none>@40249
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "flowIntensity", 0, 0.4);
    element = new hide.kit.Range@16892("Flow map Intensity");
    element.fieldName = "flowIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40250
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flowIntensity = temp.1.get_value();
    };
    // closure : <none>@40251
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "flowTiling", 1, 50);
    element = new hide.kit.Range@16892("Flow map Tiling");
    element.fieldName = "flowTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40252
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.flowTiling = temp.1.get_value();
    };
    // closure : <none>@40253
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "waveNormal");
    element.type = "texture";
    // set_label@24711
    element.fieldName = "waveNormal";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40254
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waveNormal = temp.1.get_value();
    };
    // closure : <none>@40255
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "waveNormalScale", 1, 100);
    element = new hide.kit.Range@16892("Wave Normal Scale");
    element.fieldName = "waveNormalScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40256
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waveNormalScale = temp.1.get_value();
    };
    // closure : <none>@40257
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "waveFarNormalScale", 1, 100);
    element = new hide.kit.Range@16892("Wave Far Normal Scale");
    element.fieldName = "waveFarNormalScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40258
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waveFarNormalScale = temp.1.get_value();
    };
    // closure : <none>@40259
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "waveSpeed", 1, 100);
    element = new hide.kit.Range@16892("Wave Speed");
    element.fieldName = "waveSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40260
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waveSpeed = temp.1.get_value();
    };
    // closure : <none>@40261
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "waveFarSpeed", 1, 100);
    element = new hide.kit.Range@16892("Wave Far Speed");
    element.fieldName = "waveFarSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40262
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waveFarSpeed = temp.1.get_value();
    };
    // closure : <none>@40263
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "height", 0, 100);
    element = new hide.kit.Range@16892("Height");
    element.fieldName = "height";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40264
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.height = temp.1.get_value();
    };
    // closure : <none>@40265
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "waveDisplacementTiling", 0, 100);
    element = new hide.kit.Range@16892("Wave Displacement Tiling");
    element.fieldName = "waveDisplacementTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40266
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waveDisplacementTiling = temp.1.get_value();
    };
    // closure : <none>@40267
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "normalStrength", 0, 2);
    element = new hide.kit.Range@16892("Normal Strength");
    element.fieldName = "normalStrength";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40268
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.normalStrength = temp.1.get_value();
    };
    // closure : <none>@40269
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "normalDistance", 0, 10000);
    element = new hide.kit.Range@16892("Normal Distance");
    element.fieldName = "normalDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40270
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.normalDistance = temp.1.get_value();
    };
    // closure : <none>@40271
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "waveFadeDeepness", 0, 1000);
    element = new hide.kit.Range@16892("Fade deepness");
    element.fieldName = "waveFadeDeepness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40272
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.waveFadeDeepness = temp.1.get_value();
    };
    // closure : <none>@40273
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Foam");
    element = new hide.kit.Range@16892(element, "foamSpeed", 0, 1);
    element = new hide.kit.Range@16892("Speed");
    element.fieldName = "foamSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40274
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamSpeed = temp.1.get_value();
    };
    // closure : <none>@40275
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "foamDistance", 0, 100);
    element = new hide.kit.Range@16892("Distance");
    element.fieldName = "foamDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40276
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamDistance = temp.1.get_value();
    };
    // closure : <none>@40277
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "foamStartDelay", 0, 1);
    element = new hide.kit.Range@16892("Start Delay");
    element.fieldName = "foamStartDelay";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40278
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamStartDelay = temp.1.get_value();
    };
    // closure : <none>@40279
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "foamStartDuration", 0, 1);
    element = new hide.kit.Range@16892("Start Duration");
    element.fieldName = "foamStartDuration";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40280
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamStartDuration = temp.1.get_value();
    };
    // closure : <none>@40281
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "foamEndDelay", -1, 0);
    element = new hide.kit.Range@16892("End Delay");
    element.fieldName = "foamEndDelay";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40282
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamEndDelay = temp.1.get_value();
    };
    // closure : <none>@40283
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "foamEndDuration", 0, 1);
    element = new hide.kit.Range@16892("End Duration");
    element.fieldName = "foamEndDuration";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40284
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamEndDuration = temp.1.get_value();
    };
    // closure : <none>@40285
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Texture@24885(element, "foamProfile");
    // set_label@24711
    element.fieldName = "foamProfile";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40286
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamProfile = temp.1.get_value();
    };
    // closure : <none>@40287
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "foamSize", 0, 1);
    element = new hide.kit.Range@16892("Size");
    element.fieldName = "foamSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40288
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamSize = temp.1.get_value();
    };
    // closure : <none>@40289
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "foamMicroNoise");
    // set_label@24711
    element.type = "texture";
    element.fieldName = "foamMicroNoise";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40290
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamMicroNoise = temp.1.get_value();
    };
    // closure : <none>@40291
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "foamMicroNoiseTiling", 1, 10);
    element = new hide.kit.Range@16892("Micro Noise Tiling");
    element.fieldName = "foamMicroNoiseTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40292
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamMicroNoiseTiling = temp.1.get_value();
    };
    // closure : <none>@40293
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "foamMicroNoiseIntensity", 0, 1);
    element = new hide.kit.Range@16892("Micro Noise Intensity");
    element.fieldName = "foamMicroNoiseIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40294
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamMicroNoiseIntensity = temp.1.get_value();
    };
    // closure : <none>@40295
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "foamMacroNoise");
    // set_label@24711
    element.type = "texture";
    element.fieldName = "foamMacroNoise";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40296
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamMacroNoise = temp.1.get_value();
    };
    // closure : <none>@40297
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "foamMacroNoiseTiling", 0, 5);
    element = new hide.kit.Range@16892("Macro Noise Tiling");
    element.fieldName = "foamMacroNoiseTiling";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40298
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamMacroNoiseTiling = temp.1.get_value();
    };
    // closure : <none>@40299
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "foamMacroNoiseIntensity", 0, 1);
    element = new hide.kit.Range@16892("Macro Noise Intensity");
    element.fieldName = "foamMacroNoiseIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40300
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.foamMacroNoiseIntensity = temp.1.get_value();
    };
    // closure : <none>@40301
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Underwater");
    element = new hide.kit.Category@16470(element, null, "Fog");
    element = new hide.kit.Texture@24885(element, "underWaterColor");
    // set_label@24711
    element.fieldName = "underWaterColor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40302
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterColor = temp.1.get_value();
    };
    // closure : <none>@40303
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "underWaterMinOpacity", 0, 1);
    element = new hide.kit.Range@16892("Min opacity");
    element.fieldName = "underWaterMinOpacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40304
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterMinOpacity = temp.1.get_value();
    };
    // closure : <none>@40305
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterDist", 0, 10000);
    element = new hide.kit.Range@16892("End distance");
    element.fieldName = "underWaterDist";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40306
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterDist = temp.1.get_value();
    };
    // closure : <none>@40307
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "underWaterDisto");
    // set_label@24711
    element.type = "texture";
    element.fieldName = "underWaterDisto";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40308
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterDisto = temp.1.get_value();
    };
    // closure : <none>@40309
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "underWaterDistoIntensity", 0, 1);
    element = new hide.kit.Range@16892("Disto intensity");
    element.fieldName = "underWaterDistoIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40310
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterDistoIntensity = temp.1.get_value();
    };
    // closure : <none>@40311
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterScrollSpeed", 0, 1);
    element = new hide.kit.Range@16892("Disto scroll speed");
    element.fieldName = "underWaterScrollSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40312
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterScrollSpeed = temp.1.get_value();
    };
    // closure : <none>@40313
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterDistoScale", 0, 1);
    element = new hide.kit.Range@16892("Disto scale");
    element.fieldName = "underWaterDistoScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40314
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterDistoScale = temp.1.get_value();
    };
    // closure : <none>@40315
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "underWaterExtinction");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "underWaterExtinction";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40316
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterExtinction = temp.1.get_value();
    };
    // closure : <none>@40317
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterSkyMult", 0, 100);
    element = new hide.kit.Range@16892("Sky mult");
    element.fieldName = "underWaterSkyMult";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40318
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterSkyMult = temp.1.get_value();
    };
    // closure : <none>@40319
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(element, null, "Shafts");
    element = new hide.kit.Range@16892(element, "underWaterShaftIntensity", 0, 1);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "underWaterShaftIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40320
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterShaftIntensity = temp.1.get_value();
    };
    // closure : <none>@40321
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterShaftOctaves", 1, 10);
    element = new hide.kit.Range@16892("Octaves");
    element.int = true;
    element.fieldName = "underWaterShaftOctaves";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40322
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterShaftOctaves = temp.1.get_value();
    };
    // closure : <none>@40323
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterShaftDistance", 0, 500);
    element = new hide.kit.Range@16892("Distance");
    element.fieldName = "underWaterShaftDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40324
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterShaftDistance = temp.1.get_value();
    };
    // closure : <none>@40325
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterShaftFrequency", 0, 3);
    element = new hide.kit.Range@16892("Frequency");
    element.fieldName = "underWaterShaftFrequency";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40326
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterShaftFrequency = temp.1.get_value();
    };
    // closure : <none>@40327
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterShaftLacunarity", 1, 2);
    element = new hide.kit.Range@16892("Lacunarity");
    element.fieldName = "underWaterShaftLacunarity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40328
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterShaftLacunarity = temp.1.get_value();
    };
    // closure : <none>@40329
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterShaftPersistence", 0, 1);
    element = new hide.kit.Range@16892("Persistence");
    element.fieldName = "underWaterShaftPersistence";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40330
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterShaftPersistence = temp.1.get_value();
    };
    // closure : <none>@40331
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterShaftSpeed", 0, 1);
    element = new hide.kit.Range@16892("Speed");
    element.fieldName = "underWaterShaftSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40332
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterShaftSpeed = temp.1.get_value();
    };
    // closure : <none>@40333
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterShaftSpeedMult", 1, 2);
    element = new hide.kit.Range@16892("Frequency mult");
    element.fieldName = "underWaterShaftSpeedMult";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40334
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterShaftSpeedMult = temp.1.get_value();
    };
    // closure : <none>@40335
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "underWaterShaftMaxDepth", 1, 2);
    element = new hide.kit.Range@16892("Max depth");
    element.fieldName = "underWaterShaftMaxDepth";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40336
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.underWaterShaftMaxDepth = temp.1.get_value();
    };
    // closure : <none>@40337
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(element, null, "Caustics");
    element = new hide.kit.Range@16892(element, "causticIntensity", 0, 3);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "causticIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40338
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.causticIntensity = temp.1.get_value();
    };
    // closure : <none>@40339
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "chromaticAberration", 0, 1);
    element = new hide.kit.Range@16892("Chromatic Aberration");
    element.fieldName = "chromaticAberration";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40340
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.chromaticAberration = temp.1.get_value();
    };
    // closure : <none>@40341
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.File@16481(element, "causticTexture");
    // set_label@24711
    element.type = "texture";
    element.fieldName = "causticTexture";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40342
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.causticTexture = temp.1.get_value();
    };
    // closure : <none>@40343
    element.getFieldValue = this.<none>;
    element = new hide.kit.Slider@16839(element, "causticScale");
    // set_label@24711
    element.fieldName = "causticScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40344
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.causticScale = temp.1.get_value();
    };
    // closure : <none>@40345
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "causticSpeed");
    // set_label@24711
    element.fieldName = "causticSpeed";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40346
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.causticSpeed = temp.1.get_value();
    };
    // closure : <none>@40347
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "causticScale2");
    // set_label@24711
    element.fieldName = "causticScale2";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40348
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.causticScale2 = temp.1.get_value();
    };
    // closure : <none>@40349
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "causticSpeed2");
    // set_label@24711
    element.fieldName = "causticSpeed2";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40350
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.causticSpeed2 = temp.1.get_value();
    };
    // closure : <none>@40351
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "causticRange");
    // set_label@24711
    element.fieldName = "causticRange";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@40352
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.causticRange = temp.1.get_value();
    };
    // closure : <none>@40353
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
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
    if (obj["waterLevel"] != null) {
    }
    this.waterLevel = 0.5;
    if (obj["height"] != null) {
    }
    this.height = 70;
    if (obj["triplanarSharpness"] != null) {
    }
    this.triplanarSharpness = 10;
    if (obj["envBlur"] != null) {
    }
    this.envBlur = 0;
    if (obj["specularRoughness"] != null) {
    }
    this.specularRoughness = 0.25;
    if (obj["specularColor"] != null) {
    }
    this.specularColor = 10526880;
    if (obj["specularRoughness2"] != null) {
    }
    this.specularRoughness2 = 0.8;
    if (obj["specularColor2"] != null) {
    }
    this.specularColor2 = 16777215;
    if (obj["metalness"] != null) {
    }
    this.metalness = 0;
    if (obj["normalStrength"] != null) {
    }
    this.normalStrength = 1;
    if (obj["normalDistance"] != null) {
    }
    this.normalDistance = 1000;
    this.waveNormal = obj["waveNormal"];
    this.flowMap = obj["flowMap"];
    if (obj["flowIntensity"] != null) {
    }
    this.flowIntensity = 0;
    if (obj["flowTiling"] != null) {
    }
    this.flowTiling = 0;
    if (obj["waveNormalScale"] != null) {
    }
    this.waveNormalScale = 1;
    if (obj["waveFarNormalScale"] != null) {
    }
    this.waveFarNormalScale = 1;
    if (obj["waveSpeed"] != null) {
    }
    this.waveSpeed = 1;
    if (obj["waveFarSpeed"] != null) {
    }
    this.waveFarSpeed = 0.1;
    if (obj["waveDisplacementTiling"] != null) {
    }
    this.waveDisplacementTiling = 10;
    if (obj["waveFadeDeepness"] != null) {
    }
    this.waveFadeDeepness = 1000;
    this.foamProfile = obj["foamProfile"];
    if (obj["foamSize"] != null) {
    }
    this.foamSize = 0.1;
    if (obj["foamDistance"] != null) {
    }
    this.foamDistance = 2.5;
    if (obj["foamSpeed"] != null) {
    }
    this.foamSpeed = 0.05;
    if (obj["foamStartDuration"] != null) {
    }
    this.foamStartDuration = 0.1;
    if (obj["foamStartDelay"] != null) {
    }
    this.foamStartDelay = 0.1;
    if (obj["foamEndDuration"] != null) {
    }
    this.foamEndDuration = 0.1;
    if (obj["foamEndDelay"] != null) {
    }
    this.foamEndDelay = 0.1;
    this.foamMicroNoise = obj["foamMicroNoise"];
    if (obj["foamMicroNoiseTiling"] != null) {
    }
    this.foamMicroNoiseTiling = 2;
    if (obj["foamMicroNoiseIntensity"] != null) {
    }
    this.foamMicroNoiseIntensity = 0.5;
    this.foamMacroNoise = obj["foamMacroNoise"];
    if (obj["foamMacroNoiseTiling"] != null) {
    }
    this.foamMacroNoiseTiling = 1;
    if (obj["foamMacroNoiseIntensity"] != null) {
    }
    this.foamMacroNoiseIntensity = 0.5;
    this.underWaterColor = obj["underWaterColor"];
    if (obj["underWaterDist"] != null) {
    }
    this.underWaterDist = 1000;
    if (obj["underWaterMinOpacity"] != null) {
    }
    this.underWaterMinOpacity = 0.3;
    if (obj["underWaterScrollSpeed"] != null) {
    }
    this.underWaterScrollSpeed = 0.3;
    if (obj["underWaterDistoScale"] != null) {
    }
    this.underWaterDistoScale = 1;
    this.underWaterDisto = obj["underWaterDisto"];
    if (obj["underWaterDistoIntensity"] != null) {
    }
    this.underWaterDistoIntensity = 0.1;
    if (obj["underWaterExtinction"] != null) {
    }
    this.underWaterExtinction = 1;
    if (obj["underWaterSkyMult"] != null) {
    }
    this.underWaterSkyMult = 30;
    if (obj["causticIntensity"] != null) {
    }
    this.causticIntensity = 1;
    this.causticTexture = obj["causticTexture"];
    if (obj["causticScale"] != null) {
    }
    this.causticScale = 1;
    if (obj["causticScale2"] != null) {
    }
    this.causticScale2 = 2;
    if (obj["causticSpeed"] != null) {
    }
    this.causticSpeed = 0.1;
    if (obj["causticSpeed2"] != null) {
    }
    this.causticSpeed2 = 0.2;
    if (obj["causticRange"] != null) {
    }
    this.causticRange = 300;
    if (obj["chromaticAberration"] != null) {
    }
    this.chromaticAberration = 0.01;
    this.color = obj["color"];
    this.colorNoise = obj["colorNoise"];
    if (obj["colorNoiseIntensity"] != null) {
    }
    this.colorNoiseIntensity = 0.2;
    if (obj["colorNoiseScale"] != null) {
    }
    this.colorNoiseScale = 100;
    if (obj["waterDistanceOpacity"] != null) {
    }
    this.waterDistanceOpacity = 500;
    if (obj["waterDistanceColor"] != null) {
    }
    this.waterDistanceColor = 500;
    this.opacity = obj["opacity"];
    if (obj["waterMinOpacity"] != null) {
    }
    this.waterMinOpacity = 0.1;
    if (obj["sssIntensity"] != null) {
    }
    this.sssIntensity = 1;
    if (obj["sssThreshold"] != null) {
    }
    this.sssThreshold = 0;
    if (obj["refractionIndex"] != null) {
    }
    this.refractionIndex = 1.33;
    if (obj["distortionIntensity"] != null) {
    }
    this.distortionIntensity = 25;
    if (obj["fresnelIntensity"] != null) {
    }
    this.fresnelIntensity = 1;
    if (obj["fresnelSharpness"] != null) {
    }
    this.fresnelSharpness = 1;
    if (obj["histogramSelectRange"] != null) {
    }
    this.histogramSelectRange = 0.12;
    if (obj["blur1Intensity"] != null) {
    }
    this.blur1Intensity = 8;
    if (obj["blur1Radius"] != null) {
    }
    this.blur1Radius = 4;
    if (obj["blur2Intensity"] != null) {
    }
    this.blur2Intensity = 6;
    if (obj["blur2Radius"] != null) {
    }
    this.blur2Radius = 4;
    if (obj["shoreOffset"] != null) {
    }
    this.shoreOffset = 1;
    if (obj["trenchIntensity"] != null) {
    }
    this.trenchIntensity = 1;
    if (obj["flattenIntensity"] != null) {
    }
    this.flattenIntensity = 1;
    if (obj["colorAdd"] != null) {
    }
    this.colorAdd = 0;
    if (obj["materialBlendDist"] != null) {
    }
    this.materialBlendDist = 300;
    if (obj["heightMapFromFar"] != null) {
    }
    this.heightMapFromFar = 0.3;
    if (obj["underWaterShaftIntensity"] != null) {
    }
    this.underWaterShaftIntensity = 1;
    if (obj["underWaterShaftLacunarity"] != null) {
    }
    this.underWaterShaftLacunarity = 2;
    if (obj["underWaterShaftSpeed"] != null) {
    }
    this.underWaterShaftSpeed = 1;
    if (obj["underWaterShaftFrequency"] != null) {
    }
    this.underWaterShaftFrequency = 180;
    if (obj["underWaterShaftSpeedMult"] != null) {
    }
    this.underWaterShaftSpeedMult = 1.1;
    if (obj["underWaterShaftOctaves"] != null) {
    }
    this.underWaterShaftOctaves = 3;
    if (obj["underWaterShaftPersistence"] != null) {
    }
    this.underWaterShaftPersistence = 0.5;
    if (obj["underWaterShaftDistance"] != null) {
    }
    this.underWaterShaftDistance = 200;
    if (obj["underWaterShaftMaxDepth"] != null) {
    }
    this.underWaterShaftMaxDepth = 2000;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@7732
    this.copyFromOther(obj);
    obj = obj;
    this.waterLevel = obj.waterLevel;
    this.height = obj.height;
    this.triplanarSharpness = obj.triplanarSharpness;
    this.envBlur = obj.envBlur;
    this.specularRoughness = obj.specularRoughness;
    this.specularColor = obj.specularColor;
    this.specularRoughness2 = obj.specularRoughness2;
    this.specularColor2 = obj.specularColor2;
    this.metalness = obj.metalness;
    this.normalStrength = obj.normalStrength;
    this.normalDistance = obj.normalDistance;
    this.waveNormal = obj.waveNormal;
    this.flowMap = obj.flowMap;
    this.flowIntensity = obj.flowIntensity;
    this.flowTiling = obj.flowTiling;
    this.waveNormalScale = obj.waveNormalScale;
    this.waveFarNormalScale = obj.waveFarNormalScale;
    this.waveSpeed = obj.waveSpeed;
    this.waveFarSpeed = obj.waveFarSpeed;
    this.waveDisplacementTiling = obj.waveDisplacementTiling;
    this.waveFadeDeepness = obj.waveFadeDeepness;
    this.foamProfile = obj.foamProfile;
    this.foamSize = obj.foamSize;
    this.foamDistance = obj.foamDistance;
    this.foamSpeed = obj.foamSpeed;
    this.foamStartDuration = obj.foamStartDuration;
    this.foamStartDelay = obj.foamStartDelay;
    this.foamEndDuration = obj.foamEndDuration;
    this.foamEndDelay = obj.foamEndDelay;
    this.foamMicroNoise = obj.foamMicroNoise;
    this.foamMicroNoiseTiling = obj.foamMicroNoiseTiling;
    this.foamMicroNoiseIntensity = obj.foamMicroNoiseIntensity;
    this.foamMacroNoise = obj.foamMacroNoise;
    this.foamMacroNoiseTiling = obj.foamMacroNoiseTiling;
    this.foamMacroNoiseIntensity = obj.foamMacroNoiseIntensity;
    this.underWaterColor = obj.underWaterColor;
    this.underWaterDist = obj.underWaterDist;
    this.underWaterMinOpacity = obj.underWaterMinOpacity;
    this.underWaterScrollSpeed = obj.underWaterScrollSpeed;
    this.underWaterDistoScale = obj.underWaterDistoScale;
    this.underWaterDisto = obj.underWaterDisto;
    this.underWaterDistoIntensity = obj.underWaterDistoIntensity;
    this.underWaterExtinction = obj.underWaterExtinction;
    this.underWaterSkyMult = obj.underWaterSkyMult;
    this.causticIntensity = obj.causticIntensity;
    this.causticTexture = obj.causticTexture;
    this.causticScale = obj.causticScale;
    this.causticScale2 = obj.causticScale2;
    this.causticSpeed = obj.causticSpeed;
    this.causticSpeed2 = obj.causticSpeed2;
    this.causticRange = obj.causticRange;
    this.chromaticAberration = obj.chromaticAberration;
    this.color = obj.color;
    this.colorNoise = obj.colorNoise;
    this.colorNoiseIntensity = obj.colorNoiseIntensity;
    this.colorNoiseScale = obj.colorNoiseScale;
    this.waterDistanceOpacity = obj.waterDistanceOpacity;
    this.waterDistanceColor = obj.waterDistanceColor;
    this.opacity = obj.opacity;
    this.waterMinOpacity = obj.waterMinOpacity;
    this.sssIntensity = obj.sssIntensity;
    this.sssThreshold = obj.sssThreshold;
    this.refractionIndex = obj.refractionIndex;
    this.distortionIntensity = obj.distortionIntensity;
    this.fresnelIntensity = obj.fresnelIntensity;
    this.fresnelSharpness = obj.fresnelSharpness;
    this.histogramSelectRange = obj.histogramSelectRange;
    this.blur1Intensity = obj.blur1Intensity;
    this.blur1Radius = obj.blur1Radius;
    this.blur2Intensity = obj.blur2Intensity;
    this.blur2Radius = obj.blur2Radius;
    this.shoreOffset = obj.shoreOffset;
    this.trenchIntensity = obj.trenchIntensity;
    this.flattenIntensity = obj.flattenIntensity;
    this.colorAdd = obj.colorAdd;
    this.materialBlendDist = obj.materialBlendDist;
    this.heightMapFromFar = obj.heightMapFromFar;
    this.underWaterShaftIntensity = obj.underWaterShaftIntensity;
    this.underWaterShaftLacunarity = obj.underWaterShaftLacunarity;
    this.underWaterShaftSpeed = obj.underWaterShaftSpeed;
    this.underWaterShaftFrequency = obj.underWaterShaftFrequency;
    this.underWaterShaftSpeedMult = obj.underWaterShaftSpeedMult;
    this.underWaterShaftOctaves = obj.underWaterShaftOctaves;
    this.underWaterShaftPersistence = obj.underWaterShaftPersistence;
    this.underWaterShaftDistance = obj.underWaterShaftDistance;
    this.underWaterShaftMaxDepth = obj.underWaterShaftMaxDepth;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@7733
    obj = this.copyToDynamic(obj);
    if (this.waterLevel != 0.5) {
      obj["waterLevel"] = this.waterLevel;
    }
    if (this.height != 70) {
      obj["height"] = this.height;
    }
    if (this.triplanarSharpness != 10) {
      obj["triplanarSharpness"] = this.triplanarSharpness;
    }
    if (this.envBlur != 0) {
      obj["envBlur"] = this.envBlur;
    }
    if (this.specularRoughness != 0.25) {
      obj["specularRoughness"] = this.specularRoughness;
    }
    if (this.specularColor != 10526880) {
      obj["specularColor"] = this.specularColor;
    }
    if (this.specularRoughness2 != 0.8) {
      obj["specularRoughness2"] = this.specularRoughness2;
    }
    if (this.specularColor2 != 16777215) {
      obj["specularColor2"] = this.specularColor2;
    }
    if (this.metalness != 0) {
      obj["metalness"] = this.metalness;
    }
    if (this.normalStrength != 1) {
      obj["normalStrength"] = this.normalStrength;
    }
    if (this.normalDistance != 1000) {
      obj["normalDistance"] = this.normalDistance;
    }
    if (this.waveNormal != null) {
      obj["waveNormal"] = this.waveNormal;
    }
    if (this.flowMap != null) {
      obj["flowMap"] = this.flowMap;
    }
    if (this.flowIntensity != 0) {
      obj["flowIntensity"] = this.flowIntensity;
    }
    if (this.flowTiling != 0) {
      obj["flowTiling"] = this.flowTiling;
    }
    if (this.waveNormalScale != 1) {
      obj["waveNormalScale"] = this.waveNormalScale;
    }
    if (this.waveFarNormalScale != 1) {
      obj["waveFarNormalScale"] = this.waveFarNormalScale;
    }
    if (this.waveSpeed != 1) {
      obj["waveSpeed"] = this.waveSpeed;
    }
    if (this.waveFarSpeed != 0.1) {
      obj["waveFarSpeed"] = this.waveFarSpeed;
    }
    if (this.waveDisplacementTiling != 10) {
      obj["waveDisplacementTiling"] = this.waveDisplacementTiling;
    }
    if (this.waveFadeDeepness != 1000) {
      obj["waveFadeDeepness"] = this.waveFadeDeepness;
    }
    if (this.foamProfile != null) {
      obj["foamProfile"] = this.foamProfile;
    }
    if (this.foamSize != 0.1) {
      obj["foamSize"] = this.foamSize;
    }
    if (this.foamDistance != 2.5) {
      obj["foamDistance"] = this.foamDistance;
    }
    if (this.foamSpeed != 0.05) {
      obj["foamSpeed"] = this.foamSpeed;
    }
    if (this.foamStartDuration != 0.1) {
      obj["foamStartDuration"] = this.foamStartDuration;
    }
    if (this.foamStartDelay != 0.1) {
      obj["foamStartDelay"] = this.foamStartDelay;
    }
    if (this.foamEndDuration != 0.1) {
      obj["foamEndDuration"] = this.foamEndDuration;
    }
    if (this.foamEndDelay != 0.1) {
      obj["foamEndDelay"] = this.foamEndDelay;
    }
    if (this.foamMicroNoise != null) {
      obj["foamMicroNoise"] = this.foamMicroNoise;
    }
    if (this.foamMicroNoiseTiling != 2) {
      obj["foamMicroNoiseTiling"] = this.foamMicroNoiseTiling;
    }
    if (this.foamMicroNoiseIntensity != 0.5) {
      obj["foamMicroNoiseIntensity"] = this.foamMicroNoiseIntensity;
    }
    if (this.foamMacroNoise != null) {
      obj["foamMacroNoise"] = this.foamMacroNoise;
    }
    if (this.foamMacroNoiseTiling != 1) {
      obj["foamMacroNoiseTiling"] = this.foamMacroNoiseTiling;
    }
    if (this.foamMacroNoiseIntensity != 0.5) {
      obj["foamMacroNoiseIntensity"] = this.foamMacroNoiseIntensity;
    }
    if (this.underWaterColor != null) {
      obj["underWaterColor"] = this.underWaterColor;
    }
    if (this.underWaterDist != 1000) {
      obj["underWaterDist"] = this.underWaterDist;
    }
    if (this.underWaterMinOpacity != 0.3) {
      obj["underWaterMinOpacity"] = this.underWaterMinOpacity;
    }
    if (this.underWaterScrollSpeed != 0.3) {
      obj["underWaterScrollSpeed"] = this.underWaterScrollSpeed;
    }
    if (this.underWaterDistoScale != 1) {
      obj["underWaterDistoScale"] = this.underWaterDistoScale;
    }
    if (this.underWaterDisto != null) {
      obj["underWaterDisto"] = this.underWaterDisto;
    }
    if (this.underWaterDistoIntensity != 0.1) {
      obj["underWaterDistoIntensity"] = this.underWaterDistoIntensity;
    }
    if (this.underWaterExtinction != 1) {
      obj["underWaterExtinction"] = this.underWaterExtinction;
    }
    if (this.underWaterSkyMult != 30) {
      obj["underWaterSkyMult"] = this.underWaterSkyMult;
    }
    if (this.causticIntensity != 1) {
      obj["causticIntensity"] = this.causticIntensity;
    }
    if (this.causticTexture != null) {
      obj["causticTexture"] = this.causticTexture;
    }
    if (this.causticScale != 1) {
      obj["causticScale"] = this.causticScale;
    }
    if (this.causticScale2 != 2) {
      obj["causticScale2"] = this.causticScale2;
    }
    if (this.causticSpeed != 0.1) {
      obj["causticSpeed"] = this.causticSpeed;
    }
    if (this.causticSpeed2 != 0.2) {
      obj["causticSpeed2"] = this.causticSpeed2;
    }
    if (this.causticRange != 300) {
      obj["causticRange"] = this.causticRange;
    }
    if (this.chromaticAberration != 0.01) {
      obj["chromaticAberration"] = this.chromaticAberration;
    }
    if (this.color != null) {
      obj["color"] = this.color;
    }
    if (this.colorNoise != null) {
      obj["colorNoise"] = this.colorNoise;
    }
    if (this.colorNoiseIntensity != 0.2) {
      obj["colorNoiseIntensity"] = this.colorNoiseIntensity;
    }
    if (this.colorNoiseScale != 100) {
      obj["colorNoiseScale"] = this.colorNoiseScale;
    }
    if (this.waterDistanceOpacity != 500) {
      obj["waterDistanceOpacity"] = this.waterDistanceOpacity;
    }
    if (this.waterDistanceColor != 500) {
      obj["waterDistanceColor"] = this.waterDistanceColor;
    }
    if (this.opacity != null) {
      obj["opacity"] = this.opacity;
    }
    if (this.waterMinOpacity != 0.1) {
      obj["waterMinOpacity"] = this.waterMinOpacity;
    }
    if (this.sssIntensity != 1) {
      obj["sssIntensity"] = this.sssIntensity;
    }
    if (this.sssThreshold != 0) {
      obj["sssThreshold"] = this.sssThreshold;
    }
    if (this.refractionIndex != 1.33) {
      obj["refractionIndex"] = this.refractionIndex;
    }
    if (this.distortionIntensity != 25) {
      obj["distortionIntensity"] = this.distortionIntensity;
    }
    if (this.fresnelIntensity != 1) {
      obj["fresnelIntensity"] = this.fresnelIntensity;
    }
    if (this.fresnelSharpness != 1) {
      obj["fresnelSharpness"] = this.fresnelSharpness;
    }
    if (this.histogramSelectRange != 0.12) {
      obj["histogramSelectRange"] = this.histogramSelectRange;
    }
    if (this.blur1Intensity != 8) {
      obj["blur1Intensity"] = this.blur1Intensity;
    }
    if (this.blur1Radius != 4) {
      obj["blur1Radius"] = this.blur1Radius;
    }
    if (this.blur2Intensity != 6) {
      obj["blur2Intensity"] = this.blur2Intensity;
    }
    if (this.blur2Radius != 4) {
      obj["blur2Radius"] = this.blur2Radius;
    }
    if (this.shoreOffset != 1) {
      obj["shoreOffset"] = this.shoreOffset;
    }
    if (this.trenchIntensity != 1) {
      obj["trenchIntensity"] = this.trenchIntensity;
    }
    if (this.flattenIntensity != 1) {
      obj["flattenIntensity"] = this.flattenIntensity;
    }
    if (this.colorAdd != 0) {
      obj["colorAdd"] = this.colorAdd;
    }
    if (this.materialBlendDist != 300) {
      obj["materialBlendDist"] = this.materialBlendDist;
    }
    if (this.heightMapFromFar != 0.3) {
      obj["heightMapFromFar"] = this.heightMapFromFar;
    }
    if (this.underWaterShaftIntensity != 1) {
      obj["underWaterShaftIntensity"] = this.underWaterShaftIntensity;
    }
    if (this.underWaterShaftLacunarity != 2) {
      obj["underWaterShaftLacunarity"] = this.underWaterShaftLacunarity;
    }
    if (this.underWaterShaftSpeed != 1) {
      obj["underWaterShaftSpeed"] = this.underWaterShaftSpeed;
    }
    if (this.underWaterShaftFrequency != 180) {
      obj["underWaterShaftFrequency"] = this.underWaterShaftFrequency;
    }
    if (this.underWaterShaftSpeedMult != 1.1) {
      obj["underWaterShaftSpeedMult"] = this.underWaterShaftSpeedMult;
    }
    if (this.underWaterShaftOctaves != 3) {
      obj["underWaterShaftOctaves"] = this.underWaterShaftOctaves;
    }
    if (this.underWaterShaftPersistence != 0.5) {
      obj["underWaterShaftPersistence"] = this.underWaterShaftPersistence;
    }
    if (this.underWaterShaftDistance != 200) {
      obj["underWaterShaftDistance"] = this.underWaterShaftDistance;
    }
    if (this.underWaterShaftMaxDepth != 2000) {
      obj["underWaterShaftMaxDepth"] = this.underWaterShaftMaxDepth;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@7734
    this.postCloneInit();
  }
}

class prefab.planet.water.$Water extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.underWaterShaftMaxDepth = 2000;
    this.underWaterShaftDistance = 200;
    this.underWaterShaftPersistence = 0.5;
    this.underWaterShaftOctaves = 3;
    this.underWaterShaftSpeedMult = 1.1;
    this.underWaterShaftFrequency = 180;
    this.underWaterShaftSpeed = 1;
    this.underWaterShaftLacunarity = 2;
    this.underWaterShaftIntensity = 1;
    this.heightMapFromFar = 0.3;
    this.materialBlendDist = 300;
    this.colorAdd = 0;
    this.flattenIntensity = 1;
    this.trenchIntensity = 1;
    this.shoreOffset = 1;
    this.blur2Radius = 4;
    this.blur2Intensity = 6;
    this.blur1Radius = 4;
    this.blur1Intensity = 8;
    this.histogramSelectRange = 0.12;
    this.fresnelSharpness = 1;
    this.fresnelIntensity = 1;
    this.distortionIntensity = 25;
    this.refractionIndex = 1.33;
    this.sssThreshold = 0;
    this.sssIntensity = 1;
    this.waterMinOpacity = 0.1;
    this.waterDistanceColor = 500;
    this.waterDistanceOpacity = 500;
    this.colorNoiseScale = 100;
    this.colorNoiseIntensity = 0.2;
    this.chromaticAberration = 0.01;
    this.causticRange = 300;
    this.causticSpeed2 = 0.2;
    this.causticSpeed = 0.1;
    this.causticScale2 = 2;
    this.causticScale = 1;
    this.causticIntensity = 1;
    this.underWaterSkyMult = 30;
    this.underWaterExtinction = 1;
    this.underWaterDistoIntensity = 0.1;
    this.underWaterDistoScale = 1;
    this.underWaterScrollSpeed = 0.3;
    this.underWaterMinOpacity = 0.3;
    this.underWaterDist = 1000;
    this.foamMacroNoiseIntensity = 0.5;
    this.foamMacroNoiseTiling = 1;
    this.foamMicroNoiseIntensity = 0.5;
    this.foamMicroNoiseTiling = 2;
    this.foamEndDelay = 0.1;
    this.foamEndDuration = 0.1;
    this.foamStartDelay = 0.1;
    this.foamStartDuration = 0.1;
    this.foamSpeed = 0.05;
    this.foamDistance = 2.5;
    this.foamSize = 0.1;
    this.waveFadeDeepness = 1000;
    this.waveDisplacementTiling = 10;
    this.waveFarSpeed = 0.1;
    this.waveSpeed = 1;
    this.waveFarNormalScale = 1;
    this.waveNormalScale = 1;
    this.normalDistance = 1000;
    this.normalStrength = 1;
    this.metalness = 0;
    this.specularColor2 = 16777215;
    this.specularRoughness2 = 0.8;
    this.specularColor = 10526880;
    this.specularRoughness = 0.25;
    this.envBlur = 0;
    this.triplanarSharpness = 10;
    this.height = 70;
    this.waterLevel = 0.5;
    // __constructor__@7736
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.water.$Water.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 106)[0] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "waterLevel", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[1] = {defaultValue: 70, hasSetter: false, meta: new dynobj@10325(), name: "height", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[2] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "triplanarSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "envBlur", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[4] = {defaultValue: 0.25, hasSetter: false, meta: new dynobj@10325(), name: "specularRoughness", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[5] = {defaultValue: 10526880, hasSetter: false, meta: new dynobj@10325(), name: "specularColor", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[6] = {defaultValue: 0.8, hasSetter: false, meta: new dynobj@10325(), name: "specularRoughness2", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[7] = {defaultValue: 16777215, hasSetter: false, meta: new dynobj@10325(), name: "specularColor2", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "metalness", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "normalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[10] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "normalDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "waveNormal", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flowMap", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flowIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "flowTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveNormalScale", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveFarNormalScale", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[17] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "waveSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[18] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "waveFarSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[19] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "waveDisplacementTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[20] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "waveFadeDeepness", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[21] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "foamProfile", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[22] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "foamSize", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[23] = {defaultValue: 2.5, hasSetter: false, meta: new dynobj@10325(), name: "foamDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[24] = {defaultValue: 0.05, hasSetter: false, meta: new dynobj@10325(), name: "foamSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[25] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "foamStartDuration", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[26] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "foamStartDelay", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[27] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "foamEndDuration", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[28] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "foamEndDelay", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[29] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "foamMicroNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[30] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "foamMicroNoiseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[31] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "foamMicroNoiseIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[32] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "foamMacroNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[33] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "foamMacroNoiseTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[34] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "foamMacroNoiseIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[35] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "underWaterColor", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[36] = {defaultValue: 1000, hasSetter: false, meta: new dynobj@10325(), name: "underWaterDist", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[37] = {defaultValue: 0.3, hasSetter: false, meta: new dynobj@10325(), name: "underWaterMinOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[38] = {defaultValue: 0.3, hasSetter: false, meta: new dynobj@10325(), name: "underWaterScrollSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[39] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterDistoScale", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[40] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "underWaterDisto", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[41] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterDistoIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[42] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterExtinction", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[43] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "underWaterSkyMult", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[44] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "causticIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[45] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "causticTexture", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[46] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "causticScale", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[47] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "causticScale2", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[48] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "causticSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[49] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "causticSpeed2", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[50] = {defaultValue: 300, hasSetter: false, meta: new dynobj@10325(), name: "causticRange", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[51] = {defaultValue: 0.01, hasSetter: false, meta: new dynobj@10325(), name: "chromaticAberration", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[52] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[53] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "colorNoise", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[54] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "colorNoiseIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[55] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "colorNoiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[56] = {defaultValue: 500, hasSetter: false, meta: new dynobj@10325(), name: "waterDistanceOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[57] = {defaultValue: 500, hasSetter: false, meta: new dynobj@10325(), name: "waterDistanceColor", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[58] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "opacity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[59] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "waterMinOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[60] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "sssIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[61] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "sssThreshold", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[62] = {defaultValue: 1.33, hasSetter: false, meta: new dynobj@10325(), name: "refractionIndex", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[63] = {defaultValue: 25, hasSetter: false, meta: new dynobj@10325(), name: "distortionIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[64] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fresnelIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[65] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "fresnelSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[66] = {defaultValue: 0.12, hasSetter: false, meta: new dynobj@10325(), name: "histogramSelectRange", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[67] = {defaultValue: 8, hasSetter: false, meta: new dynobj@10325(), name: "blur1Intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[68] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "blur1Radius", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[69] = {defaultValue: 6, hasSetter: false, meta: new dynobj@10325(), name: "blur2Intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[70] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "blur2Radius", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[71] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "shoreOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[72] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "trenchIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[73] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "flattenIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[74] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "colorAdd", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[75] = {defaultValue: 300, hasSetter: false, meta: new dynobj@10325(), name: "materialBlendDist", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[76] = {defaultValue: 0.3, hasSetter: false, meta: new dynobj@10325(), name: "heightMapFromFar", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[77] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[78] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftLacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[79] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftSpeed", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[80] = {defaultValue: 180, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftFrequency", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[81] = {defaultValue: 1.1, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftSpeedMult", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[82] = {defaultValue: 3, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftOctaves", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[83] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftPersistence", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[84] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[85] = {defaultValue: 2000, hasSetter: false, meta: new dynobj@10325(), name: "underWaterShaftMaxDepth", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[86] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "SPHERE", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[87] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "OCCLUSION", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[88] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "DEBUG_SPIDER", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 106)[89] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 106)[90] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 106)[91] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[92] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[93] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[94] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[95] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[96] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[97] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 106)[98] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 106)[99] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 106)[100] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 106)[101] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 106)[102] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 106)[103] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 106)[104] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 106)[105] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.planet.water.$Water.serializablePropsFields = <none>(alloc_array([missing expr], 106));
    }
    return prefab.planet.water.$Water.serializablePropsFields;
  }
}

static function <none>(data: other): hxd.Pixels {
  var xScale = if (data.isVertical) {
    0;
  } else {
    1;
  };
  var yScale = 1 - xScale;
  // alloc@2929
  var pixels = alloc(data.resolution * xScale + yScale, xScale + data.resolution * yScale, [unknown enum variant]);
  var vec = new h3d.Vector4Impl@323(0, 0, 0, 1);
  while (data.resolution > 0) {
    var x = 0;
    x++;
  }
  return pixels;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.waterLevel = temp.0.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.waterLevel;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightMapFromFar = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.heightMapFromFar;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.triplanarSharpness = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.triplanarSharpness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.shoreOffset = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.shoreOffset;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.trenchIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.trenchIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flattenIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.flattenIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.materialBlendDist = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.materialBlendDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.colorAdd = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Int {
  return reg0.colorAdd;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.histogramSelectRange = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.histogramSelectRange;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blur1Intensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Int {
  return reg0.blur1Intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blur1Radius = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Int {
  return reg0.blur1Radius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blur2Intensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Int {
  return reg0.blur2Intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blur2Radius = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Int {
  return reg0.blur2Radius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Dynamic {
  return reg0.color;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.colorNoise = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): <none> {
  return reg0.colorNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.colorNoiseScale = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.colorNoiseScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.colorNoiseIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.colorNoiseIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waterDistanceColor = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.waterDistanceColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.opacity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Dynamic {
  return reg0.opacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waterDistanceOpacity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.waterDistanceOpacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waterMinOpacity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.waterMinOpacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.distortionIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.distortionIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.refractionIndex = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.refractionIndex;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fresnelIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.fresnelIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fresnelSharpness = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.fresnelSharpness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.envBlur = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.envBlur;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specularRoughness = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.specularRoughness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specularColor = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Int {
  return reg0.specularColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specularRoughness2 = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.specularRoughness2;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specularColor2 = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Int {
  return reg0.specularColor2;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sssIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.sssIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sssThreshold = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.sssThreshold;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flowMap = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): <none> {
  return reg0.flowMap;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flowIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.flowIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.flowTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.flowTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waveNormal = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): <none> {
  return reg0.waveNormal;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waveNormalScale = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.waveNormalScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waveFarNormalScale = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.waveFarNormalScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waveSpeed = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.waveSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waveFarSpeed = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.waveFarSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.height = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.height;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waveDisplacementTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.waveDisplacementTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.normalStrength = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.normalStrength;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.normalDistance = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.normalDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.waveFadeDeepness = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.waveFadeDeepness;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamSpeed = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamDistance = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamStartDelay = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamStartDelay;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamStartDuration = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamStartDuration;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamEndDelay = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamEndDelay;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamEndDuration = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamEndDuration;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamProfile = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Dynamic {
  return reg0.foamProfile;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamSize = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamMicroNoise = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): <none> {
  return reg0.foamMicroNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamMicroNoiseTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamMicroNoiseTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamMicroNoiseIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamMicroNoiseIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamMacroNoise = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): <none> {
  return reg0.foamMacroNoise;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamMacroNoiseTiling = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamMacroNoiseTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.foamMacroNoiseIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.foamMacroNoiseIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterColor = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Dynamic {
  return reg0.underWaterColor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterMinOpacity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterMinOpacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterDist = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterDisto = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): <none> {
  return reg0.underWaterDisto;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterDistoIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterDistoIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterScrollSpeed = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterScrollSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterDistoScale = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterDistoScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterExtinction = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterExtinction;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterSkyMult = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterSkyMult;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterShaftIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterShaftIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterShaftOctaves = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Int {
  return reg0.underWaterShaftOctaves;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterShaftDistance = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterShaftDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterShaftFrequency = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterShaftFrequency;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterShaftLacunarity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterShaftLacunarity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterShaftPersistence = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterShaftPersistence;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterShaftSpeed = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterShaftSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterShaftSpeedMult = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterShaftSpeedMult;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.underWaterShaftMaxDepth = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.underWaterShaftMaxDepth;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.causticIntensity = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.causticIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.chromaticAberration = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.chromaticAberration;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.causticTexture = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): <none> {
  return reg0.causticTexture;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.causticScale = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.causticScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.causticSpeed = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.causticSpeed;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.causticScale2 = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.causticScale2;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.causticSpeed2 = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.causticSpeed2;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.causticRange = temp.1.get_value();
}

static function <none>(_: prefab.planet.water.Water): Float {
  return reg0.causticRange;
}

