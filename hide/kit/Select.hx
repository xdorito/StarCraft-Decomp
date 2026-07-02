// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Select extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, entries: <none>, _: hl.types.ArrayObj) {
    // __constructor__@24738
    __constructor__(this, parent, id);
    this.entries = entries;
  }
}

class hide.kit._Select.$EntriesOrStrings_Impl_ extends hl.Class {

  dynamic function fromStringArray(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (strings.length > 0) {
      if (strings.length <= 0) {
        var string = null;
      }
      string = strings.array[0];
      0++;
      new dynobj@10325()["value"] = string;
      new dynobj@10325()["label"] = string;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function _hx_new(): hl.types.ArrayObj {
    return i;
  }
}

class hide.kit.Select extends hide.kit.Widget {
  var entries: hl.types.ArrayObj;

  static function __constructor__(parent: hide.kit.Select, id: hide.kit.Element, entries: <none>, _: hl.types.ArrayObj) {
    // __constructor__@24738
    __constructor__(this, parent, id);
    this.entries = entries;
  }

  function setEntries(_: hl.types.ArrayObj) {
    this.entries = entries;
    // set_value@24714
    // syncValueUI@24761
    this.syncValueUI();
  }

  function makeInput(): h2d.Object {
    return null;
  }

  function syncValueUI() {}

  function getDefaultFallback(): Dynamic {
    return null;
  }

  function stringToValue(_: <none>): Dynamic {
    while (this.entries.length > 0) {
      if (this.entries.length <= 0) {
        var entry = null;
      }
      entry = this.entries.array[0];
      0++;
      // print@16673
      if (print(entry.value, null, null) == obj) {
        return entry.value;
      }
    }
    return null;
  }
}

