// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit._Select.EntriesOrStrings_Impl_ {

  static function fromStringArray(strings: hl.types.ArrayObj): hl.types.ArrayObj {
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

  static function _hx_new(i: hl.types.ArrayObj): hl.types.ArrayObj {
    return i;
  }
}

