// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.ArrayExtensions_sortDesc_Float {

  static function sortDesc(array: hl.types.ArrayBytes_Float, field: Function) {
    while (true) {
      while (array.length - 1 > 0) {
        reg7++;
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
        }
        if (array.length <= 0 + 1) {
        }
        if (array.length <= 0) {
          // __expand@196
          array.__expand(0);
        }
        array.bytes[0 << 3] = array.bytes[0 + 1 << 3];
        if (array.length <= 0 + 1) {
          // __expand@196
          array.__expand(0 + 1);
        }
        array.bytes[0 + 1 << 3] = array.bytes[0 << 3];
      }
    }
  }
}

