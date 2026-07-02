// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.PlanetBaseVertexShader extends hxsl.Shader {
  var waterErosion: other;
  var ENABLE_POLE_FACTOR__: Bool;
  var HAS_WATER__: Bool;
  var waterLevel__: Float;
  var shoreLevel__: Float;
  var trenchIntensity__: Float;
  var flattenIntensity__: Float;
  var colorAdd__: h3d.VectorImpl;
  var materialBlendDist__: Float;
  var flattenHeight__: Float;
  var planetRadius__: Float;
  var heightCloseTiling__: Float;
  var heightFarTiling__: Float;
  var heightScale__: Float;
  var heightMap__: h3d.mat.Texture;
  var triplanarSharpness__: Float;
  var waterHeightMapMask__: h3d.mat.Texture;
  var globalMap__: h3d.mat.Texture;
  var flattenMap__: h3d.mat.Texture;
  var flattenScale__: Float;
  var biomeMaskNoiseMap__: h3d.mat.Texture;
  var biomeMaskNoiseScale__: Float;
  var biomeMaskNoiseIntensity__: Float;
  var stampCount__: Int;
  var farStampOpacity__: Float;
  var farStampGradientOffset__: Float;
  var stampHeights__: h3d.mat.TextureArray;
  var stampMasks__: h3d.mat.TextureArray;
  var stampMatrices__: h3d.Buffer;
  var stampInfos__: h3d.Buffer;
  var poleIntensity__: Float;
  var poleRange__: Float;
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: prefab.planet.PlanetBaseVertexShader) {
    this.poleRange__ = 0;
    this.poleIntensity__ = 0;
    this.farStampGradientOffset__ = 0;
    this.farStampOpacity__ = 0;
    this.stampCount__ = 0;
    this.biomeMaskNoiseIntensity__ = 0;
    this.biomeMaskNoiseScale__ = 0;
    this.flattenScale__ = 0;
    this.triplanarSharpness__ = 0;
    this.heightScale__ = 0;
    this.heightFarTiling__ = 0;
    this.heightCloseTiling__ = 0;
    this.planetRadius__ = 0;
    this.flattenHeight__ = 0;
    this.materialBlendDist__ = 0;
    this.colorAdd__ = new h3d.VectorImpl@664(0, 0, 0);
    this.flattenIntensity__ = 0;
    this.trenchIntensity__ = 0;
    this.shoreLevel__ = 0;
    this.waterLevel__ = 0;
    this.HAS_WATER__ = false;
    this.ENABLE_POLE_FACTOR__ = true;
    // __constructor__@3459
    __constructor__(this);
  }

  function set_waterErosion(_: other): other {
    if (w != null) {
      this.waterLevel__ = w.waterLevel;
      this.shoreLevel__ = w.waterLevel - w.shoreOffset;
      this.trenchIntensity__ = w.trenchIntensity;
      this.flattenIntensity__ = w.flattenIntensity;
      this.materialBlendDist__ = w.materialBlendDist;
      this.colorAdd__.x = w.colorAdd >> 16 && 255 / 255;
      this.colorAdd__.y = w.colorAdd >> 8 && 255 / 255;
      this.colorAdd__.z = w.colorAdd && 255 / 255;
    }
    this.constModified = true;
    if (w != null) {
    }
    this.HAS_WATER__ = false;
    this.waterErosion = w;
    return this.waterErosion;
  }

  function get_ENABLE_POLE_FACTOR(): Bool {
    return this.ENABLE_POLE_FACTOR__;
  }

  function set_ENABLE_POLE_FACTOR(_: Bool): Bool {
    this.constModified = true;
    this.ENABLE_POLE_FACTOR__ = _v;
    return _v;
  }

  function get_HAS_WATER(): Bool {
    return this.HAS_WATER__;
  }

  function set_HAS_WATER(_: Bool): Bool {
    this.constModified = true;
    this.HAS_WATER__ = _v;
    return _v;
  }

  function get_waterLevel(): Float {
    return this.waterLevel__;
  }

  function set_waterLevel(_: Float): Float {
    this.waterLevel__ = _v;
    return _v;
  }

  function get_shoreLevel(): Float {
    return this.shoreLevel__;
  }

  function set_shoreLevel(_: Float): Float {
    this.shoreLevel__ = _v;
    return _v;
  }

  function get_trenchIntensity(): Float {
    return this.trenchIntensity__;
  }

  function set_trenchIntensity(_: Float): Float {
    this.trenchIntensity__ = _v;
    return _v;
  }

  function get_flattenIntensity(): Float {
    return this.flattenIntensity__;
  }

  function set_flattenIntensity(_: Float): Float {
    this.flattenIntensity__ = _v;
    return _v;
  }

  function get_colorAdd(): h3d.VectorImpl {
    return this.colorAdd__;
  }

  function set_colorAdd(_: h3d.VectorImpl): h3d.VectorImpl {
    this.colorAdd__ = _v;
    return _v;
  }

  function get_materialBlendDist(): Float {
    return this.materialBlendDist__;
  }

  function set_materialBlendDist(_: Float): Float {
    this.materialBlendDist__ = _v;
    return _v;
  }

  function get_flattenHeight(): Float {
    return this.flattenHeight__;
  }

  function set_flattenHeight(_: Float): Float {
    this.flattenHeight__ = _v;
    return _v;
  }

  function get_planetRadius(): Float {
    return this.planetRadius__;
  }

  function set_planetRadius(_: Float): Float {
    this.planetRadius__ = _v;
    return _v;
  }

  function get_heightCloseTiling(): Float {
    return this.heightCloseTiling__;
  }

  function set_heightCloseTiling(_: Float): Float {
    this.heightCloseTiling__ = _v;
    return _v;
  }

  function get_heightFarTiling(): Float {
    return this.heightFarTiling__;
  }

  function set_heightFarTiling(_: Float): Float {
    this.heightFarTiling__ = _v;
    return _v;
  }

  function get_heightScale(): Float {
    return this.heightScale__;
  }

  function set_heightScale(_: Float): Float {
    this.heightScale__ = _v;
    return _v;
  }

  function get_heightMap(): h3d.mat.Texture {
    return this.heightMap__;
  }

  function set_heightMap(_: h3d.mat.Texture): h3d.mat.Texture {
    this.heightMap__ = _v;
    return _v;
  }

  function get_triplanarSharpness(): Float {
    return this.triplanarSharpness__;
  }

  function set_triplanarSharpness(_: Float): Float {
    this.triplanarSharpness__ = _v;
    return _v;
  }

  function get_waterHeightMapMask(): h3d.mat.Texture {
    return this.waterHeightMapMask__;
  }

  function set_waterHeightMapMask(_: h3d.mat.Texture): h3d.mat.Texture {
    this.waterHeightMapMask__ = _v;
    return _v;
  }

  function get_globalMap(): h3d.mat.Texture {
    return this.globalMap__;
  }

  function set_globalMap(_: h3d.mat.Texture): h3d.mat.Texture {
    this.globalMap__ = _v;
    return _v;
  }

  function get_flattenMap(): h3d.mat.Texture {
    return this.flattenMap__;
  }

  function set_flattenMap(_: h3d.mat.Texture): h3d.mat.Texture {
    this.flattenMap__ = _v;
    return _v;
  }

  function get_flattenScale(): Float {
    return this.flattenScale__;
  }

  function set_flattenScale(_: Float): Float {
    this.flattenScale__ = _v;
    return _v;
  }

  function get_biomeMaskNoiseMap(): h3d.mat.Texture {
    return this.biomeMaskNoiseMap__;
  }

  function set_biomeMaskNoiseMap(_: h3d.mat.Texture): h3d.mat.Texture {
    this.biomeMaskNoiseMap__ = _v;
    return _v;
  }

  function get_biomeMaskNoiseScale(): Float {
    return this.biomeMaskNoiseScale__;
  }

  function set_biomeMaskNoiseScale(_: Float): Float {
    this.biomeMaskNoiseScale__ = _v;
    return _v;
  }

  function get_biomeMaskNoiseIntensity(): Float {
    return this.biomeMaskNoiseIntensity__;
  }

  function set_biomeMaskNoiseIntensity(_: Float): Float {
    this.biomeMaskNoiseIntensity__ = _v;
    return _v;
  }

  function get_stampCount(): Int {
    return this.stampCount__;
  }

  function set_stampCount(_: Int): Int {
    this.constModified = true;
    this.stampCount__ = _v;
    return _v;
  }

  function get_farStampOpacity(): Float {
    return this.farStampOpacity__;
  }

  function set_farStampOpacity(_: Float): Float {
    this.farStampOpacity__ = _v;
    return _v;
  }

  function get_farStampGradientOffset(): Float {
    return this.farStampGradientOffset__;
  }

  function set_farStampGradientOffset(_: Float): Float {
    this.farStampGradientOffset__ = _v;
    return _v;
  }

  function get_stampHeights(): h3d.mat.TextureArray {
    return this.stampHeights__;
  }

  function set_stampHeights(_: h3d.mat.TextureArray): h3d.mat.TextureArray {
    this.stampHeights__ = _v;
    return _v;
  }

  function get_stampMasks(): h3d.mat.TextureArray {
    return this.stampMasks__;
  }

  function set_stampMasks(_: h3d.mat.TextureArray): h3d.mat.TextureArray {
    this.stampMasks__ = _v;
    return _v;
  }

  function get_stampMatrices(): h3d.Buffer {
    return this.stampMatrices__;
  }

  function set_stampMatrices(_: h3d.Buffer): h3d.Buffer {
    this.stampMatrices__ = _v;
    return _v;
  }

  function get_stampInfos(): h3d.Buffer {
    return this.stampInfos__;
  }

  function set_stampInfos(_: h3d.Buffer): h3d.Buffer {
    this.stampInfos__ = _v;
    return _v;
  }

  function get_poleIntensity(): Float {
    return this.poleIntensity__;
  }

  function set_poleIntensity(_: Float): Float {
    this.poleIntensity__ = _v;
    return _v;
  }

  function get_poleRange(): Float {
    return this.poleRange__;
  }

  function set_poleRange(_: Float): Float {
    this.poleRange__ = _v;
    return _v;
  }

  function updateConstants(_: hxsl.Globals) {
    this.constBits = 0;
    if (this.ENABLE_POLE_FACTOR__) {
      this.constBits = this.constBits || 1;
    }
    if (this.HAS_WATER__) {
      this.constBits = this.constBits || 2;
    }
    var v = this.stampCount__;
    if (v >> 4 != 0) {
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("stampCount" + " is out of range " + v + ">" + 15 + ", consider using @const(MAX_VALUE)")
    }
    this.constBits = this.constBits || reg5 << 2;
    // updateConstantsFinal@3350
    this.updateConstantsFinal(globals);
  }

  function getParamValue(_: Int): Dynamic {
    switch (index) {
      case 0:
        return this.ENABLE_POLE_FACTOR__;
        return this.HAS_WATER__;
        return this.waterLevel__;
        return this.shoreLevel__;
        return this.trenchIntensity__;
        return this.flattenIntensity__;
        return this.colorAdd__;
        return this.materialBlendDist__;
        return this.flattenHeight__;
        return this.planetRadius__;
        return this.heightCloseTiling__;
        return this.heightFarTiling__;
        return this.heightScale__;
        return this.heightMap__;
        return this.triplanarSharpness__;
        return this.waterHeightMapMask__;
        return this.globalMap__;
        return this.flattenMap__;
        return this.flattenScale__;
        return this.biomeMaskNoiseMap__;
        return this.biomeMaskNoiseScale__;
        return this.biomeMaskNoiseIntensity__;
        return this.stampCount__;
        return this.farStampOpacity__;
        return this.farStampGradientOffset__;
        return this.stampHeights__;
        return this.stampMasks__;
        return this.stampMatrices__;
        return this.stampInfos__;
        return this.poleIntensity__;
        return this.poleRange__;
    }
    return null;
  }

  function getParamFloatValue(_: Int): Float {
    switch (index) {
      case 2:
        return this.waterLevel__;
        return this.shoreLevel__;
        return this.trenchIntensity__;
        return this.flattenIntensity__;
        return this.materialBlendDist__;
        return this.flattenHeight__;
        return this.planetRadius__;
        return this.heightCloseTiling__;
        return this.heightFarTiling__;
        return this.heightScale__;
        return this.triplanarSharpness__;
        return this.flattenScale__;
        return this.biomeMaskNoiseScale__;
        return this.biomeMaskNoiseIntensity__;
        return this.stampCount__;
        return this.farStampOpacity__;
        return this.farStampGradientOffset__;
        return this.poleIntensity__;
        return this.poleRange__;
    }
    return 0;
  }

  function setParamIndexValue(val: Int, _: Dynamic) {
    switch (index) {
      case 0:
        this.ENABLE_POLE_FACTOR__ = val;
      case 1:
        this.HAS_WATER__ = val;
      case 2:
        this.waterLevel__ = val;
      case 3:
        this.shoreLevel__ = val;
      case 4:
        this.trenchIntensity__ = val;
      case 5:
        this.flattenIntensity__ = val;
      case 6:
        this.colorAdd__ = val;
      case 7:
        this.materialBlendDist__ = val;
      case 8:
        this.flattenHeight__ = val;
      case 9:
        this.planetRadius__ = val;
      case 10:
        this.heightCloseTiling__ = val;
      case 11:
        this.heightFarTiling__ = val;
      case 12:
        this.heightScale__ = val;
      case 13:
        this.heightMap__ = val;
      case 14:
        this.triplanarSharpness__ = val;
      case 15:
        this.waterHeightMapMask__ = val;
      case 16:
        this.globalMap__ = val;
      case 17:
        this.flattenMap__ = val;
      case 18:
        this.flattenScale__ = val;
      case 19:
        this.biomeMaskNoiseMap__ = val;
      case 20:
        this.biomeMaskNoiseScale__ = val;
      case 21:
        this.biomeMaskNoiseIntensity__ = val;
      case 22:
        this.stampCount__ = val;
      case 23:
        this.farStampOpacity__ = val;
      case 24:
        this.farStampGradientOffset__ = val;
      case 25:
        this.stampHeights__ = val;
      case 26:
        this.stampMasks__ = val;
      case 27:
        this.stampMatrices__ = val;
      case 28:
        this.stampInfos__ = val;
      case 29:
        this.poleIntensity__ = val;
      case 30:
        this.poleRange__ = val;
    }
  }

  function setParamIndexFloatValue(val: Int, _: Float) {
    switch (index) {
      case 2:
        this.waterLevel__ = val;
      case 3:
        this.shoreLevel__ = val;
      case 4:
        this.trenchIntensity__ = val;
      case 5:
        this.flattenIntensity__ = val;
      case 7:
        this.materialBlendDist__ = val;
      case 8:
        this.flattenHeight__ = val;
      case 9:
        this.planetRadius__ = val;
      case 10:
        this.heightCloseTiling__ = val;
      case 11:
        this.heightFarTiling__ = val;
      case 12:
        this.heightScale__ = val;
      case 14:
        this.triplanarSharpness__ = val;
      case 18:
        this.flattenScale__ = val;
      case 20:
        this.biomeMaskNoiseScale__ = val;
      case 21:
        this.biomeMaskNoiseIntensity__ = val;
      case 23:
        this.farStampOpacity__ = val;
      case 24:
        this.farStampGradientOffset__ = val;
      case 29:
        this.poleIntensity__ = val;
      case 30:
        this.poleRange__ = val;
    }
  }

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    switch (index) {
      default:
        // writeParam@3348
        writeParam(this, index, type, out, pos);
      case 0:
        if (this.ENABLE_POLE_FACTOR__) {
        }
        out[pos << 2] = 0;
      case 1:
        if (this.HAS_WATER__) {
        }
        out[pos << 2] = 0;
      case 2:
        out[pos << 2] = this.waterLevel__;
      case 3:
        out[pos << 2] = this.shoreLevel__;
      case 4:
        out[pos << 2] = this.trenchIntensity__;
      case 5:
        out[pos << 2] = this.flattenIntensity__;
      case 6:
        var v = this.colorAdd__;
        reg6++;
        out[pos << 2] = v.x;
        reg6++;
        out[reg6 << 2] = v.y;
        reg6++;
        out[reg6 << 2] = v.z;
      case 7:
        out[reg6 << 2] = this.materialBlendDist__;
      case 8:
        out[reg6 << 2] = this.flattenHeight__;
      case 9:
        out[reg6 << 2] = this.planetRadius__;
      case 10:
        out[reg6 << 2] = this.heightCloseTiling__;
      case 11:
        out[reg6 << 2] = this.heightFarTiling__;
      case 12:
        out[reg6 << 2] = this.heightScale__;
      case 13:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 14:
        out[reg6 << 2] = this.triplanarSharpness__;
      case 15:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 16:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 17:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 18:
        out[reg6 << 2] = this.flattenScale__;
      case 19:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 20:
        out[reg6 << 2] = this.biomeMaskNoiseScale__;
      case 21:
        out[reg6 << 2] = this.biomeMaskNoiseIntensity__;
      case 22:
        // i32ToFloat@22700
        out[reg6 << 2] = i32ToFloat(this.stampCount__);
      case 23:
        out[reg6 << 2] = this.farStampOpacity__;
      case 24:
        out[reg6 << 2] = this.farStampGradientOffset__;
      case 25:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 26:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 27:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 28:
        // writeParam@3348
        writeParam(this, index, type, out, reg6);
      case 29:
        out[reg6 << 2] = this.poleIntensity__;
      case 30:
        out[reg6 << 2] = this.poleRange__;
    }
  }

  function clone(): hxsl.Shader {
    // createEmptyInstance@16346
    var s = createEmptyInstance(prefab.planet.$PlanetBaseVertexShader);
    s.shader = this.shader;
    s.ENABLE_POLE_FACTOR__ = this.ENABLE_POLE_FACTOR__;
    s.HAS_WATER__ = this.HAS_WATER__;
    s.waterLevel__ = this.waterLevel__;
    s.shoreLevel__ = this.shoreLevel__;
    s.trenchIntensity__ = this.trenchIntensity__;
    s.flattenIntensity__ = this.flattenIntensity__;
    s.colorAdd__ = this.colorAdd__;
    s.materialBlendDist__ = this.materialBlendDist__;
    s.flattenHeight__ = this.flattenHeight__;
    s.planetRadius__ = this.planetRadius__;
    s.heightCloseTiling__ = this.heightCloseTiling__;
    s.heightFarTiling__ = this.heightFarTiling__;
    s.heightScale__ = this.heightScale__;
    s.heightMap__ = this.heightMap__;
    s.triplanarSharpness__ = this.triplanarSharpness__;
    s.waterHeightMapMask__ = this.waterHeightMapMask__;
    s.globalMap__ = this.globalMap__;
    s.flattenMap__ = this.flattenMap__;
    s.flattenScale__ = this.flattenScale__;
    s.biomeMaskNoiseMap__ = this.biomeMaskNoiseMap__;
    s.biomeMaskNoiseScale__ = this.biomeMaskNoiseScale__;
    s.biomeMaskNoiseIntensity__ = this.biomeMaskNoiseIntensity__;
    s.stampCount__ = this.stampCount__;
    s.farStampOpacity__ = this.farStampOpacity__;
    s.farStampGradientOffset__ = this.farStampGradientOffset__;
    s.stampHeights__ = this.stampHeights__;
    s.stampMasks__ = this.stampMasks__;
    s.stampMatrices__ = this.stampMatrices__;
    s.stampInfos__ = this.stampInfos__;
    s.poleIntensity__ = this.poleIntensity__;
    s.poleRange__ = this.poleRange__;
    return s;
  }
}

