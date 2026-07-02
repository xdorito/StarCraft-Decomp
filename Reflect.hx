// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $Reflect extends hl.Class {

  dynamic function isEnumValue(): Bool {
    if ([missing expr] == 18) {
    }
    return false;
  }

  dynamic function hasField(field: <none>): Bool {
    if (field == null) {
      return false;
    }
    // hash@346
    var hash = hash(field.bytes);
    // obj_has_field@16385
    return obj_has_field(o, hash);
  }

  dynamic function isObject(): Bool {
    switch ([missing expr]) {
      default:
        return false;
        return true;
    }
  }

  dynamic function getProperty(field: <none>): Dynamic {
    // __add__@21
    // field@15987
    var f = field(o, "get_" + field);
    if (f != null) {
      return f();
    }
    // field@15987
    return field(o, field);
  }

  dynamic function fields(): hl.types.ArrayObj {
    // obj_fields@16376
    var fields = obj_fields(o);
    if (fields == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    while (fields.length > 0) {
      var f = fields[0];
      0++;
    }
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function field(field: <none>): Dynamic {
    if (field == null) {
      return null;
    }
    // hash@346
    var hash = hash(field.bytes);
    // obj_get_field@16383
    return obj_get_field(o, hash);
  }

  dynamic function deleteField(field: <none>): Bool {
    // hash@346
    // obj_delete_field@16386
    return obj_delete_field(o, hash(field.bytes));
  }

  dynamic function setProperty(field: <none>, value: Dynamic) {
    // __add__@21
    // field@15987
    var f = field(o, "set_" + field);
    if (f != null) {
    } else {
      // setField@15989
      setField(o, field, value);
    }
  }

  dynamic function callMethod(func: Dynamic, args: hl.types.ArrayDyn): Dynamic {
    args = args;
    if ([missing expr] != 10) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Invalid function " + string(func))
    }
    var count = args.array.length;
    // type_args_count@16403
    var need = type_args_count([missing expr]);
    var nargs = if (need > count) {
      need;
    } else {
      count;
    };
    // get_closure_value@16388
    var cval = get_closure_value(func);
    if (cval != null) {
      // no_closure@16369
      func = no_closure(func);
      nargs++;
    }
    // alloc_array@333
    var a = alloc_array([missing expr], nargs);
    if (cval == null) {
      while (nargs > 0) {
        var i = 0;
        i++;
        // getDyn@553
        a[i] = args.getDyn(i);
      }
    } else {
      a[0] = cval;
      while (reg16 > 0) {
        i = 0;
        i++;
        // getDyn@553
        a[i + 1] = args.getDyn(i);
      }
    }
    // call_method@16387
    return call_method(func, a);
  }

  dynamic function setField(field: <none>, value: Dynamic) {
    // hash@346
    var hash = hash(field.bytes);
    // obj_set_field@16384
    obj_set_field(o, hash, value);
  }

  dynamic function _makeVarArgs(): Dynamic {
    // closure : <none>@16413
    // make_var_args@16391
    return make_var_args(f.<none>);
  }
}

class Reflect {

  static function isEnumValue(v: Dynamic): Bool {
    if ([missing expr] == 18) {
    }
    return false;
  }

  static function hasField(o: Dynamic, field: <none>): Bool {
    if (field == null) {
      return false;
    }
    // hash@346
    var hash = hash(field.bytes);
    // obj_has_field@16385
    return obj_has_field(o, hash);
  }

  static function isObject(v: Dynamic): Bool {
    switch ([missing expr]) {
      default:
        return false;
        return true;
    }
  }

  static function getProperty(o: Dynamic, field: <none>): Dynamic {
    // __add__@21
    // field@15987
    var f = field(o, "get_" + field);
    if (f != null) {
      return f();
    }
    // field@15987
    return field(o, field);
  }

  static function fields(o: Dynamic): hl.types.ArrayObj {
    // obj_fields@16376
    var fields = obj_fields(o);
    if (fields == null) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    while (fields.length > 0) {
      var f = fields[0];
      0++;
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function field(o: Dynamic, field: <none>): Dynamic {
    if (field == null) {
      return null;
    }
    // hash@346
    var hash = hash(field.bytes);
    // obj_get_field@16383
    return obj_get_field(o, hash);
  }

  static function deleteField(o: Dynamic, field: <none>): Bool {
    // hash@346
    // obj_delete_field@16386
    return obj_delete_field(o, hash(field.bytes));
  }

  static function setProperty(o: Dynamic, field: <none>, value: Dynamic) {
    // __add__@21
    // field@15987
    var f = field(o, "set_" + field);
    if (f != null) {
    } else {
      // setField@15989
      setField(o, field, value);
    }
  }

  static function callMethod(o: Dynamic, func: Dynamic, args: hl.types.ArrayDyn): Dynamic {
    args = args;
    if ([missing expr] != 10) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Invalid function " + string(func))
    }
    var count = args.array.length;
    // type_args_count@16403
    var need = type_args_count([missing expr]);
    var nargs = if (need > count) {
      need;
    } else {
      count;
    };
    // get_closure_value@16388
    var cval = get_closure_value(func);
    if (cval != null) {
      // no_closure@16369
      func = no_closure(func);
      nargs++;
    }
    // alloc_array@333
    var a = alloc_array([missing expr], nargs);
    if (cval == null) {
      while (nargs > 0) {
        var i = 0;
        i++;
        // getDyn@553
        a[i] = args.getDyn(i);
      }
    } else {
      a[0] = cval;
      while (reg16 > 0) {
        i = 0;
        i++;
        // getDyn@553
        a[i + 1] = args.getDyn(i);
      }
    }
    // call_method@16387
    return call_method(func, a);
  }

  static function setField(o: Dynamic, field: <none>, value: Dynamic) {
    // hash@346
    var hash = hash(field.bytes);
    // obj_set_field@16384
    obj_set_field(o, hash, value);
  }

  static function _makeVarArgs(f: Function): Dynamic {
    // closure : <none>@16413
    // make_var_args@16391
    return make_var_args(f.<none>);
  }
}

static function <none>(args: Function, _: other): Dynamic {
  // <none>@334
  // alloc@626
  var arr = alloc(<none>(reg1), true);
  return args(arr);
}

