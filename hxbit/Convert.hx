// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.$ConvertField extends hl.Class {

  dynamic function __constructor__(from: <none>, to: other, _: other) {
    this.path = path;
    this.from = from;
    this.to = to;
  }
}

class hxbit.$Convert extends hl.Class {
  var convFuns: haxe.ds.StringMap;

  dynamic function registerConverter(f: Function) {
    // set@533
    hxbit.$Convert.convFuns.set(path, f);
  }

  dynamic function sameType(b: other): Bool {
    switch (a.constructorIndex) {
      default:
        if (b.constructorIndex == 10) {
          b = b.0;
          // sameType@5195
          return sameType(a, b);
        }
        // type_enum_eq@16377
        return type_enum_eq(a, b);
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
            return true;
        }
        var ak = a.0;
        var av = a.1;
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            var bk = b.0;
            var bv = b.1;
            // sameType@5195
            if (sameType(ak, bk)) {
              // sameType@5195
            }
            if (sameType(av, bv)) {
            }
            return false;
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
        a = a.0;
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            var fb = b.0;
            var fa = a.0;
            if (fa.length != fb.length) {
              return false;
            }
            while (fa.length > 0) {
              var i = 0;
              i++;
              if (fa.length <= i) {
                a = null;
              }
              a = fa.array[i];
              if (fb.length <= i) {
                b = null;
              }
              b = fb.array[i];
              if (a.name == b.name) {
                if (a.opt == b.opt) {
                  // sameType@5195
                }
              }
              if (!sameType(a.type, b.type)) {
                return false;
              }
            }
            return true;
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
        a = a.0;
        if (b.constructorIndex == 10) {
          b = b.0;
          // sameType@5195
          return sameType(a, b);
        }
        // sameType@5195
        return sameType(a, b);
        a = a.0;
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
        a = a.0;
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            return true;
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
    }
  }

  dynamic function __constructor__(ourSchema: <none>, schema: hxbit.Schema, _: hxbit.Schema) {
    var ourMap = new haxe.ds.StringMap@137();
    while (ourSchema.fieldsNames.length > 0) {
      var i = 0;
      i++;
      if (ourSchema.fieldsNames.length <= i) {
      }
      if (ourSchema.fieldsTypes.length <= i) {
      }
      // set@533
      ourMap.set(ourSchema.fieldsNames.array[i], ourSchema.fieldsTypes.array[i]);
    }
    // alloc_array@333
    // <none>@334
    this.read = <none>(alloc_array([missing expr], 0));
    this.hadCID = !schema.isFinal;
    this.hasCID = !ourSchema.isFinal;
    // resolveClass@16335
    var defClass = resolveClass(classPath);
    var defInst = null;
    if (defClass != null) {
      // createEmptyInstance@16346
      defInst = createEmptyInstance(defClass);
    }
    var map = new haxe.ds.StringMap@137();
    while (schema.fieldsNames.length > 0) {
      i = 0;
      i++;
      if (schema.fieldsNames.length <= i) {
        var fname = null;
      }
      fname = schema.fieldsNames.array[i];
      if (schema.fieldsTypes.length <= i) {
        var oldT = null;
      }
      oldT = schema.fieldsTypes.array[i];
      // get@532
      var newT = ourMap.get(fname);
      var c = new hxbit.ConvertField@11852([missing expr], oldT, newT);
      if (newT != null) {
        // sameType@5195
        if (sameType(oldT, newT)) {
          c.same = true;
        }
        // get@532
        c.conv = hxbit.$Convert.convFuns.get(c.path);
        // field@15987
        // getDefault@5196
        c.defaultValue = getDefault(newT, field(defInst, fname));
      }
      c.index = this.read.length;
      // push@64
      // set@533
      map.set(fname, c);
    }
    // alloc_array@333
    // <none>@334
    this.write = <none>(alloc_array([missing expr], 0));
    while (ourSchema.fieldsNames.length > 0) {
      i = 0;
      i++;
      if (ourSchema.fieldsNames.length <= i) {
        fname = null;
      }
      fname = ourSchema.fieldsNames.array[i];
      if (ourSchema.fieldsTypes.length <= i) {
        newT = null;
      }
      newT = ourSchema.fieldsTypes.array[i];
      // get@532
      c = map.get(fname);
      if (c == null) {
        c = new hxbit.ConvertField@11852(null, null, newT);
        // field@15987
        // getDefault@5196
        c.defaultValue = getDefault(newT, field(defInst, fname));
      }
      c.written = true;
      // push@64
    }
  }

  dynamic function getDefault(defValue: Dynamic): Dynamic {
    switch (t.constructorIndex) {
      default:
        return null;
        if (defValue != null) {
          return defValue;
        }
        return 0;
        if (defValue != null) {
          return defValue;
        }
        return 0;
        if (defValue != null) {
        }
        if (defValue) {
        }
        return false;
        var k = t.0;
        switch (k.constructorIndex) {
          default:
            return new haxe.ds.ObjectMap@347();
            return new haxe.ds.IntMap@344();
            return new haxe.ds.StringMap@137();
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        return alloc(<none>(alloc_array([missing expr], 0)), true);
        t = t.0;
        // getDefault@5196
        return getDefault(t, defValue);
        // alloc_array@333
        // <none>@334
        // alloc@626
        return alloc(<none>(alloc_array([missing expr], 0)), true);
        if (defValue != null) {
          return defValue;
        }
        return 0 << 32 || 0 && haxe._Int64.$Int64_Impl_.MASK;
        if (defValue != null) {
          return defValue;
        }
        return 0;
        t = t.0;
        // getDefault@5196
        return getDefault(t, defValue);
        t = t.0;
        // getDefault@5196
        return getDefault(t, defValue);
    }
  }
}

class hxbit.$TypeConvert extends hl.Class {

  dynamic function __constructor__(classValue: <none>, ourSchema: Dynamic, schema: hxbit.Schema, isStruct: hxbit.Schema, _: Bool) {
    this.isStruct = isStruct;
    this.classValue = classValue;
    // alloc_bytes@14396
    // allocI32@53
    this.reindex = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.constructs = <none>(alloc_array([missing expr], 0));
    while (schema.fieldsNames.length > 0) {
      if (schema.fieldsNames.length <= 0) {
      }
      reg17++;
      var index = 0;
      var name = schema.fieldsNames.array[0];
      var found = false;
      if (schema.fieldsTypes.length <= index) {
        var from = null;
      }
      from = schema.fieldsTypes.array[index];
      if (ourSchema != null) {
        while (ourSchema.fieldsNames.length > 0) {
          if (ourSchema.fieldsNames.length <= 0) {
            var s = null;
          }
          s = ourSchema.fieldsNames.array[0];
          var i = 0;
          i++;
          if (s == name) {
            // push@302
            if (ourSchema.fieldsTypes.length <= i) {
              var to = null;
            }
            to = ourSchema.fieldsTypes.array[i];
            if (to == null) {
              if (from == null) {
                if (i == index) {
                  // push@64
                }
              }
            }
            if (this.constructs.push(null) > 0) {
            }
            // push@64
            found = true;
            break;
          }
        }
      }
      if (!found) {
        // push@302
        if (this.reindex.push(-1) > 0) {
        }
        // push@64
      }
    }
  }
}

class hxbit.Convert {
  var read: hl.types.ArrayObj;
  var write: hl.types.ArrayObj;
  var hasCID: Bool;
  var hadCID: Bool;
  static var convFuns: haxe.ds.StringMap;

  static function registerConverter(path: <none>, f: Function) {
    // set@533
    hxbit.$Convert.convFuns.set(path, f);
  }

  static function sameType(a: other, b: other): Bool {
    switch (a.constructorIndex) {
      default:
        if (b.constructorIndex == 10) {
          b = b.0;
          // sameType@5195
          return sameType(a, b);
        }
        // type_enum_eq@16377
        return type_enum_eq(a, b);
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
            return true;
        }
        var ak = a.0;
        var av = a.1;
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            var bk = b.0;
            var bv = b.1;
            // sameType@5195
            if (sameType(ak, bk)) {
              // sameType@5195
            }
            if (sameType(av, bv)) {
            }
            return false;
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
        a = a.0;
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            var fb = b.0;
            var fa = a.0;
            if (fa.length != fb.length) {
              return false;
            }
            while (fa.length > 0) {
              var i = 0;
              i++;
              if (fa.length <= i) {
                a = null;
              }
              a = fa.array[i];
              if (fb.length <= i) {
                b = null;
              }
              b = fb.array[i];
              if (a.name == b.name) {
                if (a.opt == b.opt) {
                  // sameType@5195
                }
              }
              if (!sameType(a.type, b.type)) {
                return false;
              }
            }
            return true;
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
        a = a.0;
        if (b.constructorIndex == 10) {
          b = b.0;
          // sameType@5195
          return sameType(a, b);
        }
        // sameType@5195
        return sameType(a, b);
        a = a.0;
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
        a = a.0;
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
        switch (b.constructorIndex) {
          default:
            // type_enum_eq@16377
            return type_enum_eq(a, b);
            return true;
            b = b.0;
            // sameType@5195
            return sameType(a, b);
        }
    }
  }

  static function __constructor__(classPath: hxbit.Convert, ourSchema: <none>, schema: hxbit.Schema, _: hxbit.Schema) {
    var ourMap = new haxe.ds.StringMap@137();
    while (ourSchema.fieldsNames.length > 0) {
      var i = 0;
      i++;
      if (ourSchema.fieldsNames.length <= i) {
      }
      if (ourSchema.fieldsTypes.length <= i) {
      }
      // set@533
      ourMap.set(ourSchema.fieldsNames.array[i], ourSchema.fieldsTypes.array[i]);
    }
    // alloc_array@333
    // <none>@334
    this.read = <none>(alloc_array([missing expr], 0));
    this.hadCID = !schema.isFinal;
    this.hasCID = !ourSchema.isFinal;
    // resolveClass@16335
    var defClass = resolveClass(classPath);
    var defInst = null;
    if (defClass != null) {
      // createEmptyInstance@16346
      defInst = createEmptyInstance(defClass);
    }
    var map = new haxe.ds.StringMap@137();
    while (schema.fieldsNames.length > 0) {
      i = 0;
      i++;
      if (schema.fieldsNames.length <= i) {
        var fname = null;
      }
      fname = schema.fieldsNames.array[i];
      if (schema.fieldsTypes.length <= i) {
        var oldT = null;
      }
      oldT = schema.fieldsTypes.array[i];
      // get@532
      var newT = ourMap.get(fname);
      var c = new hxbit.ConvertField@11852([missing expr], oldT, newT);
      if (newT != null) {
        // sameType@5195
        if (sameType(oldT, newT)) {
          c.same = true;
        }
        // get@532
        c.conv = hxbit.$Convert.convFuns.get(c.path);
        // field@15987
        // getDefault@5196
        c.defaultValue = getDefault(newT, field(defInst, fname));
      }
      c.index = this.read.length;
      // push@64
      // set@533
      map.set(fname, c);
    }
    // alloc_array@333
    // <none>@334
    this.write = <none>(alloc_array([missing expr], 0));
    while (ourSchema.fieldsNames.length > 0) {
      i = 0;
      i++;
      if (ourSchema.fieldsNames.length <= i) {
        fname = null;
      }
      fname = ourSchema.fieldsNames.array[i];
      if (ourSchema.fieldsTypes.length <= i) {
        newT = null;
      }
      newT = ourSchema.fieldsTypes.array[i];
      // get@532
      c = map.get(fname);
      if (c == null) {
        c = new hxbit.ConvertField@11852(null, null, newT);
        // field@15987
        // getDefault@5196
        c.defaultValue = getDefault(newT, field(defInst, fname));
      }
      c.written = true;
      // push@64
    }
  }

  static function getDefault(t: other, defValue: Dynamic): Dynamic {
    switch (t.constructorIndex) {
      default:
        return null;
        if (defValue != null) {
          return defValue;
        }
        return 0;
        if (defValue != null) {
          return defValue;
        }
        return 0;
        if (defValue != null) {
        }
        if (defValue) {
        }
        return false;
        var k = t.0;
        switch (k.constructorIndex) {
          default:
            return new haxe.ds.ObjectMap@347();
            return new haxe.ds.IntMap@344();
            return new haxe.ds.StringMap@137();
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        return alloc(<none>(alloc_array([missing expr], 0)), true);
        t = t.0;
        // getDefault@5196
        return getDefault(t, defValue);
        // alloc_array@333
        // <none>@334
        // alloc@626
        return alloc(<none>(alloc_array([missing expr], 0)), true);
        if (defValue != null) {
          return defValue;
        }
        return 0 << 32 || 0 && haxe._Int64.$Int64_Impl_.MASK;
        if (defValue != null) {
          return defValue;
        }
        return 0;
        t = t.0;
        // getDefault@5196
        return getDefault(t, defValue);
        t = t.0;
        // getDefault@5196
        return getDefault(t, defValue);
    }
  }

  function toString(): <none> {
    // alloc_array@333
    // <none>@334
    while (this.write.length > 0) {
      var i = 0;
      i++;
      if (this.write.length <= i) {
        var w = null;
      }
      w = this.write.array[i];
      if (w.from == null) {
        // string@388
        // __add__@21
        // push@64
      }
      if (w.same) {
        if (i == w.index) {
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        // push@64
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // push@64
    }
    // toString@70
    return <none>(alloc_array([missing expr], 0)).toString();
  }

  function __string(): hl.Bytes {
    // toString@5177
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hxbit.TypeConvert {
  var classValue: Dynamic;
  var constructs: hl.types.ArrayObj;
  var reindex: hl.types.ArrayBytes_Int;
  var isStruct: Bool;

  static function __constructor__(classPath: hxbit.TypeConvert, classValue: <none>, ourSchema: Dynamic, schema: hxbit.Schema, isStruct: hxbit.Schema, _: Bool) {
    this.isStruct = isStruct;
    this.classValue = classValue;
    // alloc_bytes@14396
    // allocI32@53
    this.reindex = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.constructs = <none>(alloc_array([missing expr], 0));
    while (schema.fieldsNames.length > 0) {
      if (schema.fieldsNames.length <= 0) {
      }
      reg17++;
      var index = 0;
      var name = schema.fieldsNames.array[0];
      var found = false;
      if (schema.fieldsTypes.length <= index) {
        var from = null;
      }
      from = schema.fieldsTypes.array[index];
      if (ourSchema != null) {
        while (ourSchema.fieldsNames.length > 0) {
          if (ourSchema.fieldsNames.length <= 0) {
            var s = null;
          }
          s = ourSchema.fieldsNames.array[0];
          var i = 0;
          i++;
          if (s == name) {
            // push@302
            if (ourSchema.fieldsTypes.length <= i) {
              var to = null;
            }
            to = ourSchema.fieldsTypes.array[i];
            if (to == null) {
              if (from == null) {
                if (i == index) {
                  // push@64
                }
              }
            }
            if (this.constructs.push(null) > 0) {
            }
            // push@64
            found = true;
            break;
          }
        }
      }
      if (!found) {
        // push@302
        if (this.reindex.push(-1) > 0) {
        }
        // push@64
      }
    }
  }

  function makeSchema(_: other): hxbit.Schema {
    var s = new hxbit.Schema@825();
    if (t != null) {
      if (t.constructorIndex == 9) {
        var fields = t.0;
        while (fields.length > 0) {
          if (fields.length <= 0) {
            var f = null;
          }
          f = fields.array[0];
          var i = 0;
          i++;
          // push@64
          if (this.isStruct) {
            // push@64
          }
          // itos@24
          // __alloc__@16
          // __add__@21
          // push@64
        }
      } else {
        // thrown@23
        throw thrown("assert")
      }
    }
    return s;
  }
}

