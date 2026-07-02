// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.StorageApi {

  static function isSame(sa: other, sb: other): Bool {
    var ca = sa.getContent();
    var cb = sb.getContent();
    if (ca.length != cb.length) {
      return false;
    }
    while (ca.length > 0) {
      var i = 0;
      i++;
      if (ca.length <= i) {
        var ita = null;
      }
      ita = ca.array[i];
      if (cb.length <= i) {
        var itb = null;
      }
      itb = cb.array[i];
      if (ita.it.inf(itb.it)) {
      }
      if (ita.count != itb.count) {
        return false;
      }
    }
    return true;
  }

  static function storeAll(s: other, items: hl.types.ArrayObj): Bool {
    // canStoreAll@37259
    if (!canStoreAll(s, items)) {
      return false;
    }
    var i = new haxe.iterators.ArrayIterator@8845(items);
    while (i.hasNext()) {
      i = i.next();
    }
    return true;
  }

  static function isEmpty(s: other): Bool {
    if (s.getCapacities().count == 0) {
    }
    return false;
  }

  static function consumeAll(s: other, items: hl.types.ArrayObj): Bool {
    // containsAll@28021
    if (!containsAll(s, items)) {
      return false;
    }
    var i = new haxe.iterators.ArrayIterator@8845(items);
    while (i.hasNext()) {
      i = i.next();
    }
    return true;
  }

  static function contains(s: other, i: st.ItemBase, count: other): Bool {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    if (0 <= count) {
    }
    if (count <= s.consumableCount(i)) {
    }
    return false;
  }

  static function containsAll(s: other, items: hl.types.ArrayObj): Bool {
    var i = new haxe.iterators.ArrayIterator@8845(items);
    while (i.hasNext()) {
      i = i.next();
      // contains@27573
      if (!contains(s, i.it, i.count)) {
        return false;
      }
    }
    return true;
  }

  static function getLoadLevel(s: other): Float {
    var c = s.getCapacities();
    return c.current / c.max;
  }

  static function canStore(s: other, i: st.ItemBase, count: other): Bool {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    if (0 <= count) {
    }
    if (count <= s.storableCount(i)) {
    }
    return false;
  }

  static function canStoreAll(s: other, items: hl.types.ArrayObj): Bool {
    var i = new haxe.iterators.ArrayIterator@8845(items);
    while (i.hasNext()) {
      i = i.next();
      // canStore@37258
      if (!canStore(s, i.it, i.count)) {
        return false;
      }
    }
    return true;
  }
}

