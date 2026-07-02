// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.vlm.$SphericalHarmonic extends hl.Class {

  dynamic function __constructor__(_: Int) {
    // alloc_bytes@14396
    // allocF64@57
    this.coefB = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.coefG = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.coefR = allocF64(alloc_bytes(0), 0);
    this.order = order;
    var coefCount = order * order;
    // alloc_bytes@14396
    // allocF64@57
    var value = 0;
    while (coefCount > value) {
      value++;
      // push@166
    }
    this.coefR = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    value = 0;
    while (reg7 > value) {
      value++;
      // push@166
    }
    this.coefG = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    value = 0;
    while (reg7 > value) {
      value++;
      // push@166
    }
    this.coefB = allocF64(alloc_bytes(0), 0);
  }
}

class hrt.prefab.vlm.SphericalHarmonic {
  var coefR: hl.types.ArrayBytes_Float;
  var coefG: hl.types.ArrayBytes_Float;
  var coefB: hl.types.ArrayBytes_Float;
  var order: Int;

  static function __constructor__(order: hrt.prefab.vlm.SphericalHarmonic, _: Int) {
    // alloc_bytes@14396
    // allocF64@57
    this.coefB = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.coefG = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.coefR = allocF64(alloc_bytes(0), 0);
    this.order = order;
    var coefCount = order * order;
    // alloc_bytes@14396
    // allocF64@57
    var value = 0;
    while (coefCount > value) {
      value++;
      // push@166
    }
    this.coefR = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    value = 0;
    while (reg7 > value) {
      value++;
      // push@166
    }
    this.coefG = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    value = 0;
    while (reg7 > value) {
      value++;
      // push@166
    }
    this.coefB = allocF64(alloc_bytes(0), 0);
  }
}

