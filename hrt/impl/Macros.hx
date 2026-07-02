// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.impl.$Macros extends hl.Class {

  dynamic function enumOrNullByName(constr: <none>, params: hl.types.ArrayDyn): Dynamic {
    try {
      // createEnum@16345
      var value = createEnum(e, constr, params);
    }
    if (true) {
      value = null;
    } else {
      throw value
    }
    if (value == null) {
      // allEnums@16382
      var defaultConstructors = allEnums(e);
      // get_length@552
      if (defaultConstructors.get_length() > 0) {
        value = defaultConstructors.array(0);
      }
    }
    return value;
  }

  dynamic function createAnonDecl(path: hl.types.ArrayObj, pos: other): other {
    // alloc_array@333
    // <none>@334
    var objFields = <none>(alloc_array([missing expr], 0));
    while (anonType.get().fields.length > 0) {
      if (anonType.get().fields.length <= 0) {
        var f = null;
      }
      f = anonType.get().fields.array[0];
      0++;
      // push@64
      // getTypeExpression@31436
      var e = getTypeExpression(f.type, path, pos);
      // pop@63
      new dynobj@10325()["field"] = f.name;
      new dynobj@10325()["expr"] = e;
      // push@64
    }
    return {expr: EObjectDecl(objFields), pos: pos};
  }

  dynamic function forEachFieldInType(path: hl.types.ArrayObj, pos: other, func: Function) {
    switch (t.constructorIndex) {
      default:
        func(t, path, pos);
      case 3:
        var a = t.0;
        // forEachFieldInType@31435
        forEachFieldInType(a.get().type, path, pos, func);
      case 5:
        a = t.0;
        while (a.get().fields.length > 0) {
          if (a.get().fields.length <= 0) {
            var f = null;
          }
          f = a.get().fields.array[0];
          0++;
          // push@64
          // forEachFieldInType@31435
          forEachFieldInType(f.type, path, pos, func);
          // pop@63
        }
    }
  }

  dynamic function containsEnum(pos: other): Bool {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var contains = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    // closure : <none>@31439
    // forEachFieldInType@31435
    forEachFieldInType(type, <none>(alloc_array([missing expr], 0)), pos, contains.<none>);
    if (contains.length <= 0) {
    }
    return contains.array[0];
  }

  dynamic function getOrDefault(startIndex: other, defaultValue: other): other {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var recursive = <none>(alloc_array([missing expr], 1));
    // closure : <none>@31434
    if (recursive.length <= 0) {
      // __expand@84
      recursive.__expand(0);
    }
    recursive.array[0] = recursive.<none>;
    if (recursive.length <= 0) {
    }
    if (startIndex != null) {
    }
    if (defaultValue != null) {
    }
    return recursive.array[0](path, 0, {expr: EConst(CIdent("null")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1129, min: 1125}});
  }

  dynamic function getTypeExpression(path: hl.types.ArrayObj, pos: other): other {
    switch (t.constructorIndex) {
      default:
        // toFieldExpr@30944
        return toFieldExpr(path, null);
        // toFieldExpr@30944
        // toFieldExpr@30944
        // alloc_array@333
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = toFieldExpr(path, null);
        // <none>@334
        // alloc_array@333
        // <none>@334
        alloc_array([missing expr], 1)[0] = {expr: {expr: ECall({expr: EField({expr: EField({expr: EField({expr: EConst(CIdent("haxe")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1941, min: 1937}}, "EnumTools", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1951, min: 1937}}, "EnumValueTools", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1966, min: 1937}}, "getName", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1974, min: 1937}}, <none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1984, min: 1937}}, isFinal: false, isStatic: false, meta: <none>(alloc_array([missing expr], 0)), name: "name", namePos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1934, min: 1930}, type: null};
        // <none>@334
        alloc_array([missing expr], 3)[0] = {expr: EVars(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1985, min: 1926}};
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = toFieldExpr(path, null);
        // <none>@334
        // alloc_array@333
        // <none>@334
        alloc_array([missing expr], 1)[0] = {expr: {expr: ECall({expr: EField({expr: EField({expr: EField({expr: EConst(CIdent("haxe")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2009, min: 2005}}, "EnumTools", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2019, min: 2005}}, "EnumValueTools", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2034, min: 2005}}, "getParameters", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2048, min: 2005}}, <none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2058, min: 2005}}, isFinal: false, isStatic: false, meta: <none>(alloc_array([missing expr], 0)), name: "params", namePos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2002, min: 1996}, type: null};
        // <none>@334
        alloc_array([missing expr], 3)[1] = {expr: EVars(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2059, min: 1992}};
        // alloc_array@333
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["pack"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["name"] = "Dynamic";
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["pos"] = {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2112, min: 2105};
        new dynobj@10325()["posPath"] = {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2112, min: 2105};
        alloc_array([missing expr], 1)[0] = {expr: EParenthesis({expr: ECheckType({expr: EConst(CIdent("name")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2104, min: 2100}}, TPath(new dynobj@10325())), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2113, min: 2099}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2113, min: 2099}};
        // <none>@334
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = {expr: {expr: EConst(CIdent("name")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2161, min: 2157}}, field: "name", quotes: [unknown enum variant]};
        alloc_array([missing expr], 2)[1] = {expr: {expr: EConst(CIdent("params")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2188, min: 2182}}, field: "params", quotes: [unknown enum variant]};
        // <none>@334
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["pack"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["name"] = "Dynamic";
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["pos"] = {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2205, min: 2198};
        new dynobj@10325()["posPath"] = {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2205, min: 2198};
        alloc_array([missing expr], 1)[0] = {expr: EParenthesis({expr: ECheckType({expr: EObjectDecl(<none>(alloc_array([missing expr], 2))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2197, min: 2138}}, TPath(new dynobj@10325())), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2206, min: 2137}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2206, min: 2137}};
        // <none>@334
        alloc_array([missing expr], 3)[2] = {expr: EIf({expr: EBinop([unknown enum variant], {expr: EField({expr: EConst(CIdent("params")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2076, min: 2070}}, "length", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2083, min: 2070}}, {expr: EConst(CInt("0", null)), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2088, min: 2087}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2088, min: 2070}}, {expr: EBlock(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2122, min: 2090}}, {expr: EBlock(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2215, min: 2128}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2215, min: 2066}};
        // <none>@334
        return {expr: EBlock(<none>(alloc_array([missing expr], 3))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2222, min: 1918}};
        var a = t.0;
        // getTypeExpression@31436
        return getTypeExpression(a.get().type, path, pos);
        a = t.0;
        // createAnonDecl@31437
        return createAnonDecl(a, path, pos);
    }
  }
}

class hrt.impl.Macros {

  static function enumOrNullByName(e: hl.BaseType, constr: <none>, params: hl.types.ArrayDyn): Dynamic {
    try {
      // createEnum@16345
      var value = createEnum(e, constr, params);
    }
    if (true) {
      value = null;
    } else {
      throw value
    }
    if (value == null) {
      // allEnums@16382
      var defaultConstructors = allEnums(e);
      // get_length@552
      if (defaultConstructors.get_length() > 0) {
        value = defaultConstructors.array(0);
      }
    }
    return value;
  }

  static function createAnonDecl(anonType: other, path: hl.types.ArrayObj, pos: other): other {
    // alloc_array@333
    // <none>@334
    var objFields = <none>(alloc_array([missing expr], 0));
    while (anonType.get().fields.length > 0) {
      if (anonType.get().fields.length <= 0) {
        var f = null;
      }
      f = anonType.get().fields.array[0];
      0++;
      // push@64
      // getTypeExpression@31436
      var e = getTypeExpression(f.type, path, pos);
      // pop@63
      new dynobj@10325()["field"] = f.name;
      new dynobj@10325()["expr"] = e;
      // push@64
    }
    return {expr: EObjectDecl(objFields), pos: pos};
  }

  static function forEachFieldInType(t: other, path: hl.types.ArrayObj, pos: other, func: Function) {
    switch (t.constructorIndex) {
      default:
        func(t, path, pos);
      case 3:
        var a = t.0;
        // forEachFieldInType@31435
        forEachFieldInType(a.get().type, path, pos, func);
      case 5:
        a = t.0;
        while (a.get().fields.length > 0) {
          if (a.get().fields.length <= 0) {
            var f = null;
          }
          f = a.get().fields.array[0];
          0++;
          // push@64
          // forEachFieldInType@31435
          forEachFieldInType(f.type, path, pos, func);
          // pop@63
        }
    }
  }

  static function containsEnum(type: other, pos: other): Bool {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var contains = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    // closure : <none>@31439
    // forEachFieldInType@31435
    forEachFieldInType(type, <none>(alloc_array([missing expr], 0)), pos, contains.<none>);
    if (contains.length <= 0) {
    }
    return contains.array[0];
  }

  static function getOrDefault(path: hl.types.ArrayObj, startIndex: other, defaultValue: other): other {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var recursive = <none>(alloc_array([missing expr], 1));
    // closure : <none>@31434
    if (recursive.length <= 0) {
      // __expand@84
      recursive.__expand(0);
    }
    recursive.array[0] = recursive.<none>;
    if (recursive.length <= 0) {
    }
    if (startIndex != null) {
    }
    if (defaultValue != null) {
    }
    return recursive.array[0](path, 0, {expr: EConst(CIdent("null")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1129, min: 1125}});
  }

  static function getTypeExpression(t: other, path: hl.types.ArrayObj, pos: other): other {
    switch (t.constructorIndex) {
      default:
        // toFieldExpr@30944
        return toFieldExpr(path, null);
        // toFieldExpr@30944
        // toFieldExpr@30944
        // alloc_array@333
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = toFieldExpr(path, null);
        // <none>@334
        // alloc_array@333
        // <none>@334
        alloc_array([missing expr], 1)[0] = {expr: {expr: ECall({expr: EField({expr: EField({expr: EField({expr: EConst(CIdent("haxe")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1941, min: 1937}}, "EnumTools", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1951, min: 1937}}, "EnumValueTools", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1966, min: 1937}}, "getName", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1974, min: 1937}}, <none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1984, min: 1937}}, isFinal: false, isStatic: false, meta: <none>(alloc_array([missing expr], 0)), name: "name", namePos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1934, min: 1930}, type: null};
        // <none>@334
        alloc_array([missing expr], 3)[0] = {expr: EVars(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1985, min: 1926}};
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = toFieldExpr(path, null);
        // <none>@334
        // alloc_array@333
        // <none>@334
        alloc_array([missing expr], 1)[0] = {expr: {expr: ECall({expr: EField({expr: EField({expr: EField({expr: EConst(CIdent("haxe")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2009, min: 2005}}, "EnumTools", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2019, min: 2005}}, "EnumValueTools", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2034, min: 2005}}, "getParameters", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2048, min: 2005}}, <none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2058, min: 2005}}, isFinal: false, isStatic: false, meta: <none>(alloc_array([missing expr], 0)), name: "params", namePos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2002, min: 1996}, type: null};
        // <none>@334
        alloc_array([missing expr], 3)[1] = {expr: EVars(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2059, min: 1992}};
        // alloc_array@333
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["pack"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["name"] = "Dynamic";
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["pos"] = {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2112, min: 2105};
        new dynobj@10325()["posPath"] = {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2112, min: 2105};
        alloc_array([missing expr], 1)[0] = {expr: EParenthesis({expr: ECheckType({expr: EConst(CIdent("name")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2104, min: 2100}}, TPath(new dynobj@10325())), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2113, min: 2099}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2113, min: 2099}};
        // <none>@334
        // alloc_array@333
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = {expr: {expr: EConst(CIdent("name")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2161, min: 2157}}, field: "name", quotes: [unknown enum variant]};
        alloc_array([missing expr], 2)[1] = {expr: {expr: EConst(CIdent("params")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2188, min: 2182}}, field: "params", quotes: [unknown enum variant]};
        // <none>@334
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["pack"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["name"] = "Dynamic";
        // alloc_array@333
        // <none>@334
        new dynobj@10325()["params"] = <none>(alloc_array([missing expr], 0));
        new dynobj@10325()["pos"] = {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2205, min: 2198};
        new dynobj@10325()["posPath"] = {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2205, min: 2198};
        alloc_array([missing expr], 1)[0] = {expr: EParenthesis({expr: ECheckType({expr: EObjectDecl(<none>(alloc_array([missing expr], 2))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2197, min: 2138}}, TPath(new dynobj@10325())), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2206, min: 2137}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2206, min: 2137}};
        // <none>@334
        alloc_array([missing expr], 3)[2] = {expr: EIf({expr: EBinop([unknown enum variant], {expr: EField({expr: EConst(CIdent("params")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2076, min: 2070}}, "length", [unknown enum variant]), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2083, min: 2070}}, {expr: EConst(CInt("0", null)), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2088, min: 2087}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2088, min: 2070}}, {expr: EBlock(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2122, min: 2090}}, {expr: EBlock(<none>(alloc_array([missing expr], 1))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2215, min: 2128}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2215, min: 2066}};
        // <none>@334
        return {expr: EBlock(<none>(alloc_array([missing expr], 3))), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 2222, min: 1918}};
        var a = t.0;
        // getTypeExpression@31436
        return getTypeExpression(a.get().type, path, pos);
        a = t.0;
        // createAnonDecl@31437
        return createAnonDecl(a, path, pos);
    }
  }
}

static function <none>(path: hl.types.ArrayObj, index: hl.types.ArrayObj, defaultValue: Int, _: other): other {
  if (defaultValue == index.length - 1) {
    // toFieldExpr@30944
    return toFieldExpr(index, null);
  }
  // slice@67
  var subpath = index.slice(0, defaultValue + 1);
  // toFieldExpr@30944
  if (path.length <= 0) {
  }
  return {expr: ETernary({expr: EBinop([unknown enum variant], toFieldExpr(subpath, null), {expr: EConst(CIdent("null")), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 943, min: 939}}), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 943, min: 926}}, path.array[0](index, defaultValue + 1, reg3), reg3), pos: {file: "D:/Projects/shiroTools/haxe/lib/hide/hide/hrt/impl/Macros.hx", max: 1003, min: 926}};
}

static function <none>(t: hl.types.ArrayObj, _: other, _: hl.types.ArrayObj, _: other) {
  if (_.constructorIndex == 1) {
    if (t.length <= 0) {
      // __expand@84
      t.__expand(0);
    }
    t.array[0] = true;
  }
}

