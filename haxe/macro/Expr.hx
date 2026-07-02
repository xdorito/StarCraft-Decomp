// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.macro.$Binop extends hl.Enum {
  var OpAdd: other;
  var OpAnd: other;
  var OpArrow: other;
  var OpAssign: other;
  var OpBoolAnd: other;
  var OpBoolOr: other;
  var OpDiv: other;
  var OpEq: other;
  var OpGt: other;
  var OpGte: other;
  var OpIn: other;
  var OpInterval: other;
  var OpLt: other;
  var OpLte: other;
  var OpMod: other;
  var OpMult: other;
  var OpNotEq: other;
  var OpNullCoal: other;
  var OpOr: other;
  var OpShl: other;
  var OpShr: other;
  var OpSub: other;
  var OpUShr: other;
  var OpXor: other;

  dynamic function OpAssignOp(): other {
    return OpAssignOp(reg0);
  }
}

class haxe.macro.$Constant extends hl.Enum {

  dynamic function CString(_: other): other {
    return CString(reg0, reg1);
  }

  dynamic function CFloat(_: <none>): other {
    return CFloat(reg0, reg1);
  }

  dynamic function CRegexp(_: <none>): other {
    return CRegexp(reg0, reg1);
  }

  dynamic function CInt(_: <none>): other {
    return CInt(reg0, reg1);
  }

  dynamic function CIdent(): other {
    return CIdent(reg0);
  }
}

class haxe.macro.$FunctionKind extends hl.Enum {
  var FAnonymous: other;
  var FArrow: other;

  dynamic function FNamed(_: other): other {
    return FNamed(reg0, reg1);
  }
}

class haxe.macro.$DisplayKind extends hl.Enum {
  var DKCall: other;
  var DKDot: other;
  var DKMarked: other;
  var DKStructure: other;

  dynamic function DKPattern(): other {
    return DKPattern(reg0);
  }
}

class haxe.macro.$ExprDef extends hl.Enum {
  var EBreak: other;
  var EContinue: other;

  dynamic function EMeta(_: other): other {
    return EMeta(reg0, reg1);
  }

  dynamic function EWhile(_: other, _: Bool): other {
    return EWhile(reg0, reg1, reg2);
  }

  dynamic function EArrayDecl(): other {
    return EArrayDecl(reg0);
  }

  dynamic function EIf(_: other, _: other): other {
    return EIf(reg0, reg1, reg2);
  }

  dynamic function EFunction(_: other): other {
    return EFunction(reg0, reg1);
  }

  dynamic function ECall(_: hl.types.ArrayObj): other {
    return ECall(reg0, reg1);
  }

  dynamic function ESwitch(_: hl.types.ArrayObj, _: other): other {
    return ESwitch(reg0, reg1, reg2);
  }

  dynamic function EDisplay(_: other): other {
    return EDisplay(reg0, reg1);
  }

  dynamic function EIs(_: other): other {
    return EIs(reg0, reg1);
  }

  dynamic function EConst(): other {
    return EConst(reg0);
  }

  dynamic function ECheckType(_: other): other {
    return ECheckType(reg0, reg1);
  }

  dynamic function EBinop(_: other, _: other): other {
    return EBinop(reg0, reg1, reg2);
  }

  dynamic function EVars(): other {
    return EVars(reg0);
  }

  dynamic function EParenthesis(): other {
    return EParenthesis(reg0);
  }

  dynamic function EArray(_: other): other {
    return EArray(reg0, reg1);
  }

  dynamic function EFor(_: other): other {
    return EFor(reg0, reg1);
  }

  dynamic function ECast(_: other): other {
    return ECast(reg0, reg1);
  }

  dynamic function ENew(_: hl.types.ArrayObj): other {
    return ENew(reg0, reg1);
  }

  dynamic function EReturn(): other {
    return EReturn(reg0);
  }

  dynamic function EObjectDecl(): other {
    return EObjectDecl(reg0);
  }

  dynamic function ETernary(_: other, _: other): other {
    return ETernary(reg0, reg1, reg2);
  }

  dynamic function EBlock(): other {
    return EBlock(reg0);
  }

  dynamic function EUnop(_: Bool, _: other): other {
    return EUnop(reg0, reg1, reg2);
  }

  dynamic function EUntyped(): other {
    return EUntyped(reg0);
  }

  dynamic function EThrow(): other {
    return EThrow(reg0);
  }

  dynamic function ETry(_: hl.types.ArrayObj): other {
    return ETry(reg0, reg1);
  }

  dynamic function EField(_: <none>, _: other): other {
    return EField(reg0, reg1, reg2);
  }
}

class haxe.macro.$TypeParam extends hl.Enum {

  dynamic function TPExpr(): other {
    return TPExpr(reg0);
  }

  dynamic function TPType(): other {
    return TPType(reg0);
  }
}

class haxe.macro.$FieldType extends hl.Enum {

  dynamic function FProp(_: <none>, _: other, _: other): other {
    return FProp(reg0, reg1, reg2, reg3);
  }

  dynamic function FFun(): other {
    return FFun(reg0);
  }

  dynamic function FVar(_: other): other {
    return FVar(reg0, reg1);
  }
}

class haxe.macro.$ComplexType extends hl.Enum {

  dynamic function TAnonymous(): other {
    return TAnonymous(reg0);
  }

  dynamic function TOptional(): other {
    return TOptional(reg0);
  }

  dynamic function TParent(): other {
    return TParent(reg0);
  }

  dynamic function TExtend(_: hl.types.ArrayObj): other {
    return TExtend(reg0, reg1);
  }

  dynamic function TFunction(_: other): other {
    return TFunction(reg0, reg1);
  }

  dynamic function TIntersection(): other {
    return TIntersection(reg0);
  }

  dynamic function TPath(): other {
    return TPath(reg0);
  }

  dynamic function TNamed(_: other): other {
    return TNamed(reg0, reg1);
  }
}

class haxe.macro.$Error extends hl.Class {

  dynamic function __constructor__(pos: <none>, previous: other, _: haxe.Exception) {
    // __constructor__@2494
    __constructor__(this, message, previous, null);
    this["pos"] = pos;
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }
}

