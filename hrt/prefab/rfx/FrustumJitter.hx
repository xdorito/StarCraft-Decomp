// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$FrustumJitter extends hl.Class {

  dynamic function __constructor__() {
    this.curPattern = "Still";
    this.prevSample = new h2d.col.PointImpl@447(0, 0);
    this.curSample = new h2d.col.PointImpl@447(0, 0);
    this.activeIndex = 0;
    this.patternScale = 1;
    // alloc_bytes@14396
    alloc_bytes(32)[0 << 3] = -0.2;
    0++;
    alloc_bytes(32)[0 << 3] = 0;
    0++;
    alloc_bytes(32)[0 << 3] = 0.2;
    0++;
    alloc_bytes(32)[0 << 3] = 0;
    0++;
    // allocF64@57
    this.points_MotionVPerp2 = allocF64(alloc_bytes(32), 4);
    // alloc_bytes@14396
    alloc_bytes(32)[0 << 3] = 0;
    0++;
    alloc_bytes(32)[0 << 3] = -0.2;
    0++;
    alloc_bytes(32)[0 << 3] = 0;
    0++;
    alloc_bytes(32)[0 << 3] = 0.2;
    0++;
    // allocF64@57
    this.points_MotionPerp2 = allocF64(alloc_bytes(32), 4);
    // alloc_bytes@14396
    // allocF64@57
    this.points_Halton_2_3_x256 = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.points_Halton_2_3_x32 = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.points_Halton_2_3_x16 = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.points_Halton_2_3_x8 = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    alloc_bytes(80)[0 << 3] = 0;
    0++;
    alloc_bytes(80)[0 << 3] = 0.525731;
    0++;
    alloc_bytes(80)[0 << 3] = -0.309017;
    0++;
    alloc_bytes(80)[0 << 3] = -0.42532;
    0++;
    alloc_bytes(80)[0 << 3] = 0.5;
    0++;
    alloc_bytes(80)[0 << 3] = 0.16246;
    0++;
    alloc_bytes(80)[0 << 3] = -0.5;
    0++;
    alloc_bytes(80)[0 << 3] = 0.16246;
    0++;
    alloc_bytes(80)[0 << 3] = 0.309017;
    0++;
    alloc_bytes(80)[0 << 3] = -0.42532;
    0++;
    // allocF64@57
    this.points_Pentagram = allocF64(alloc_bytes(80), 10);
    // alloc_bytes@14396
    alloc_bytes(160)[0 << 3] = -0.03359192;
    0++;
    alloc_bytes(160)[0 << 3] = 0.13108982;
    0++;
    alloc_bytes(160)[0 << 3] = -0.13819206;
    0++;
    alloc_bytes(160)[0 << 3] = 0.11803194;
    0++;
    alloc_bytes(160)[0 << 3] = 0.09968764000000001;
    0++;
    alloc_bytes(160)[0 << 3] = 0.16619944;
    0++;
    alloc_bytes(160)[0 << 3] = 0.0344603;
    0++;
    alloc_bytes(160)[0 << 3] = -0.007765406;
    0++;
    alloc_bytes(160)[0 << 3] = -0.12154534;
    0++;
    alloc_bytes(160)[0 << 3] = -0.012027174000000002;
    0++;
    alloc_bytes(160)[0 << 3] = 0.13121278;
    0++;
    alloc_bytes(160)[0 << 3] = 0.04801520000000001;
    0++;
    alloc_bytes(160)[0 << 3] = 0.16069674;
    0++;
    alloc_bytes(160)[0 << 3] = -0.0961938;
    0++;
    alloc_bytes(160)[0 << 3] = 0.06687308;
    0++;
    alloc_bytes(160)[0 << 3] = -0.14601406;
    0++;
    alloc_bytes(160)[0 << 3] = -0.09567904;
    0++;
    alloc_bytes(160)[0 << 3] = -0.11201060000000002;
    0++;
    alloc_bytes(160)[0 << 3] = -0.02477624;
    0++;
    alloc_bytes(160)[0 << 3] = -0.19326798;
    0++;
    // allocF64@57
    this.points_Poisson10 = allocF64(alloc_bytes(160), 20);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    // allocF64@57
    this.points_Rotated4_Helix2 = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    // allocF64@57
    this.points_Rotated4_Helix = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    // allocF64@57
    this.points_Rotated4 = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.25;
    0++;
    alloc_bytes(64)[0 << 3] = -0.25;
    0++;
    alloc_bytes(64)[0 << 3] = 0.25;
    0++;
    alloc_bytes(64)[0 << 3] = 0.25;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    // allocF64@57
    this.points_SkewButterfly = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    // allocF64@57
    this.points_Uniform4_DoubleHelix = allocF64(alloc_bytes(128), 16);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    // allocF64@57
    this.points_Uniform4_Helix = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    // allocF64@57
    this.points_Uniform4 = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(32)[0 << 3] = -0.2;
    0++;
    alloc_bytes(32)[0 << 3] = -0.2;
    0++;
    alloc_bytes(32)[0 << 3] = 0.2;
    0++;
    alloc_bytes(32)[0 << 3] = 0.2;
    0++;
    // allocF64@57
    this.points_Uniform2 = allocF64(alloc_bytes(32), 4);
    // alloc_bytes@14396
    alloc_bytes(16)[0 << 3] = 0;
    0++;
    alloc_bytes(16)[0 << 3] = 0;
    0++;
    // allocF64@57
    this.points_Still = allocF64(alloc_bytes(16), 2);
    // resize@185
    this.points_Halton_2_3_x8.resize(8);
    // initializeHalton_2_3@34302
    this.initializeHalton_2_3(this.points_Halton_2_3_x8);
    // resize@185
    this.points_Halton_2_3_x16.resize(16);
    // initializeHalton_2_3@34302
    this.initializeHalton_2_3(this.points_Halton_2_3_x16);
    // resize@185
    this.points_Halton_2_3_x32.resize(32);
    // initializeHalton_2_3@34302
    this.initializeHalton_2_3(this.points_Halton_2_3_x32);
    // resize@185
    this.points_Halton_2_3_x256.resize(256);
    // initializeHalton_2_3@34302
    this.initializeHalton_2_3(this.points_Halton_2_3_x256);
  }
}

class hrt.prefab.rfx.FrustumJitter {
  var points_Still: hl.types.ArrayBytes_Float;
  var points_Uniform2: hl.types.ArrayBytes_Float;
  var points_Uniform4: hl.types.ArrayBytes_Float;
  var points_Uniform4_Helix: hl.types.ArrayBytes_Float;
  var points_Uniform4_DoubleHelix: hl.types.ArrayBytes_Float;
  var points_SkewButterfly: hl.types.ArrayBytes_Float;
  var points_Rotated4: hl.types.ArrayBytes_Float;
  var points_Rotated4_Helix: hl.types.ArrayBytes_Float;
  var points_Rotated4_Helix2: hl.types.ArrayBytes_Float;
  var points_Poisson10: hl.types.ArrayBytes_Float;
  var points_Pentagram: hl.types.ArrayBytes_Float;
  var points_Halton_2_3_x8: hl.types.ArrayBytes_Float;
  var points_Halton_2_3_x16: hl.types.ArrayBytes_Float;
  var points_Halton_2_3_x32: hl.types.ArrayBytes_Float;
  var points_Halton_2_3_x256: hl.types.ArrayBytes_Float;
  var points_MotionPerp2: hl.types.ArrayBytes_Float;
  var points_MotionVPerp2: hl.types.ArrayBytes_Float;
  var patternScale: Float;
  var activeIndex: Int;
  var curSample: h2d.col.PointImpl;
  var prevSample: h2d.col.PointImpl;
  var curPattern: <none>;

  static function __constructor__(_: hrt.prefab.rfx.FrustumJitter) {
    this.curPattern = "Still";
    this.prevSample = new h2d.col.PointImpl@447(0, 0);
    this.curSample = new h2d.col.PointImpl@447(0, 0);
    this.activeIndex = 0;
    this.patternScale = 1;
    // alloc_bytes@14396
    alloc_bytes(32)[0 << 3] = -0.2;
    0++;
    alloc_bytes(32)[0 << 3] = 0;
    0++;
    alloc_bytes(32)[0 << 3] = 0.2;
    0++;
    alloc_bytes(32)[0 << 3] = 0;
    0++;
    // allocF64@57
    this.points_MotionVPerp2 = allocF64(alloc_bytes(32), 4);
    // alloc_bytes@14396
    alloc_bytes(32)[0 << 3] = 0;
    0++;
    alloc_bytes(32)[0 << 3] = -0.2;
    0++;
    alloc_bytes(32)[0 << 3] = 0;
    0++;
    alloc_bytes(32)[0 << 3] = 0.2;
    0++;
    // allocF64@57
    this.points_MotionPerp2 = allocF64(alloc_bytes(32), 4);
    // alloc_bytes@14396
    // allocF64@57
    this.points_Halton_2_3_x256 = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.points_Halton_2_3_x32 = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.points_Halton_2_3_x16 = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.points_Halton_2_3_x8 = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    alloc_bytes(80)[0 << 3] = 0;
    0++;
    alloc_bytes(80)[0 << 3] = 0.525731;
    0++;
    alloc_bytes(80)[0 << 3] = -0.309017;
    0++;
    alloc_bytes(80)[0 << 3] = -0.42532;
    0++;
    alloc_bytes(80)[0 << 3] = 0.5;
    0++;
    alloc_bytes(80)[0 << 3] = 0.16246;
    0++;
    alloc_bytes(80)[0 << 3] = -0.5;
    0++;
    alloc_bytes(80)[0 << 3] = 0.16246;
    0++;
    alloc_bytes(80)[0 << 3] = 0.309017;
    0++;
    alloc_bytes(80)[0 << 3] = -0.42532;
    0++;
    // allocF64@57
    this.points_Pentagram = allocF64(alloc_bytes(80), 10);
    // alloc_bytes@14396
    alloc_bytes(160)[0 << 3] = -0.03359192;
    0++;
    alloc_bytes(160)[0 << 3] = 0.13108982;
    0++;
    alloc_bytes(160)[0 << 3] = -0.13819206;
    0++;
    alloc_bytes(160)[0 << 3] = 0.11803194;
    0++;
    alloc_bytes(160)[0 << 3] = 0.09968764000000001;
    0++;
    alloc_bytes(160)[0 << 3] = 0.16619944;
    0++;
    alloc_bytes(160)[0 << 3] = 0.0344603;
    0++;
    alloc_bytes(160)[0 << 3] = -0.007765406;
    0++;
    alloc_bytes(160)[0 << 3] = -0.12154534;
    0++;
    alloc_bytes(160)[0 << 3] = -0.012027174000000002;
    0++;
    alloc_bytes(160)[0 << 3] = 0.13121278;
    0++;
    alloc_bytes(160)[0 << 3] = 0.04801520000000001;
    0++;
    alloc_bytes(160)[0 << 3] = 0.16069674;
    0++;
    alloc_bytes(160)[0 << 3] = -0.0961938;
    0++;
    alloc_bytes(160)[0 << 3] = 0.06687308;
    0++;
    alloc_bytes(160)[0 << 3] = -0.14601406;
    0++;
    alloc_bytes(160)[0 << 3] = -0.09567904;
    0++;
    alloc_bytes(160)[0 << 3] = -0.11201060000000002;
    0++;
    alloc_bytes(160)[0 << 3] = -0.02477624;
    0++;
    alloc_bytes(160)[0 << 3] = -0.19326798;
    0++;
    // allocF64@57
    this.points_Poisson10 = allocF64(alloc_bytes(160), 20);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    // allocF64@57
    this.points_Rotated4_Helix2 = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    // allocF64@57
    this.points_Rotated4_Helix = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.37;
    0++;
    alloc_bytes(64)[0 << 3] = -0.37;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    // allocF64@57
    this.points_Rotated4 = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.25;
    0++;
    alloc_bytes(64)[0 << 3] = -0.25;
    0++;
    alloc_bytes(64)[0 << 3] = 0.25;
    0++;
    alloc_bytes(64)[0 << 3] = 0.25;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = -0.12;
    0++;
    alloc_bytes(64)[0 << 3] = 0.12;
    0++;
    // allocF64@57
    this.points_SkewButterfly = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = -0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    alloc_bytes(128)[0 << 3] = 0.2;
    0++;
    // allocF64@57
    this.points_Uniform4_DoubleHelix = allocF64(alloc_bytes(128), 16);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    // allocF64@57
    this.points_Uniform4_Helix = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    alloc_bytes(64)[0 << 3] = -0.2;
    0++;
    alloc_bytes(64)[0 << 3] = 0.2;
    0++;
    // allocF64@57
    this.points_Uniform4 = allocF64(alloc_bytes(64), 8);
    // alloc_bytes@14396
    alloc_bytes(32)[0 << 3] = -0.2;
    0++;
    alloc_bytes(32)[0 << 3] = -0.2;
    0++;
    alloc_bytes(32)[0 << 3] = 0.2;
    0++;
    alloc_bytes(32)[0 << 3] = 0.2;
    0++;
    // allocF64@57
    this.points_Uniform2 = allocF64(alloc_bytes(32), 4);
    // alloc_bytes@14396
    alloc_bytes(16)[0 << 3] = 0;
    0++;
    alloc_bytes(16)[0 << 3] = 0;
    0++;
    // allocF64@57
    this.points_Still = allocF64(alloc_bytes(16), 2);
    // resize@185
    this.points_Halton_2_3_x8.resize(8);
    // initializeHalton_2_3@34302
    this.initializeHalton_2_3(this.points_Halton_2_3_x8);
    // resize@185
    this.points_Halton_2_3_x16.resize(16);
    // initializeHalton_2_3@34302
    this.initializeHalton_2_3(this.points_Halton_2_3_x16);
    // resize@185
    this.points_Halton_2_3_x32.resize(32);
    // initializeHalton_2_3@34302
    this.initializeHalton_2_3(this.points_Halton_2_3_x32);
    // resize@185
    this.points_Halton_2_3_x256.resize(256);
    // initializeHalton_2_3@34302
    this.initializeHalton_2_3(this.points_Halton_2_3_x256);
  }

  function getSeq(_: <none>): hl.types.ArrayBytes_Float {
    if (pattern != null) {
      if (pattern.length == 14) {
        // string_compare@2484
      }
    }
    if (string_compare(pattern.bytes, "Halton_2_3_x16", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 15) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Halton_2_3_x256", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Halton_2_3_x32", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Halton_2_3_x8", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 11) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "MotionPerp2", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 12) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "MotionVPerp2", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 9) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Pentagram", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 9) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Poisson10", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Rotated4", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Rotated4_Helix", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 15) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Rotated4_Helix2", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "SkewButterfly", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Still", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Uniform2", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Uniform4", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Uniform4_DoubleHelix", pattern.length) != 0) {
      if (pattern != null) {
        if (pattern.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(pattern.bytes, "Uniform4_Helix", pattern.length) != 0) {
      return null;
      return this.points_Halton_2_3_x16;
      return this.points_Halton_2_3_x256;
      return this.points_Halton_2_3_x32;
      return this.points_Halton_2_3_x8;
      return this.points_MotionPerp2;
      return this.points_MotionVPerp2;
      return this.points_Pentagram;
      return this.points_Poisson10;
      return this.points_Rotated4;
      return this.points_Rotated4_Helix;
      return this.points_Rotated4_Helix2;
      return this.points_SkewButterfly;
      return this.points_Still;
      return this.points_Uniform2;
      return this.points_Uniform4;
      return this.points_Uniform4_DoubleHelix;
    }
    return this.points_Uniform4_Helix;
  }

  function update() {
    if (this.curPattern != null) {
      if (this.curPattern.length == 14) {
        // string_compare@2484
      }
    }
    if (string_compare(this.curPattern.bytes, "Halton_2_3_x16", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 15) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Halton_2_3_x256", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Halton_2_3_x32", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Halton_2_3_x8", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 11) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "MotionPerp2", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 12) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "MotionVPerp2", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 9) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Pentagram", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 9) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Poisson10", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Rotated4", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 14) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Rotated4_Helix", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 15) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Rotated4_Helix2", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 13) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "SkewButterfly", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Still", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Uniform2", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Uniform4", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 20) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.curPattern.bytes, "Uniform4_DoubleHelix", this.curPattern.length) != 0) {
      if (this.curPattern != null) {
        if (this.curPattern.length == 14) {
          // string_compare@2484
        }
      }
    }
    var seq = if (string_compare(this.curPattern.bytes, "Uniform4_Helix", this.curPattern.length) != 0) {
      null;
    } else {
      seq = this.points_Halton_2_3_x16;
      seq = this.points_Halton_2_3_x256;
      seq = this.points_Halton_2_3_x32;
      seq = this.points_Halton_2_3_x8;
      seq = this.points_MotionPerp2;
      seq = this.points_MotionVPerp2;
      seq = this.points_Pentagram;
      seq = this.points_Poisson10;
      seq = this.points_Rotated4;
      seq = this.points_Rotated4_Helix;
      seq = this.points_Rotated4_Helix2;
      seq = this.points_SkewButterfly;
      seq = this.points_Still;
      seq = this.points_Uniform2;
      seq = this.points_Uniform4;
      seq = this.points_Uniform4_DoubleHelix;
      this.points_Uniform4_Helix;
    };
    if (seq == null) {
      return;
    }
    this.activeIndex = this.activeIndex + 1;
    this.activeIndex = this.activeIndex % seq.length;
    // sample@34299
    var newSample = this.sample(seq, this.activeIndex);
    this.prevSample.x = this.curSample.x;
    this.prevSample.y = this.curSample.y;
    this.curSample.x = newSample.x;
    this.curSample.y = newSample.y;
  }

  function sample(index: hl.types.ArrayBytes_Float, _: Int): h2d.col.PointImpl {
    var n = pattern.length / 2;
    var i = index % n;
    if (pattern.length <= 2 * i) {
    }
    var x = this.patternScale * pattern.bytes[2 * i << 3];
    if (pattern.length <= 2 * i + 1) {
    }
    var y = this.patternScale * pattern.bytes[2 * i + 1 << 3];
    return new h2d.col.PointImpl@447(x, y);
  }

  function transformPattern(theta: hl.types.ArrayBytes_Float, scale: Float, _: Float) {
    // math_cos@16700
    var cs = math_cos(theta);
    // math_sin@16701
    var sn = math_sin(theta);
    var i = 0;
    var j = 1;
    while (i != seq.length) {
      if (seq.length <= i) {
      }
      var x = scale * seq.bytes[i << 3];
      if (seq.length <= j) {
      }
      var y = scale * seq.bytes[j << 3];
      if (seq.length <= i) {
        // __expand@196
        seq.__expand(i);
      }
      seq.bytes[i << 3] = x * cs - y * sn;
      if (seq.length <= j) {
        // __expand@196
        seq.__expand(j);
      }
      seq.bytes[j << 3] = x * sn + y * cs;
      i = i + 2;
      j = j + 2;
    }
  }

  function haltonSeq(index: Int, _: other): Float {
    index = if (index == null) {
      1;
    } else {
      index;
    };
    var r = 0;
    var f = 1;
    var i = index;
    while (i > 0) {
      f = f / prime;
      r = r + f * i % prime;
      // math_floor@619
      i = math_floor(i / prime);
    }
    return r;
  }

  function initializeHalton_2_3(_: hl.types.ArrayBytes_Float) {
    var sampleCount = seq.length / 2;
    while (sampleCount > 0) {
      var i = 0;
      i++;
      // haltonSeq@34301
      var u = this.haltonSeq(2, i + 1) - 0.5;
      // haltonSeq@34301
      var v = this.haltonSeq(3, i + 1) - 0.5;
      if (seq.length <= 2 * i) {
        // __expand@196
        seq.__expand(2 * i);
      }
      seq.bytes[2 * i << 3] = u;
      if (seq.length <= 2 * i + 1) {
        // __expand@196
        seq.__expand(2 * i + 1);
      }
      seq.bytes[2 * i + 1 << 3] = v;
    }
  }
}

