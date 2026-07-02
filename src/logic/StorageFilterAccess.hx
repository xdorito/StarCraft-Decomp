// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$StorageFilterAccess extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.validItems = list;
  }
}

class logic.StorageFilterAccess {
  var validItems: hl.types.ArrayObj;
  var : other;

  static function __constructor__(list: logic.StorageFilterAccess, _: hl.types.ArrayObj) {
    this.validItems = list;
  }

  function getContent(): hl.types.ArrayObj {
    var content = _hx_new();
    while ($Data.item.all.length > 0) {
      reg8++;
      if ($Data.item.all.length <= 0) {
        var i = null;
      }
      i = $Data.item.all.array[0];
      // contains@73
      if (this.validItems.contains(i.id)) {
        if (i.id == null) {
        }
        // getCache@17608
        // add@20254
        add(content, getCache(i.id), null);
      }
    }
    // sortByName@21688
    sortByName(content);
    return content;
  }

  function clear() {}

  function store(count: st.ItemBase, _: other) {
    count = if (count == null) {
      1;
    } else {
      count;
    };
  }

  function storableCount(_: st.ItemBase): Int {
    return 99999;
  }

  function consume(count: st.ItemBase, _: other) {
    count = if (count == null) {
      1;
    } else {
      count;
    };
  }

  function consumableCount(_: st.ItemBase): Int {
    return 99999;
  }

  function update(_: st.ItemBase) {}

  function getCapacities(): other {
    return {count: 1, current: 1, max: 9999};
  }
}

