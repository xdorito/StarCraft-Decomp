// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.props.PropsPlacementShader extends prefab.planet.PlanetBaseShader {
  var instancesData__: h3d.Buffer;
  var instanceStride__: Int;
  var modelViewOffset__: Int;
  var instanceCount__: Int;
  var syncIDs__: h3d.Buffer;
  var ROTATION_UP_ONLY__: Bool;
  var LIQUID__: Bool;
  var PLANET_HAS_LIQUID__: Bool;
  var liquidRadius__: Float;
  var liquidOverlapHeight__: Float;
  var HAS_LOCAL_TRS__: Bool;
  var localTRS__: h3d.Buffer;
  var mask__: h3d.mat.Texture;
  var maskViewProj__: h3d.MatrixImpl;
  var maskType__: Int;
  var faceScale__: Float;
  var closestFacesMatrix__: hl.types.ArrayObj;
  var minSize__: Float;
  var maxSize__: Float;
  var steps__: Int;
  var stepRange__: Float;
  var normalLod__: Float;
  var grassThreshold__: Float;
  var zOffset__: Float;
  var : other;
  static var SRC: <none>;
  static var _SHADER: hxsl.SharedShader;
  static var _MODULE: <none>;

  static function __constructor__(_: prefab.planet.props.PropsPlacementShader) {
    this.zOffset__ = 0;
    this.grassThreshold__ = 0;
    this.normalLod__ = 0;
    this.stepRange__ = 0;
    this.steps__ = 0;
    this.maxSize__ = 0;
    this.minSize__ = 0;
    this.closestFacesMatrix__ = new hl.types.ArrayObj@45();
    this.faceScale__ = 0;
    this.maskType__ = 0;
    this.maskViewProj__ = new h3d.MatrixImpl@649();
    this.HAS_LOCAL_TRS__ = false;
    this.liquidOverlapHeight__ = 0;
    this.liquidRadius__ = 0;
    this.PLANET_HAS_LIQUID__ = false;
    this.LIQUID__ = false;
    this.ROTATION_UP_ONLY__ = false;
    this.instanceCount__ = 0;
    this.modelViewOffset__ = 0;
    this.instanceStride__ = 0;
    // __constructor__@7610
    __constructor__(this);
  }

  function hasSyncIDs(): Bool {
    return this.HAS_LOCAL_TRS__;
  }

  function get_instancesData(): h3d.Buffer {
    return this.instancesData__;
  }

  function set_instancesData(_: h3d.Buffer): h3d.Buffer {
    this.instancesData__ = _v;
    return _v;
  }

  function get_instanceStride(): Int {
    return this.instanceStride__;
  }

  function set_instanceStride(_: Int): Int {
    this.instanceStride__ = _v;
    return _v;
  }

  function get_modelViewOffset(): Int {
    return this.modelViewOffset__;
  }

  function set_modelViewOffset(_: Int): Int {
    this.modelViewOffset__ = _v;
    return _v;
  }

  function get_instanceCount(): Int {
    return this.instanceCount__;
  }

  function set_instanceCount(_: Int): Int {
    this.instanceCount__ = _v;
    return _v;
  }

  function get_syncIDs(): h3d.Buffer {
    return this.syncIDs__;
  }

  function set_syncIDs(_: h3d.Buffer): h3d.Buffer {
    this.syncIDs__ = _v;
    return _v;
  }

  function get_ROTATION_UP_ONLY(): Bool {
    return this.ROTATION_UP_ONLY__;
  }

  function set_ROTATION_UP_ONLY(_: Bool): Bool {
    this.constModified = true;
    this.ROTATION_UP_ONLY__ = _v;
    return _v;
  }

  function get_LIQUID(): Bool {
    return this.LIQUID__;
  }

  function set_LIQUID(_: Bool): Bool {
    this.constModified = true;
    this.LIQUID__ = _v;
    return _v;
  }

  function get_PLANET_HAS_LIQUID(): Bool {
    return this.PLANET_HAS_LIQUID__;
  }

  function set_PLANET_HAS_LIQUID(_: Bool): Bool {
    this.constModified = true;
    this.PLANET_HAS_LIQUID__ = _v;
    return _v;
  }

  function get_liquidRadius(): Float {
    return this.liquidRadius__;
  }

  function set_liquidRadius(_: Float): Float {
    this.liquidRadius__ = _v;
    return _v;
  }

  function get_liquidOverlapHeight(): Float {
    return this.liquidOverlapHeight__;
  }

  function set_liquidOverlapHeight(_: Float): Float {
    this.liquidOverlapHeight__ = _v;
    return _v;
  }

  function get_HAS_LOCAL_TRS(): Bool {
    return this.HAS_LOCAL_TRS__;
  }

  function set_HAS_LOCAL_TRS(_: Bool): Bool {
    this.constModified = true;
    this.HAS_LOCAL_TRS__ = _v;
    return _v;
  }

  function get_localTRS(): h3d.Buffer {
    return this.localTRS__;
  }

  function set_localTRS(_: h3d.Buffer): h3d.Buffer {
    this.localTRS__ = _v;
    return _v;
  }

  function get_mask(): h3d.mat.Texture {
    return this.mask__;
  }

  function set_mask(_: h3d.mat.Texture): h3d.mat.Texture {
    this.mask__ = _v;
    return _v;
  }

  function get_maskViewProj(): h3d.MatrixImpl {
    return this.maskViewProj__;
  }

  function set_maskViewProj(_: h3d.MatrixImpl): h3d.MatrixImpl {
    this.maskViewProj__ = _v;
    return _v;
  }

  function get_maskType(): Int {
    return this.maskType__;
  }

  function set_maskType(_: Int): Int {
    this.maskType__ = _v;
    return _v;
  }

  function get_faceScale(): Float {
    return this.faceScale__;
  }

  function set_faceScale(_: Float): Float {
    this.faceScale__ = _v;
    return _v;
  }

  function get_closestFacesMatrix(): hl.types.ArrayObj {
    return this.closestFacesMatrix__;
  }

  function set_closestFacesMatrix(_: hl.types.ArrayObj): hl.types.ArrayObj {
    this.closestFacesMatrix__ = _v;
    return _v;
  }

  function get_minSize(): Float {
    return this.minSize__;
  }

  function set_minSize(_: Float): Float {
    this.minSize__ = _v;
    return _v;
  }

  function get_maxSize(): Float {
    return this.maxSize__;
  }

  function set_maxSize(_: Float): Float {
    this.maxSize__ = _v;
    return _v;
  }

  function get_steps(): Int {
    return this.steps__;
  }

  function set_steps(_: Int): Int {
    this.steps__ = _v;
    return _v;
  }

  function get_stepRange(): Float {
    return this.stepRange__;
  }

  function set_stepRange(_: Float): Float {
    this.stepRange__ = _v;
    return _v;
  }

  function get_normalLod(): Float {
    return this.normalLod__;
  }

  function set_normalLod(_: Float): Float {
    this.normalLod__ = _v;
    return _v;
  }

  function get_grassThreshold(): Float {
    return this.grassThreshold__;
  }

  function set_grassThreshold(_: Float): Float {
    this.grassThreshold__ = _v;
    return _v;
  }

  function get_zOffset(): Float {
    return this.zOffset__;
  }

  function set_zOffset(_: Float): Float {
    this.zOffset__ = _v;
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
    if (this.ENABLE_GRADIENT__) {
      this.constBits = this.constBits || 64;
    }
    if (this.ENABLE_EROSION__) {
      this.constBits = this.constBits || 128;
    }
    if (this.ENABLE_SLOPE__) {
      this.constBits = this.constBits || 256;
    }
    if (this.ENABLE_GRASS__) {
      this.constBits = this.constBits || 512;
    }
    if (this.ENABLE_HEIGHT_LERP__) {
      this.constBits = this.constBits || 1024;
    }
    if (this.ENABLE_PARALLAX__) {
      this.constBits = this.constBits || 2048;
    }
    if (this.ENABLE_MATERIAL_BIPLANAR__) {
      this.constBits = this.constBits || 4096;
    }
    if (this.VERTICAL_SLOPE__) {
      this.constBits = this.constBits || 8192;
    }
    if (this.WALK__) {
      this.constBits = this.constBits || 16384;
    }
    v = this.materialCount__;
    if (v >> 3 != 0) {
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
      throw thrown("materialCount" + " is out of range " + v + ">" + 7 + ", consider using @const(MAX_VALUE)")
    }
    this.constBits = this.constBits || reg5 << 15;
    v = this.PARALLAX_QUALITY__;
    if (v >> 2 != 0) {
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
      throw thrown("PARALLAX_QUALITY" + " is out of range " + v + ">" + 3 + ", consider using @const(MAX_VALUE)")
    }
    this.constBits = this.constBits || reg5 << 18;
    if (this.ROTATION_UP_ONLY__) {
      this.constBits = this.constBits || 1048576;
    }
    if (this.LIQUID__) {
      this.constBits = this.constBits || 2097152;
    }
    if (this.PLANET_HAS_LIQUID__) {
      this.constBits = this.constBits || 4194304;
    }
    if (this.HAS_LOCAL_TRS__) {
      this.constBits = this.constBits || 8388608;
    }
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
        return this.ENABLE_GRADIENT__;
        return this.ENABLE_EROSION__;
        return this.ENABLE_SLOPE__;
        return this.ENABLE_GRASS__;
        return this.ENABLE_HEIGHT_LERP__;
        return this.ENABLE_PARALLAX__;
        return this.ENABLE_MATERIAL_BIPLANAR__;
        return this.VERTICAL_SLOPE__;
        return this.WALK__;
        return this.materialCount__;
        return this.materialParams__;
        return this.materialParamsWalk__;
        return this.normalStrength__;
        return this.erosionMap__;
        return this.erosionLocalIntensity__;
        return this.flattenNormal__;
        return this.stampFlattenNormal__;
        return this.albedos__;
        return this.normals__;
        return this.pbrs__;
        return this.heightBlendPower__;
        return this.triplanarMaterialSharpness__;
        return this.heightBlendSmoothness__;
        return this.erosionBlendSmoothness__;
        return this.hsvTransformTex__;
        return this.flatGradPos__;
        return this.erosionGradPos__;
        return this.grassGradPos__;
        return this.slopeGradPos__;
        return this.slopeFlattenReducePower__;
        return this.gradientRange__;
        return this.normalSlopeThreshold__;
        return this.normalSlopeSmoothness__;
        return this.normalSlopeIntensity__;
        return this.grassStart__;
        return this.grassEnd__;
        return this.parallaxWalkFadeRange__;
        return this.parallaxWalkFadeStart__;
        return this.parallaxShipFadeRange__;
        return this.parallaxShipFadeStart__;
        return this.parallaxAmount__;
        return this.PARALLAX_QUALITY__;
        return this.instancesData__;
        return this.instanceStride__;
        return this.modelViewOffset__;
        return this.instanceCount__;
        return this.syncIDs__;
        return this.ROTATION_UP_ONLY__;
        return this.LIQUID__;
        return this.PLANET_HAS_LIQUID__;
        return this.liquidRadius__;
        return this.liquidOverlapHeight__;
        return this.HAS_LOCAL_TRS__;
        return this.localTRS__;
        return this.mask__;
        return this.maskViewProj__;
        return this.maskType__;
        return this.faceScale__;
        return this.closestFacesMatrix__;
        return this.minSize__;
        return this.maxSize__;
        return this.steps__;
        return this.stepRange__;
        return this.normalLod__;
        return this.grassThreshold__;
        return this.zOffset__;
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
        return this.materialCount__;
        return this.normalStrength__;
        return this.erosionLocalIntensity__;
        return this.flattenNormal__;
        return this.stampFlattenNormal__;
        return this.heightBlendPower__;
        return this.triplanarMaterialSharpness__;
        return this.heightBlendSmoothness__;
        return this.erosionBlendSmoothness__;
        return this.flatGradPos__;
        return this.erosionGradPos__;
        return this.grassGradPos__;
        return this.slopeGradPos__;
        return this.slopeFlattenReducePower__;
        return this.gradientRange__;
        return this.normalSlopeThreshold__;
        return this.normalSlopeSmoothness__;
        return this.normalSlopeIntensity__;
        return this.grassStart__;
        return this.grassEnd__;
        return this.parallaxWalkFadeRange__;
        return this.parallaxWalkFadeStart__;
        return this.parallaxShipFadeRange__;
        return this.parallaxShipFadeStart__;
        return this.parallaxAmount__;
        return this.PARALLAX_QUALITY__;
        return this.instanceStride__;
        return this.modelViewOffset__;
        return this.instanceCount__;
        return this.liquidRadius__;
        return this.liquidOverlapHeight__;
        return this.maskType__;
        return this.faceScale__;
        return this.minSize__;
        return this.maxSize__;
        return this.steps__;
        return this.stepRange__;
        return this.normalLod__;
        return this.grassThreshold__;
        return this.zOffset__;
    }
    return 0;
  }

  function writeParam(type: Int, out: other, pos: hl.Bytes, _: Int) {
    switch (index) {
      default:
        // writeParam@7608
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
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 14:
        out[reg6 << 2] = this.triplanarSharpness__;
      case 15:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 16:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 17:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 18:
        out[reg6 << 2] = this.flattenScale__;
      case 19:
        // writeParam@7608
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
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 26:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 27:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 28:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 29:
        out[reg6 << 2] = this.poleIntensity__;
      case 30:
        out[reg6 << 2] = this.poleRange__;
      case 31:
        if (this.ENABLE_GRADIENT__) {
        }
        out[reg6 << 2] = 0;
      case 32:
        if (this.ENABLE_EROSION__) {
        }
        out[reg6 << 2] = 0;
      case 33:
        if (this.ENABLE_SLOPE__) {
        }
        out[reg6 << 2] = 0;
      case 34:
        if (this.ENABLE_GRASS__) {
        }
        out[reg6 << 2] = 0;
      case 35:
        if (this.ENABLE_HEIGHT_LERP__) {
        }
        out[reg6 << 2] = 0;
      case 36:
        if (this.ENABLE_PARALLAX__) {
        }
        out[reg6 << 2] = 0;
      case 37:
        if (this.ENABLE_MATERIAL_BIPLANAR__) {
        }
        out[reg6 << 2] = 0;
      case 38:
        if (this.VERTICAL_SLOPE__) {
        }
        out[reg6 << 2] = 0;
      case 39:
        if (this.WALK__) {
        }
        out[reg6 << 2] = 0;
      case 40:
        // i32ToFloat@22700
        out[reg6 << 2] = i32ToFloat(this.materialCount__);
      case 41:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 42:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 43:
        out[reg6 << 2] = this.normalStrength__;
      case 44:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 45:
        out[reg6 << 2] = this.erosionLocalIntensity__;
      case 46:
        out[reg6 << 2] = this.flattenNormal__;
      case 47:
        out[reg6 << 2] = this.stampFlattenNormal__;
      case 48:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 49:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 50:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 51:
        out[reg6 << 2] = this.heightBlendPower__;
      case 52:
        out[reg6 << 2] = this.triplanarMaterialSharpness__;
      case 53:
        out[reg6 << 2] = this.heightBlendSmoothness__;
      case 54:
        out[reg6 << 2] = this.erosionBlendSmoothness__;
      case 55:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 56:
        out[reg6 << 2] = this.flatGradPos__;
      case 57:
        out[reg6 << 2] = this.erosionGradPos__;
      case 58:
        out[reg6 << 2] = this.grassGradPos__;
      case 59:
        out[reg6 << 2] = this.slopeGradPos__;
      case 60:
        out[reg6 << 2] = this.slopeFlattenReducePower__;
      case 61:
        out[reg6 << 2] = this.gradientRange__;
      case 62:
        out[reg6 << 2] = this.normalSlopeThreshold__;
      case 63:
        out[reg6 << 2] = this.normalSlopeSmoothness__;
      case 64:
        out[reg6 << 2] = this.normalSlopeIntensity__;
      case 65:
        out[reg6 << 2] = this.grassStart__;
      case 66:
        out[reg6 << 2] = this.grassEnd__;
      case 67:
        out[reg6 << 2] = this.parallaxWalkFadeRange__;
      case 68:
        out[reg6 << 2] = this.parallaxWalkFadeStart__;
      case 69:
        out[reg6 << 2] = this.parallaxShipFadeRange__;
      case 70:
        out[reg6 << 2] = this.parallaxShipFadeStart__;
      case 71:
        out[reg6 << 2] = this.parallaxAmount__;
      case 72:
        // i32ToFloat@22700
        out[reg6 << 2] = i32ToFloat(this.PARALLAX_QUALITY__);
      case 73:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 74:
        // i32ToFloat@22700
        out[reg6 << 2] = i32ToFloat(this.instanceStride__);
      case 75:
        // i32ToFloat@22700
        out[reg6 << 2] = i32ToFloat(this.modelViewOffset__);
      case 76:
        // i32ToFloat@22700
        out[reg6 << 2] = i32ToFloat(this.instanceCount__);
      case 77:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 78:
        if (this.ROTATION_UP_ONLY__) {
        }
        out[reg6 << 2] = 0;
      case 79:
        if (this.LIQUID__) {
        }
        out[reg6 << 2] = 0;
      case 80:
        if (this.PLANET_HAS_LIQUID__) {
        }
        out[reg6 << 2] = 0;
      case 81:
        out[reg6 << 2] = this.liquidRadius__;
      case 82:
        out[reg6 << 2] = this.liquidOverlapHeight__;
      case 83:
        if (this.HAS_LOCAL_TRS__) {
        }
        out[reg6 << 2] = 0;
      case 84:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 85:
        // writeParam@7608
        writeParam(this, index, type, out, reg6);
      case 86:
        var m = this.maskViewProj__;
        reg6++;
        out[reg6 << 2] = m._11;
        reg6++;
        out[reg6 << 2] = m._21;
        reg6++;
        out[reg6 << 2] = m._31;
        reg6++;
        out[reg6 << 2] = m._41;
        reg6++;
        out[reg6 << 2] = m._12;
        reg6++;
        out[reg6 << 2] = m._22;
        reg6++;
        out[reg6 << 2] = m._32;
        reg6++;
        out[reg6 << 2] = m._42;
        reg6++;
        out[reg6 << 2] = m._13;
        reg6++;
        out[reg6 << 2] = m._23;
        reg6++;
        out[reg6 << 2] = m._33;
        reg6++;
        out[reg6 << 2] = m._43;
        reg6++;
        out[reg6 << 2] = m._14;
        reg6++;
        out[reg6 << 2] = m._24;
        reg6++;
        out[reg6 << 2] = m._34;
        reg6++;
        out[reg6 << 2] = m._44;
      case 87:
        // i32ToFloat@22700
        out[reg6 << 2] = i32ToFloat(this.maskType__);
      case 88:
        out[reg6 << 2] = this.faceScale__;
      case 89:
        var arr = this.closestFacesMatrix__;
        var p = reg6;
        while (4 > 0) {
          var i = 0;
          i++;
          if (arr.length <= i) {
            m = null;
          }
          m = arr.array[i];
          if (m == null) {
            break;
          }
          if (arr.length <= i + 1) {
            var ptr = null;
          }
          ptr = arr.array[i + 1];
          reg16++;
          out[p << 2] = m._11;
          reg16++;
          out[reg16 << 2] = m._21;
          reg16++;
          out[reg16 << 2] = m._31;
          reg16++;
          out[reg16 << 2] = m._41;
          reg16++;
          out[reg16 << 2] = m._12;
          reg16++;
          out[reg16 << 2] = m._22;
          reg16++;
          out[reg16 << 2] = m._32;
          reg16++;
          out[reg16 << 2] = m._42;
          reg16++;
          out[reg16 << 2] = m._13;
          reg16++;
          out[reg16 << 2] = m._23;
          reg16++;
          out[reg16 << 2] = m._33;
          reg16++;
          out[reg16 << 2] = m._43;
          reg16++;
          out[reg16 << 2] = m._14;
          reg16++;
          out[reg16 << 2] = m._24;
          reg16++;
          out[reg16 << 2] = m._34;
          reg16++;
          out[reg16 << 2] = m._44;
        }
      case 90:
        out[p << 2] = this.minSize__;
      case 91:
        out[p << 2] = this.maxSize__;
      case 92:
        // i32ToFloat@22700
        out[p << 2] = i32ToFloat(this.steps__);
      case 93:
        out[p << 2] = this.stepRange__;
      case 94:
        out[p << 2] = this.normalLod__;
      case 95:
        out[p << 2] = this.grassThreshold__;
      case 96:
        out[p << 2] = this.zOffset__;
    }
  }

  function clone(): hxsl.Shader {
    // createEmptyInstance@16346
    var s = createEmptyInstance(prefab.planet.props.$PropsPlacementShader);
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
    s.ENABLE_GRADIENT__ = this.ENABLE_GRADIENT__;
    s.ENABLE_EROSION__ = this.ENABLE_EROSION__;
    s.ENABLE_SLOPE__ = this.ENABLE_SLOPE__;
    s.ENABLE_GRASS__ = this.ENABLE_GRASS__;
    s.ENABLE_HEIGHT_LERP__ = this.ENABLE_HEIGHT_LERP__;
    s.ENABLE_PARALLAX__ = this.ENABLE_PARALLAX__;
    s.ENABLE_MATERIAL_BIPLANAR__ = this.ENABLE_MATERIAL_BIPLANAR__;
    s.VERTICAL_SLOPE__ = this.VERTICAL_SLOPE__;
    s.WALK__ = this.WALK__;
    s.materialCount__ = this.materialCount__;
    s.materialParams__ = this.materialParams__;
    s.materialParamsWalk__ = this.materialParamsWalk__;
    s.normalStrength__ = this.normalStrength__;
    s.erosionMap__ = this.erosionMap__;
    s.erosionLocalIntensity__ = this.erosionLocalIntensity__;
    s.flattenNormal__ = this.flattenNormal__;
    s.stampFlattenNormal__ = this.stampFlattenNormal__;
    s.albedos__ = this.albedos__;
    s.normals__ = this.normals__;
    s.pbrs__ = this.pbrs__;
    s.heightBlendPower__ = this.heightBlendPower__;
    s.triplanarMaterialSharpness__ = this.triplanarMaterialSharpness__;
    s.heightBlendSmoothness__ = this.heightBlendSmoothness__;
    s.erosionBlendSmoothness__ = this.erosionBlendSmoothness__;
    s.hsvTransformTex__ = this.hsvTransformTex__;
    s.flatGradPos__ = this.flatGradPos__;
    s.erosionGradPos__ = this.erosionGradPos__;
    s.grassGradPos__ = this.grassGradPos__;
    s.slopeGradPos__ = this.slopeGradPos__;
    s.slopeFlattenReducePower__ = this.slopeFlattenReducePower__;
    s.gradientRange__ = this.gradientRange__;
    s.normalSlopeThreshold__ = this.normalSlopeThreshold__;
    s.normalSlopeSmoothness__ = this.normalSlopeSmoothness__;
    s.normalSlopeIntensity__ = this.normalSlopeIntensity__;
    s.grassStart__ = this.grassStart__;
    s.grassEnd__ = this.grassEnd__;
    s.parallaxWalkFadeRange__ = this.parallaxWalkFadeRange__;
    s.parallaxWalkFadeStart__ = this.parallaxWalkFadeStart__;
    s.parallaxShipFadeRange__ = this.parallaxShipFadeRange__;
    s.parallaxShipFadeStart__ = this.parallaxShipFadeStart__;
    s.parallaxAmount__ = this.parallaxAmount__;
    s.PARALLAX_QUALITY__ = this.PARALLAX_QUALITY__;
    s.instancesData__ = this.instancesData__;
    s.instanceStride__ = this.instanceStride__;
    s.modelViewOffset__ = this.modelViewOffset__;
    s.instanceCount__ = this.instanceCount__;
    s.syncIDs__ = this.syncIDs__;
    s.ROTATION_UP_ONLY__ = this.ROTATION_UP_ONLY__;
    s.LIQUID__ = this.LIQUID__;
    s.PLANET_HAS_LIQUID__ = this.PLANET_HAS_LIQUID__;
    s.liquidRadius__ = this.liquidRadius__;
    s.liquidOverlapHeight__ = this.liquidOverlapHeight__;
    s.HAS_LOCAL_TRS__ = this.HAS_LOCAL_TRS__;
    s.localTRS__ = this.localTRS__;
    s.mask__ = this.mask__;
    s.maskViewProj__ = this.maskViewProj__;
    s.maskType__ = this.maskType__;
    s.faceScale__ = this.faceScale__;
    s.closestFacesMatrix__ = this.closestFacesMatrix__;
    s.minSize__ = this.minSize__;
    s.maxSize__ = this.maxSize__;
    s.steps__ = this.steps__;
    s.stepRange__ = this.stepRange__;
    s.normalLod__ = this.normalLod__;
    s.grassThreshold__ = this.grassThreshold__;
    s.zOffset__ = this.zOffset__;
    return s;
  }
}

