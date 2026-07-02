// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $ValueType extends hl.Enum {
  var TBool: other;
  var TFloat: other;
  var TFunction: other;
  var TInt: other;
  var TInt64: other;
  var TNull: other;
  var TObject: other;
  var TUnknown: other;

  dynamic function TEnum(): other {
    return TEnum(reg0);
  }

  dynamic function TClass(): other {
    return TClass(reg0);
  }
}

class $Type extends hl.Class {

  dynamic function createInstance(args: hl.types.ArrayDyn): Dynamic {
    var t = cl.__type__;
    if (t == [missing expr]) {
      return new hl.types.ArrayDyn@122();
    }
    // alloc_obj@16352
    var o = alloc_obj(t);
    if (cl.__constructor__ != null) {
      // no_closure@16369
      var v = no_closure(cl.__constructor__);
      // copy@573
      args = args.copy();
      // unshift@567
      args.unshift(o);
      // callMethod@16370
    }
    return o;
  }

  dynamic function loadClass(t: other, name: hl.Bytes): hl.Class {
    // type_get_global@16351
    var c = type_get_global(t);
    if (c != null) {
      return c;
    }
    // sys_resolve_type@16356
    c = sys_resolve_type(t, ct);
    if (c == null) {
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Imported type '" + string(name) + "' could not be resolved")
    }
    // type_set_global@16353
    // register@16354
    register(name, c);
    return c;
  }

  dynamic function getEnum(): hl.BaseType {
    if ([missing expr] == 18) {
      // type_get_global@16351
      return type_get_global([missing expr]);
    }
    return null;
  }

  dynamic function getClassFields(): hl.types.ArrayObj {
    // obj_fields@16376
    var fields = obj_fields(c);
    // alloc_array@333
    // <none>@334
    fields = <none>(alloc_array([missing expr], 0));
    while (fields.length > 0) {
      var f = fields[0];
      0++;
    }
    return fields;
  }

  dynamic function resolveClass(): hl.Class {
    // hbget@16367
    var t = hbget([missing expr], name.bytes);
    if (t != null) {
      // isOfType@387
    }
    if (!isOfType(t, hl.Class)) {
      return null;
    }
    return t;
  }

  dynamic function register(t: hl.BaseType) {
    // hbset@16361
    hbset([missing expr], b, t);
  }

  dynamic function typeof(): other {
    switch ([missing expr]) {
      default:
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        if (v == v) {
          return [unknown enum variant];
        }
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        // getClass@15771
        var c = getClass(v);
        if (c != hl.BaseType) {
        }
        if (c == null) {
          return [unknown enum variant];
        }
        return TClass(c);
        // get_virtual_value@16362
        v = get_virtual_value(v);
        if (v == null) {
          return [unknown enum variant];
        }
        // typeof@15985
        return typeof(v);
        return [unknown enum variant];
        // getEnum@16363
        return TEnum(getEnum(v));
    }
  }

  dynamic function getSuperClass(): hl.Class {
    // type_super@16365
    var t = type_super(c.__type__);
    if (t == [missing expr]) {
      return null;
    }
    // type_get_global@16351
    return type_get_global(t);
  }

  dynamic function getClass(): hl.Class {
    if ([missing expr] == 15) {
      // get_virtual_value@16362
      o = get_virtual_value(o);
      var t = [missing expr];
    }
    if ([missing expr] == 11) {
      // type_get_global@16351
      return type_get_global(t);
    }
    return null;
  }

  dynamic function enumParameters(): hl.types.ArrayDyn {
    if (e == null) {
    }
    // enum_parameters@16380
    var arr = enum_parameters(e);
    // <none>@334
    return <none>(arr);
  }

  dynamic function allEnums(): hl.types.ArrayDyn {
    var en = e;
    // alloc_array@333
    // <none>@334
    // alloc@626
    var out = alloc(<none>(alloc_array([missing expr], 0)), true);
    while (en.__evalues__.length > 0) {
      var i = 0;
      i++;
      var v = en.__evalues__[i];
      if (v != null) {
        // push@559
      }
    }
    return out;
  }

  dynamic function getClassName(): <none> {
    return c.__name__;
  }

  dynamic function createEnum(constr: <none>, params: hl.types.ArrayDyn): Dynamic {
    var en = e;
    // hbget@16367
    var idx = hbget(en.__emap__, constr.bytes);
    if (idx == null) {
      // __add__@21
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Unknown enum constructor " + en.__ename__ + "." + constr)
    }
    // createEnumIndex@16371
    return createEnumIndex(e, idx, params);
  }

  dynamic function createEmptyInstance(): Dynamic {
    // alloc_obj@16352
    return alloc_obj(cl.__type__);
  }

  dynamic function initClass(t: other, name: hl.Bytes): hl.Class {
    // type_get_global@16351
    var c = type_get_global(t);
    if (c != null) {
      return c;
    }
    // alloc_obj@16352
    c = alloc_obj(ct);
    // type_set_global@16353
    c.__type__ = t;
    return c;
  }

  dynamic function resolveEnum(): hl.BaseType {
    // hbget@16367
    var t = hbget([missing expr], name.bytes);
    if (t != null) {
      // isOfType@387
    }
    if (!isOfType(t, hl.$Enum)) {
      return null;
    }
    return t;
  }

  dynamic function init(): Bool {
    if ([missing expr] != null) {
      return false;
    }
    return true;
  }

  dynamic function getEnumConstructs(): hl.types.ArrayObj {
    e = e;
    // copy@78
    return e.__constructs__.copy();
  }

  dynamic function getInstanceFields(): hl.types.ArrayObj {
    // type_instance_fields@16374
    var fields = type_instance_fields(c.__type__);
    // alloc_array@333
    // <none>@334
    while (fields.length > 0) {
      var f = fields[0];
      0++;
    }
    return <none>(alloc_array(c.__type__, 0));
  }

  dynamic function createEnumIndex(index: Int, params: hl.types.ArrayDyn): Dynamic {
    e = e;
    if (0 <= index) {
    }
    if (e.__constructs__.length <= index) {
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Invalid enum index " + e.__ename__ + "." + index)
    }
    if (params != null) {
      // get_length@552
    }
    if (params.get_length() == 0) {
      var v = if (e.__evalues__.length <= reg4) {
        null;
      } else {
        e.__evalues__[reg4];
      };
      if (v == null) {
        // __add__@21
        // __add__@21
        if (e.__constructs__.length <= reg4) {
        }
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Constructor " + e.__ename__ + "." + e.__constructs__.array[reg4] + " takes parameters")
      }
      return thrown("Constructor " + e.__ename__ + "." + e.__constructs__.array[reg4] + " takes parameters");
    }
    var a = params;
    if (!a.array.<field17>()) {
      // alloc_array@333
      var narr = alloc_array([missing expr], a.array.length);
      while (a.array.length > 0) {
        var i = 0;
        i++;
        narr[i] = a.array.length(i);
      }
    } else {
      var aobj = a.array;
      narr = aobj.array;
    }
    // alloc_enum_dyn@16372
    v = alloc_enum_dyn(e.__type__, reg4, narr, a.array.length);
    if (v == null) {
      // __add__@21
      // __add__@21
      if (e.__constructs__.length <= reg4) {
      }
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Constructor " + e.__ename__ + "." + e.__constructs__.array[reg4] + " does not takes " + narr.length + " parameters")
    }
    return v;
  }

  dynamic function getEnumName(): <none> {
    e = e;
    return e.__ename__;
  }

  dynamic function enumIndex(): Int {
    return e.constructorIndex;
  }

  dynamic function enumConstructor(): <none> {
    // getEnum@16363
    var en = getEnum(e);
    // enumIndex@16379
    if (en.__constructs__.length <= enumIndex(e)) {
    }
    return en.__constructs__.array[enumIndex(e)];
  }

  dynamic function initEnum(t: other): hl.Enum {
    // type_get_global@16351
    var e = type_get_global(t);
    if (e != null) {
      return e;
    }
    // alloc_obj@16352
    e = alloc_obj(et);
    e.__type__ = t;
    // type_enum_values@16358
    e.__evalues__ = type_enum_values(t);
    // type_name@16359
    if (type_name(t) == null) {
    }
    while ([missing expr].length > 0) {
      var i = 0;
      i++;
      var name = [missing expr][i];
    }
    return e;
  }
}

class Type {

  static function createInstance(cl: hl.Class, args: hl.types.ArrayDyn): Dynamic {
    var t = cl.__type__;
    if (t == [missing expr]) {
      return new hl.types.ArrayDyn@122();
    }
    // alloc_obj@16352
    var o = alloc_obj(t);
    if (cl.__constructor__ != null) {
      // no_closure@16369
      var v = no_closure(cl.__constructor__);
      // copy@573
      args = args.copy();
      // unshift@567
      args.unshift(o);
      // callMethod@16370
    }
    return o;
  }

  static function loadClass(ct: other, t: other, name: hl.Bytes): hl.Class {
    // type_get_global@16351
    var c = type_get_global(t);
    if (c != null) {
      return c;
    }
    // sys_resolve_type@16356
    c = sys_resolve_type(t, ct);
    if (c == null) {
      // string@388
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Imported type '" + string(name) + "' could not be resolved")
    }
    // type_set_global@16353
    // register@16354
    register(name, c);
    return c;
  }

  static function getEnum(o: Dynamic): hl.BaseType {
    if ([missing expr] == 18) {
      // type_get_global@16351
      return type_get_global([missing expr]);
    }
    return null;
  }

  static function getClassFields(c: hl.Class): hl.types.ArrayObj {
    // obj_fields@16376
    var fields = obj_fields(c);
    // alloc_array@333
    // <none>@334
    fields = <none>(alloc_array([missing expr], 0));
    while (fields.length > 0) {
      var f = fields[0];
      0++;
    }
    return fields;
  }

  static function resolveClass(name: <none>): hl.Class {
    // hbget@16367
    var t = hbget([missing expr], name.bytes);
    if (t != null) {
      // isOfType@387
    }
    if (!isOfType(t, hl.Class)) {
      return null;
    }
    return t;
  }

  static function register(b: hl.Bytes, t: hl.BaseType) {
    // hbset@16361
    hbset([missing expr], b, t);
  }

  static function typeof(v: Dynamic): other {
    switch ([missing expr]) {
      default:
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        if (v == v) {
          return [unknown enum variant];
        }
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        // getClass@15771
        var c = getClass(v);
        if (c != hl.BaseType) {
        }
        if (c == null) {
          return [unknown enum variant];
        }
        return TClass(c);
        // get_virtual_value@16362
        v = get_virtual_value(v);
        if (v == null) {
          return [unknown enum variant];
        }
        // typeof@15985
        return typeof(v);
        return [unknown enum variant];
        // getEnum@16363
        return TEnum(getEnum(v));
    }
  }

  static function getSuperClass(c: hl.Class): hl.Class {
    // type_super@16365
    var t = type_super(c.__type__);
    if (t == [missing expr]) {
      return null;
    }
    // type_get_global@16351
    return type_get_global(t);
  }

  static function getClass(o: Dynamic): hl.Class {
    if ([missing expr] == 15) {
      // get_virtual_value@16362
      o = get_virtual_value(o);
      var t = [missing expr];
    }
    if ([missing expr] == 11) {
      // type_get_global@16351
      return type_get_global(t);
    }
    return null;
  }

  static function enumParameters(e: Dynamic): hl.types.ArrayDyn {
    if (e == null) {
    }
    // enum_parameters@16380
    var arr = enum_parameters(e);
    // <none>@334
    return <none>(arr);
  }

  static function allEnums(e: hl.BaseType): hl.types.ArrayDyn {
    var en = e;
    // alloc_array@333
    // <none>@334
    // alloc@626
    var out = alloc(<none>(alloc_array([missing expr], 0)), true);
    while (en.__evalues__.length > 0) {
      var i = 0;
      i++;
      var v = en.__evalues__[i];
      if (v != null) {
        // push@559
      }
    }
    return out;
  }

  static function getClassName(c: hl.Class): <none> {
    return c.__name__;
  }

  static function createEnum(e: hl.BaseType, constr: <none>, params: hl.types.ArrayDyn): Dynamic {
    var en = e;
    // hbget@16367
    var idx = hbget(en.__emap__, constr.bytes);
    if (idx == null) {
      // __add__@21
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Unknown enum constructor " + en.__ename__ + "." + constr)
    }
    // createEnumIndex@16371
    return createEnumIndex(e, idx, params);
  }

  static function createEmptyInstance(cl: hl.Class): Dynamic {
    // alloc_obj@16352
    return alloc_obj(cl.__type__);
  }

  static function initClass(ct: other, t: other, name: hl.Bytes): hl.Class {
    // type_get_global@16351
    var c = type_get_global(t);
    if (c != null) {
      return c;
    }
    // alloc_obj@16352
    c = alloc_obj(ct);
    // type_set_global@16353
    c.__type__ = t;
    return c;
  }

  static function resolveEnum(name: <none>): hl.BaseType {
    // hbget@16367
    var t = hbget([missing expr], name.bytes);
    if (t != null) {
      // isOfType@387
    }
    if (!isOfType(t, hl.$Enum)) {
      return null;
    }
    return t;
  }

  static function init(): Bool {
    if ([missing expr] != null) {
      return false;
    }
    return true;
  }

  static function getEnumConstructs(e: hl.BaseType): hl.types.ArrayObj {
    e = e;
    // copy@78
    return e.__constructs__.copy();
  }

  static function getInstanceFields(c: hl.Class): hl.types.ArrayObj {
    // type_instance_fields@16374
    var fields = type_instance_fields(c.__type__);
    // alloc_array@333
    // <none>@334
    while (fields.length > 0) {
      var f = fields[0];
      0++;
    }
    return <none>(alloc_array(c.__type__, 0));
  }

  static function createEnumIndex(e: hl.BaseType, index: Int, params: hl.types.ArrayDyn): Dynamic {
    e = e;
    if (0 <= index) {
    }
    if (e.__constructs__.length <= index) {
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Invalid enum index " + e.__ename__ + "." + index)
    }
    if (params != null) {
      // get_length@552
    }
    if (params.get_length() == 0) {
      var v = if (e.__evalues__.length <= reg4) {
        null;
      } else {
        e.__evalues__[reg4];
      };
      if (v == null) {
        // __add__@21
        // __add__@21
        if (e.__constructs__.length <= reg4) {
        }
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Constructor " + e.__ename__ + "." + e.__constructs__.array[reg4] + " takes parameters")
      }
      return thrown("Constructor " + e.__ename__ + "." + e.__constructs__.array[reg4] + " takes parameters");
    }
    var a = params;
    if (!a.array.<field17>()) {
      // alloc_array@333
      var narr = alloc_array([missing expr], a.array.length);
      while (a.array.length > 0) {
        var i = 0;
        i++;
        narr[i] = a.array.length(i);
      }
    } else {
      var aobj = a.array;
      narr = aobj.array;
    }
    // alloc_enum_dyn@16372
    v = alloc_enum_dyn(e.__type__, reg4, narr, a.array.length);
    if (v == null) {
      // __add__@21
      // __add__@21
      if (e.__constructs__.length <= reg4) {
      }
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Constructor " + e.__ename__ + "." + e.__constructs__.array[reg4] + " does not takes " + narr.length + " parameters")
    }
    return v;
  }

  static function getEnumName(e: hl.BaseType): <none> {
    e = e;
    return e.__ename__;
  }

  static function enumIndex(e: Dynamic): Int {
    return e.constructorIndex;
  }

  static function enumConstructor(e: Dynamic): <none> {
    // getEnum@16363
    var en = getEnum(e);
    // enumIndex@16379
    if (en.__constructs__.length <= enumIndex(e)) {
    }
    return en.__constructs__.array[enumIndex(e)];
  }

  static function initEnum(et: other, t: other): hl.Enum {
    // type_get_global@16351
    var e = type_get_global(t);
    if (e != null) {
      return e;
    }
    // alloc_obj@16352
    e = alloc_obj(et);
    e.__type__ = t;
    // type_enum_values@16358
    e.__evalues__ = type_enum_values(t);
    // type_name@16359
    if (type_name(t) == null) {
    }
    while ([missing expr].length > 0) {
      var i = 0;
      i++;
      var name = [missing expr][i];
    }
    return e;
  }
}

