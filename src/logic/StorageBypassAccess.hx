// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$StorageBypassAccess extends hl.Class {

  dynamic function __constructor__(_: other) {
    inventoryCount = if (inventoryCount == null) {
      false;
    } else {
      inventoryCount;
    };
    this.inventoryCount = inventoryCount;
  }
}

class logic.StorageBypassAccess {
  var inventoryCount: Bool;
  var : other;

  static function __constructor__(inventoryCount: logic.StorageBypassAccess, _: other) {
    inventoryCount = if (inventoryCount == null) {
      false;
    } else {
      inventoryCount;
    };
    this.inventoryCount = inventoryCount;
  }

  function getContent(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var content = <none>(alloc_array([missing expr], 0));
    while ($Data.item.all.length > 0) {
      reg11++;
      if ($Data.item.all.length <= 0) {
        var i = null;
      }
      i = $Data.item.all.array[0];
      if (i.id == null) {
      }
      // getCache@17608
      if (this.inventoryCount) {
        if (i.id == null) {
        }
        // getCache@17608
        // consumableCount@7141
      }
      // push@64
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

