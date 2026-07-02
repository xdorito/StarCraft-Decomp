// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib._Tools.$SignSerializer extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    // __constructor__@16330
    __constructor__(this);
    if (ignored != null) {
      this.ignoredFields = new haxe.ds.StringMap@137();
      while (ignored.length > 0) {
        if (ignored.length <= 0) {
          var f = null;
        }
        f = ignored.array[0];
        0++;
        // set@533
        this.ignoredFields.set(f, true);
      }
    }
  }
}

// <failed to decompile class lib.$Tools>

class lib._Tools.SignSerializer extends haxe.Serializer {
  var ignoredFields: haxe.ds.StringMap;

  static function __constructor__(ignored: lib._Tools.SignSerializer, _: hl.types.ArrayObj) {
    // __constructor__@16330
    __constructor__(this);
    if (ignored != null) {
      this.ignoredFields = new haxe.ds.StringMap@137();
      while (ignored.length > 0) {
        if (ignored.length <= 0) {
          var f = null;
        }
        f = ignored.array[0];
        0++;
        // set@533
        this.ignoredFields.set(f, true);
      }
    }
  }

  function serializeFields(_: Dynamic) {
    // fields@15986
    var fields = fields(v);
    // closure : dyn_compare@16406
    // sort@68
    fields.sort([Unresolved closure function]);
    while (fields.length > 0) {
      if (fields.length <= 0) {
        var f = null;
      }
      f = fields.array[0];
      0++;
      if (this.ignoredFields != null) {
        // exists@534
        if (this.ignoredFields.exists(f)) {
          continue;
        }
      }
      // field@15987
      v = field(v, f);
      if (v == null) {
        continue;
      }
      // isOfType@387
      if (isOfType(v, hl.BaseType)) {
        v = v;
      }
      // serializeString@16325
      this.serializeString(f);
      // serialize@16328
      this.serialize(v);
    }
    // add@377
    this.buf.add("g");
  }
}

static function <none>(_: Function, _: Int, _: Bool) {
  reg0(reg1, reg2);
}

static function <none>(_: h2d.Tile, _: <none>): h2d.Tile {
  return _;
}

static function <none>(r: other, _: EReg): <none> {
  // matched@608
  var id = reg1.matched(1);
  // matched@608
  // formatHtmlRec@20767
  var content = formatHtmlRec(reg1.matched(2), r.0);
  if (id != null) {
    if (id.length == 11) {
      // string_compare@2484
    }
  }
  if (string_compare(id.bytes, "corpo-price", id.length) != 0) {
    if (id != null) {
      if (id.length == 2) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(id.bytes, "lp", id.length) != 0) {
    if (id != null) {
      if (id.length == 5) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(id.bytes, "price", id.length) != 0) {
    if (id != null) {
      if (id.length == 10) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(id.bytes, "soft-money", id.length) != 0) {
  } else {
    // __add__@21
    // __add__@21
    return "<corpo-price>" + content + " <img src="item/CorpoCredits"/></corpo-price>";
    // __add__@21
    // __add__@21
    return "<lp>" + content + " <img src="item/LicensePoints"/></lp>";
    // match@607
    if (new EReg@256("^([0-9\.])+$", "").match(content)) {
      // parseFloat@390
      var v = parseFloat(content);
      var dec = v * 100 % 100;
      if (reg10 == 0) {
        // ftos@618
        // __alloc__@16
        // __add__@21
      } else {
        // itos@24
        // __alloc__@16
        if (10 > reg10) {
          // itos@24
          // __alloc__@16
          // __add__@21
        } else {
          // itos@24
          // __alloc__@16
          // __add__@21
        }
        // __add__@21
      }
      content = v + "." + reg10;
    }
    // __add__@21
    // __add__@21
    return "<price>" + content + "€</price>";
    // get@532
    var name = $Data.item.byId.get("SoftMoney").name;
    // __add__@21
    // __add__@21
    // __add__@21
    return "<soft-money>" + content + " <img src="icon/SoftMoney"/></soft-money> " + name;
  }
  // __add__@21
  // __add__@21
  // __add__@21
  // __add__@21
  // __add__@21
  // __add__@21
  return "<" + id + ">" + content + "</" + id + ">";
}

static function <none>(reg: EReg): <none> {
  // matched@608
  var id = reg.matched(1);
  if (id != null) {
    if (id.length == 5) {
      // string_compare@2484
    }
  }
  if (string_compare(id.bytes, "FTOil", id.length) != 0) {
    if (id != null) {
      if (id.length == 3) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(id.bytes, "key", id.length) != 0) {
    // resolve@551
    var it = $Data.item.resolve(id, true, null);
    if (it != null) {
      if (it.id == null) {
      } else {
        // getCache@17608
      }
      // formatItem@20770
      return formatItem(getCache(it.id));
    }
    // resolve@551
    var r = $Data.resource.resolve(id, true, null);
    if (r != null) {
      // matched@608
      if (reg.matched(2) == null) {
      }
      // formatResource@20773
      return formatResource(r.id, false);
    }
    // resolve@551
    var p = $Data.permit.resolve(id, true, null);
    if (p != null) {
      // formatPermit@20772
      return formatPermit(p);
    }
    // resolve@551
    var f = $Data.farm.resolve(id, true, null);
    if (f != null) {
      // formatPlant@20771
      return formatPlant(f);
    }
    // __add__@21
    // __add__@21
    return "[" + id + "]";
    // get@532
    // __add__@21
    // __add__@21
    return "<ftoil><img src="icon/FTOil"/>" + $Data.icon.byId.get("FTOil").text + "</ftoil>";
  }
  // matched@608
  // substr@8
  // getKeyCode@4949
  return $Game._inst.getKeyCode(null, reg.matched(3).substr(1, null));
}

static function <none>(r: EReg): <none> {
  // matched@608
  // __add__@21
  // __add__@21
  return "<em>" + r.matched(1) + "</em>";
}

