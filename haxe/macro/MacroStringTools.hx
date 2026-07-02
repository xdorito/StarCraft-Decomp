// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.macro.$MacroStringTools extends hl.Class {

  dynamic function toFieldExpr(pos: other): other {
    if (pos == null) {
      // closure : <none>@30945
      if ((s: <none>, e: other) -> {
        if (e == null) {
          return {expr: EConst(CIdent(s)), pos: {file: "D:\Projects\shiroTools\haxe\std/haxe/macro/MacroStringTools.hx", max: 2301, min: 2298}};
        }
        return {expr: EField(e, s, [unknown enum variant]), pos: {file: "D:\Projects\shiroTools\haxe\std/haxe/macro/MacroStringTools.hx", max: 2317, min: 2312}};
      } == null) {
      } else {
        // closure : <none>@30946
      }
      // fold@15956
      return fold(sl, (s: <none>, e: other) -> {
        if (e == null) {
          return {expr: EConst(CIdent(s)), pos: {file: "D:\Projects\shiroTools\haxe\std/haxe/macro/MacroStringTools.hx", max: 2301, min: 2298}};
        }
        return {expr: EField(e, s, [unknown enum variant]), pos: {file: "D:\Projects\shiroTools\haxe\std/haxe/macro/MacroStringTools.hx", max: 2317, min: 2312}};
      }.<none>, null);
    }
    var e = null;
    while (sl.length > 0) {
      if (sl.length <= 0) {
        var v = null;
      }
      v = sl.array[0];
      0++;
      if (e == null) {
        e = {expr: EConst(CIdent(v)), pos: pos};
      }
      e = {expr: EField(e, v, null), pos: pos};
    }
    return e;
  }
}

class haxe.macro.MacroStringTools {

  static function toFieldExpr(sl: hl.types.ArrayObj, pos: other): other {
    if (pos == null) {
      // closure : <none>@30945
      if ((s: <none>, e: other) -> {
        if (e == null) {
          return {expr: EConst(CIdent(s)), pos: {file: "D:\Projects\shiroTools\haxe\std/haxe/macro/MacroStringTools.hx", max: 2301, min: 2298}};
        }
        return {expr: EField(e, s, [unknown enum variant]), pos: {file: "D:\Projects\shiroTools\haxe\std/haxe/macro/MacroStringTools.hx", max: 2317, min: 2312}};
      } == null) {
      } else {
        // closure : <none>@30946
      }
      // fold@15956
      return fold(sl, (s: <none>, e: other) -> {
        if (e == null) {
          return {expr: EConst(CIdent(s)), pos: {file: "D:\Projects\shiroTools\haxe\std/haxe/macro/MacroStringTools.hx", max: 2301, min: 2298}};
        }
        return {expr: EField(e, s, [unknown enum variant]), pos: {file: "D:\Projects\shiroTools\haxe\std/haxe/macro/MacroStringTools.hx", max: 2317, min: 2312}};
      }.<none>, null);
    }
    var e = null;
    while (sl.length > 0) {
      if (sl.length <= 0) {
        var v = null;
      }
      v = sl.array[0];
      0++;
      if (e == null) {
        e = {expr: EConst(CIdent(v)), pos: pos};
      }
      e = {expr: EField(e, v, null), pos: pos};
    }
    return e;
  }
}

static function <none>(s: <none>, e: other): other {
  if (e == null) {
    return {expr: EConst(CIdent(s)), pos: {file: "D:\Projects\shiroTools\haxe\std/haxe/macro/MacroStringTools.hx", max: 2301, min: 2298}};
  }
  return {expr: EField(e, s, [unknown enum variant]), pos: {file: "D:\Projects\shiroTools\haxe\std/haxe/macro/MacroStringTools.hx", max: 2317, min: 2312}};
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

