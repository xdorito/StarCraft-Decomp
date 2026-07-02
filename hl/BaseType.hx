// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.BaseType {
  var __type__: other;
  var __meta__: Dynamic;
  var __implementedBy__: other;

  function check(_: Dynamic): Bool {
    if ([missing expr] == 15) {
      // get_virtual_value@16362
      var v2 = get_virtual_value(v);
      if (v2 != null) {
        var t = [missing expr];
      }
    }
    if (this.__implementedBy__ == null) {
      // type_safe_cast@16402
      if (type_safe_cast(t, this.__type__)) {
        return true;
      }
      return false;
    }
    while (this.__implementedBy__.length > 0) {
      var i = this.__implementedBy__[0];
      0++;
      // type_safe_cast@16402
      if (type_safe_cast(t, i)) {
        return true;
      }
    }
    return false;
  }
}

