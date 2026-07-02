// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.TVar {
  var id: Int;
  var name: <none>;
  var type: other;
  var kind: other;
  var parent: hxsl.TVar;
  var qualifiers: hl.types.ArrayObj;

  static function __constructor__(id: hxsl.TVar, name: Int, type: <none>, kind: other, parent: other, qualifiers: hxsl.TVar, _: hl.types.ArrayObj) {
    this.id = id;
    this.name = name;
    this.type = type;
    this.kind = kind;
    this.parent = parent;
    this.qualifiers = qualifiers;
  }

  function clone(): hxsl.TVar {
    if (this.parent != null) {
      // clone@3354
    }
    if (this.qualifiers != null) {
    }
    return new hxsl.TVar@438(this.id, this.name, this.type, this.kind, null, null);
  }
}

class hxsl.$VarQualifier extends hl.Enum {
  var Final: other;
  var Flat: other;
  var Ignore: other;
  var NoVar: other;
  var Nullable: other;
  var PerObject: other;
  var Private: other;
  var Shared: other;

  dynamic function Name(): other {
    return Name(reg0);
  }

  dynamic function Borrow(): other {
    return Borrow(reg0);
  }

  dynamic function Doc(): other {
    return Doc(reg0);
  }

  dynamic function Const(): other {
    return Const(reg0);
  }

  dynamic function Sampler(): other {
    return Sampler(reg0);
  }

  dynamic function Precision(): other {
    return Precision(reg0);
  }

  dynamic function PerInstance(): other {
    return PerInstance(reg0);
  }

  dynamic function Range(_: Float): other {
    return Range(reg0, reg1);
  }
}

class hxsl.$SizeDecl extends hl.Enum {

  dynamic function SConst(): other {
    return SConst(reg0);
  }

  dynamic function SVar(): other {
    return SVar(reg0);
  }
}

class hxsl.$Type extends hl.Enum {
  var TBool: other;
  var TBufferHandle: other;
  var TFloat: other;
  var TInt: other;
  var TMat2: other;
  var TMat3: other;
  var TMat3x4: other;
  var TMat4: other;
  var TString: other;
  var TTextureHandle: other;
  var TVoid: other;

  dynamic function TBytes(): other {
    return TBytes(reg0);
  }

  dynamic function TBuffer(_: other, _: other): other {
    return TBuffer(reg0, reg1, reg2);
  }

  dynamic function TSampler(_: Bool): other {
    return TSampler(reg0, reg1);
  }

  dynamic function TStruct(): other {
    return TStruct(reg0);
  }

  dynamic function TChannel(): other {
    return TChannel(reg0);
  }

  dynamic function TVec(_: other): other {
    return TVec(reg0, reg1);
  }

  dynamic function TRWTexture(_: Bool, _: Int): other {
    return TRWTexture(reg0, reg1, reg2);
  }

  dynamic function TFun(): other {
    return TFun(reg0);
  }

  dynamic function TArray(_: other): other {
    return TArray(reg0, reg1);
  }
}

class hxsl.$TVar extends hl.Class {

  dynamic function __constructor__(name: Int, type: <none>, kind: other, parent: other, qualifiers: hxsl.TVar, _: hl.types.ArrayObj) {
    this.id = id;
    this.name = name;
    this.type = type;
    this.kind = kind;
    this.parent = parent;
    this.qualifiers = qualifiers;
  }
}

class hxsl.$Const extends hl.Enum {
  var CNull: other;

  dynamic function CInt(): other {
    return CInt(reg0);
  }

  dynamic function CBool(): other {
    return CBool(reg0);
  }

  dynamic function CString(): other {
    return CString(reg0);
  }

  dynamic function CFloat(): other {
    return CFloat(reg0);
  }
}

class hxsl.$TExprDef extends hl.Enum {
  var TBreak: other;
  var TContinue: other;
  var TDiscard: other;

  dynamic function TBlock(): other {
    return TBlock(reg0);
  }

  dynamic function TSyntax(_: <none>, _: hl.types.ArrayObj): other {
    return TSyntax(reg0, reg1, reg2);
  }

  dynamic function TArray(_: hxsl.TExpr): other {
    return TArray(reg0, reg1);
  }

  dynamic function TCall(_: hl.types.ArrayObj): other {
    return TCall(reg0, reg1);
  }

  dynamic function TField(_: <none>): other {
    return TField(reg0, reg1);
  }

  dynamic function TWhile(_: hxsl.TExpr, _: Bool): other {
    return TWhile(reg0, reg1, reg2);
  }

  dynamic function TMeta(_: hl.types.ArrayObj, _: hxsl.TExpr): other {
    return TMeta(reg0, reg1, reg2);
  }

  dynamic function TGlobal(): other {
    return TGlobal(reg0);
  }

  dynamic function TBinop(_: hxsl.TExpr, _: hxsl.TExpr): other {
    return TBinop(reg0, reg1, reg2);
  }

  dynamic function TSwitch(_: hl.types.ArrayObj, _: hxsl.TExpr): other {
    return TSwitch(reg0, reg1, reg2);
  }

  dynamic function TSwiz(_: hl.types.ArrayObj): other {
    return TSwiz(reg0, reg1);
  }

  dynamic function TFor(_: hxsl.TExpr, _: hxsl.TExpr): other {
    return TFor(reg0, reg1, reg2);
  }

  dynamic function TUnop(_: hxsl.TExpr): other {
    return TUnop(reg0, reg1);
  }

  dynamic function TArrayDecl(): other {
    return TArrayDecl(reg0);
  }

  dynamic function TConst(): other {
    return TConst(reg0);
  }

  dynamic function TVarDecl(_: hxsl.TExpr): other {
    return TVarDecl(reg0, reg1);
  }

  dynamic function TParenthesis(): other {
    return TParenthesis(reg0);
  }

  dynamic function TReturn(): other {
    return TReturn(reg0);
  }

  dynamic function TVar(): other {
    return TVar(reg0);
  }

  dynamic function TIf(_: hxsl.TExpr, _: hxsl.TExpr): other {
    return TIf(reg0, reg1, reg2);
  }
}

class hxsl.$TExpr extends hl.Class {

  dynamic function __constructor__(t: other, p: other, _: other) {
    this.e = e;
    this.t = t;
    this.p = p;
  }
}

class hxsl.$ExprDef extends hl.Enum {
  var EBreak: other;
  var EContinue: other;
  var EDiscard: other;

  dynamic function EArrayDecl(): other {
    return EArrayDecl(reg0);
  }

  dynamic function EBinop(_: other, _: other): other {
    return EBinop(reg0, reg1, reg2);
  }

  dynamic function EWhile(_: other, _: Bool): other {
    return EWhile(reg0, reg1, reg2);
  }

  dynamic function EVars(): other {
    return EVars(reg0);
  }

  dynamic function EField(_: <none>): other {
    return EField(reg0, reg1);
  }

  dynamic function EArray(_: other): other {
    return EArray(reg0, reg1);
  }

  dynamic function EIf(_: other, _: other): other {
    return EIf(reg0, reg1, reg2);
  }

  dynamic function EBlock(): other {
    return EBlock(reg0);
  }

  dynamic function EFor(_: other, _: other): other {
    return EFor(reg0, reg1, reg2);
  }

  dynamic function ESwitch(_: hl.types.ArrayObj, _: other): other {
    return ESwitch(reg0, reg1, reg2);
  }

  dynamic function EFunction(): other {
    return EFunction(reg0);
  }

  dynamic function ECall(_: hl.types.ArrayObj): other {
    return ECall(reg0, reg1);
  }

  dynamic function EMeta(_: hl.types.ArrayObj, _: other): other {
    return EMeta(reg0, reg1, reg2);
  }

  dynamic function EIdent(): other {
    return EIdent(reg0);
  }

  dynamic function EReturn(): other {
    return EReturn(reg0);
  }

  dynamic function EConst(): other {
    return EConst(reg0);
  }

  dynamic function EParenthesis(): other {
    return EParenthesis(reg0);
  }

  dynamic function EUnop(_: other): other {
    return EUnop(reg0, reg1);
  }
}

class hxsl.$Error extends hl.Class {

  dynamic function t(pos: other): Dynamic {
    // thrown@23
    throw thrown(new hxsl.Error@16569(msg, pos))
  }

  dynamic function __constructor__(pos: <none>, _: other) {
    this.msg = msg;
    this.pos = pos;
  }
}

// <failed to decompile class hxsl.$Tools>

class hxsl.$Tools2 extends hl.Class {

  dynamic function toString(): <none> {
    // enumConstructor@16378
    var n = enumConstructor(g);
    // charAt@2
    // toLowerCase@1
    // substr@8
    // __add__@21
    return n.charAt(0).toLowerCase() + n.substr(1, null);
  }
}

class hxsl.$Tools3 extends hl.Class {

  dynamic function toString(): <none> {
    // shaderToString@24948
    return shaderToString(s, null);
  }
}

class hxsl.$Tools4 extends hl.Class {

  dynamic function toString(): <none> {
    // toString@31605
    return toString(e, null);
  }
}

class hxsl.Error {
  var msg: <none>;
  var pos: other;

  static function t(msg: <none>, pos: other): Dynamic {
    // thrown@23
    throw thrown(new hxsl.Error@16569(msg, pos))
  }

  static function __constructor__(msg: hxsl.Error, pos: <none>, _: other) {
    this.msg = msg;
    this.pos = pos;
  }

  function toString(): <none> {
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    return "Error(" + this.msg + ")@" + string(this.pos);
  }

  function __string(): hl.Bytes {
    // toString@24946
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

