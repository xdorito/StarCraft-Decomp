// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$StorageApi extends hl.Class {

  dynamic function isSame(sb: other): Bool {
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

  dynamic function storeAll(items: hl.types.ArrayObj): Bool {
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

  dynamic function isEmpty(): Bool {
    if (s.getCapacities().count == 0) {
    }
    return false;
  }

  dynamic function consumeAll(items: hl.types.ArrayObj): Bool {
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

  dynamic function contains(i: st.ItemBase, count: other): Bool {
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

  dynamic function containsAll(items: hl.types.ArrayObj): Bool {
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

  dynamic function getLoadLevel(): Float {
    var c = s.getCapacities();
    return c.current / c.max;
  }

  dynamic function canStore(i: st.ItemBase, count: other): Bool {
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

  dynamic function canStoreAll(items: hl.types.ArrayObj): Bool {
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

