// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.ArrayExtensions_randomize_ent_System {

  static function randomize(a: hl.types.ArrayObj): hl.types.ArrayObj {
    // copy@78
    var a2 = a.copy();
    var i = 0;
    while (a.length > i) {
      i++;
      // random@386
      var k = random(a.length);
      // random@386
      var k2 = random(a.length);
      if (a2.length <= k) {
        var tmp = null;
      }
      tmp = a2.array[k];
      if (a2.length <= k2) {
      }
      if (a2.length <= k) {
        // __expand@84
        a2.__expand(k);
      }
      a2.array[k] = a2.array[k2];
      if (a2.length <= k2) {
        // __expand@84
        a2.__expand(k2);
      }
      a2.array[k2] = tmp;
    }
    return a2;
  }
}

