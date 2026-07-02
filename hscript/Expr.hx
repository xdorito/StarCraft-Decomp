// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hscript.$Const extends hl.Enum {

  dynamic function CString(): other {
    return CString(reg0);
  }

  dynamic function CInt(): other {
    return CInt(reg0);
  }

  dynamic function CFloat(): other {
    return CFloat(reg0);
  }
}

class hscript.$CType extends hl.Enum {

  dynamic function CTParent(): other {
    return CTParent(reg0);
  }

  dynamic function CTExpr(): other {
    return CTExpr(reg0);
  }

  dynamic function CTNamed(_: other): other {
    return CTNamed(reg0, reg1);
  }

  dynamic function CTPath(_: hl.types.ArrayObj): other {
    return CTPath(reg0, reg1);
  }

  dynamic function CTOpt(): other {
    return CTOpt(reg0);
  }

  dynamic function CTFun(_: other): other {
    return CTFun(reg0, reg1);
  }

  dynamic function CTAnon(): other {
    return CTAnon(reg0);
  }
}

class hscript.$ExprDef extends hl.Enum {
  var EBreak: other;
  var EContinue: other;

  dynamic function EReturn(): other {
    return EReturn(reg0);
  }

  dynamic function EFunction(_: other, _: <none>, _: other): other {
    return EFunction(reg0, reg1, reg2, reg3);
  }

  dynamic function EIdent(): other {
    return EIdent(reg0);
  }

  dynamic function EFor(_: other, _: other): other {
    return EFor(reg0, reg1, reg2);
  }

  dynamic function EThrow(): other {
    return EThrow(reg0);
  }

  dynamic function EField(_: <none>): other {
    return EField(reg0, reg1);
  }

  dynamic function ECall(_: hl.types.ArrayObj): other {
    return ECall(reg0, reg1);
  }

  dynamic function EIf(_: other, _: other): other {
    return EIf(reg0, reg1, reg2);
  }

  dynamic function EForGen(_: other): other {
    return EForGen(reg0, reg1);
  }

  dynamic function EMeta(_: hl.types.ArrayObj, _: other): other {
    return EMeta(reg0, reg1, reg2);
  }

  dynamic function ECheckType(_: other): other {
    return ECheckType(reg0, reg1);
  }

  dynamic function EDoWhile(_: other): other {
    return EDoWhile(reg0, reg1);
  }

  dynamic function ECast(_: other): other {
    return ECast(reg0, reg1);
  }

  dynamic function EParent(): other {
    return EParent(reg0);
  }

  dynamic function ENew(_: hl.types.ArrayObj, _: hl.types.ArrayObj): other {
    return ENew(reg0, reg1, reg2);
  }

  dynamic function ETernary(_: other, _: other): other {
    return ETernary(reg0, reg1, reg2);
  }

  dynamic function EUnop(_: Bool, _: other): other {
    return EUnop(reg0, reg1, reg2);
  }

  dynamic function ETry(_: <none>, _: other, _: other): other {
    return ETry(reg0, reg1, reg2, reg3);
  }

  dynamic function EBinop(_: other, _: other): other {
    return EBinop(reg0, reg1, reg2);
  }

  dynamic function EVar(_: other, _: other): other {
    return EVar(reg0, reg1, reg2);
  }

  dynamic function EObject(): other {
    return EObject(reg0);
  }

  dynamic function EConst(): other {
    return EConst(reg0);
  }

  dynamic function ESwitch(_: hl.types.ArrayObj, _: other): other {
    return ESwitch(reg0, reg1, reg2);
  }

  dynamic function EWhile(_: other): other {
    return EWhile(reg0, reg1);
  }

  dynamic function EArray(_: other): other {
    return EArray(reg0, reg1);
  }

  dynamic function EBlock(): other {
    return EBlock(reg0);
  }

  dynamic function EArrayDecl(): other {
    return EArrayDecl(reg0);
  }
}

class hscript.$ErrorDef extends hl.Enum {
  var EUnterminatedComment: other;
  var EUnterminatedString: other;

  dynamic function EInvalidChar(): other {
    return EInvalidChar(reg0);
  }

  dynamic function EInvalidOp(): other {
    return EInvalidOp(reg0);
  }

  dynamic function EUnexpected(): other {
    return EUnexpected(reg0);
  }

  dynamic function ECustom(): other {
    return ECustom(reg0);
  }

  dynamic function EInvalidPreprocessor(): other {
    return EInvalidPreprocessor(reg0);
  }

  dynamic function EInvalidAccess(): other {
    return EInvalidAccess(reg0);
  }

  dynamic function EInvalidIterator(): other {
    return EInvalidIterator(reg0);
  }

  dynamic function EUnknownVariable(): other {
    return EUnknownVariable(reg0);
  }
}

class hscript.$Error extends hl.Class {

  dynamic function __constructor__(pmin: other, pmax: Int, origin: Int, line: <none>, _: Int) {
    this.e = e;
    this.pmin = pmin;
    this.pmax = pmax;
    this.origin = origin;
    this.line = line;
  }
}

class hscript.$FieldKind extends hl.Enum {

  dynamic function KFunction(): other {
    return KFunction(reg0);
  }

  dynamic function KVar(): other {
    return KVar(reg0);
  }
}

class hscript.$ModuleDecl extends hl.Enum {

  dynamic function DClass(): other {
    return DClass(reg0);
  }

  dynamic function DTypedef(): other {
    return DTypedef(reg0);
  }

  dynamic function DPackage(): other {
    return DPackage(reg0);
  }

  dynamic function DImport(_: other, _: <none>): other {
    return DImport(reg0, reg1, reg2);
  }
}

class hscript.Error {
  var e: other;
  var pmin: Int;
  var pmax: Int;
  var origin: <none>;
  var line: Int;

  static function __constructor__(e: hscript.Error, pmin: other, pmax: Int, origin: Int, line: <none>, _: Int) {
    this.e = e;
    this.pmin = pmin;
    this.pmax = pmax;
    this.origin = origin;
    this.line = line;
  }

  function toString(): <none> {
    // errorToString@34212
    return errorToString(this);
  }

  function __string(): hl.Bytes {
    // toString@18032
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

