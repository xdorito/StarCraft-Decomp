// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.debug.ArrayExtensions {

  static function findIndexOf(arr: hl.types.ArrayDyn, f: Function): Int {
    var index = -1;
    // get_length@552
    while (arr.get_length() > 0) {
      var i = 0;
      i++;
      var v = arr.array(i);
      if (f(v)) {
        index = i;
        break;
      }
    }
    return index;
  }

  static function toggleExist(arr: hl.types.ArrayDyn, elt: Dynamic, b: Bool): Bool {
    // contains@569
    var exists = arr.contains(elt);
    var modified = false;
    if (b) {
    }
    if (!exists) {
      // push@559
      modified = true;
    } else {
      if (!b) {
        if (exists) {
          // remove@570
          modified = true;
        }
      }
    }
    return modified;
  }
}

