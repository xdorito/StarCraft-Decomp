// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.macro.$TConstant extends hl.Enum {
  var TNull: other;
  var TSuper: other;
  var TThis: other;

  dynamic function TString(): other {
    return TString(reg0);
  }

  dynamic function TInt(): other {
    return TInt(reg0);
  }

  dynamic function TBool(): other {
    return TBool(reg0);
  }

  dynamic function TFloat(): other {
    return TFloat(reg0);
  }
}

class haxe.macro.$FieldAccess extends hl.Enum {

  dynamic function FClosure(_: other): other {
    return FClosure(reg0, reg1);
  }

  dynamic function FInstance(_: hl.types.ArrayObj, _: other): other {
    return FInstance(reg0, reg1, reg2);
  }

  dynamic function FDynamic(): other {
    return FDynamic(reg0);
  }

  dynamic function FEnum(_: other): other {
    return FEnum(reg0, reg1);
  }

  dynamic function FStatic(_: other): other {
    return FStatic(reg0, reg1);
  }

  dynamic function FAnon(): other {
    return FAnon(reg0);
  }
}

class haxe.macro.$ModuleType extends hl.Enum {

  dynamic function TTypeDecl(): other {
    return TTypeDecl(reg0);
  }

  dynamic function TEnumDecl(): other {
    return TEnumDecl(reg0);
  }

  dynamic function TClassDecl(): other {
    return TClassDecl(reg0);
  }

  dynamic function TAbstract(): other {
    return TAbstract(reg0);
  }
}

class haxe.macro.$TypedExprDef extends hl.Enum {
  var TBreak: other;
  var TContinue: other;

  dynamic function TArrayDecl(): other {
    return TArrayDecl(reg0);
  }

  dynamic function TFor(_: other, _: other): other {
    return TFor(reg0, reg1, reg2);
  }

  dynamic function TCall(_: hl.types.ArrayObj): other {
    return TCall(reg0, reg1);
  }

  dynamic function TMeta(_: other): other {
    return TMeta(reg0, reg1);
  }

  dynamic function TEnumIndex(): other {
    return TEnumIndex(reg0);
  }

  dynamic function TBlock(): other {
    return TBlock(reg0);
  }

  dynamic function TSwitch(_: hl.types.ArrayObj, _: other): other {
    return TSwitch(reg0, reg1, reg2);
  }

  dynamic function TField(_: other): other {
    return TField(reg0, reg1);
  }

  dynamic function TIf(_: other, _: other): other {
    return TIf(reg0, reg1, reg2);
  }

  dynamic function TObjectDecl(): other {
    return TObjectDecl(reg0);
  }

  dynamic function TIdent(): other {
    return TIdent(reg0);
  }

  dynamic function TConst(): other {
    return TConst(reg0);
  }

  dynamic function TWhile(_: other, _: Bool): other {
    return TWhile(reg0, reg1, reg2);
  }

  dynamic function TArray(_: other): other {
    return TArray(reg0, reg1);
  }

  dynamic function TThrow(): other {
    return TThrow(reg0);
  }

  dynamic function TParenthesis(): other {
    return TParenthesis(reg0);
  }

  dynamic function TTypeExpr(): other {
    return TTypeExpr(reg0);
  }

  dynamic function TUnop(_: Bool, _: other): other {
    return TUnop(reg0, reg1, reg2);
  }

  dynamic function TReturn(): other {
    return TReturn(reg0);
  }

  dynamic function TBinop(_: other, _: other): other {
    return TBinop(reg0, reg1, reg2);
  }

  dynamic function TTry(_: hl.types.ArrayObj): other {
    return TTry(reg0, reg1);
  }

  dynamic function TNew(_: hl.types.ArrayObj, _: hl.types.ArrayObj): other {
    return TNew(reg0, reg1, reg2);
  }

  dynamic function TVar(_: other): other {
    return TVar(reg0, reg1);
  }

  dynamic function TEnumParameter(_: other, _: Int): other {
    return TEnumParameter(reg0, reg1, reg2);
  }

  dynamic function TCast(_: other): other {
    return TCast(reg0, reg1);
  }

  dynamic function TFunction(): other {
    return TFunction(reg0);
  }

  dynamic function TLocal(): other {
    return TLocal(reg0);
  }
}

class haxe.macro.$VarAccess extends hl.Enum {
  var AccCall: other;
  var AccCtor: other;
  var AccInline: other;
  var AccNever: other;
  var AccNo: other;
  var AccNormal: other;
  var AccPrivateCall: other;
  var AccResolve: other;

  dynamic function AccRequire(_: <none>): other {
    return AccRequire(reg0, reg1);
  }
}

class haxe.macro.$FieldKind extends hl.Enum {

  dynamic function FVar(_: other): other {
    return FVar(reg0, reg1);
  }

  dynamic function FMethod(): other {
    return FMethod(reg0);
  }
}

class haxe.macro.$ClassKind extends hl.Enum {
  var KGeneric: other;
  var KGenericBuild: other;
  var KMacroType: other;
  var KNormal: other;

  dynamic function KModuleFields(): other {
    return KModuleFields(reg0);
  }

  dynamic function KExpr(): other {
    return KExpr(reg0);
  }

  dynamic function KTypeParameter(): other {
    return KTypeParameter(reg0);
  }

  dynamic function KGenericInstance(_: hl.types.ArrayObj): other {
    return KGenericInstance(reg0, reg1);
  }

  dynamic function KAbstractImpl(): other {
    return KAbstractImpl(reg0);
  }
}

class haxe.macro.$AnonStatus extends hl.Enum {
  var AClosed: other;
  var AConst: other;
  var AOpened: other;

  dynamic function AAbstractStatics(): other {
    return AAbstractStatics(reg0);
  }

  dynamic function AEnumStatics(): other {
    return AEnumStatics(reg0);
  }

  dynamic function AClassStatics(): other {
    return AClassStatics(reg0);
  }

  dynamic function AExtend(): other {
    return AExtend(reg0);
  }
}

class haxe.macro.$Type extends hl.Enum {

  dynamic function TEnum(_: hl.types.ArrayObj): other {
    return TEnum(reg0, reg1);
  }

  dynamic function TAbstract(_: hl.types.ArrayObj): other {
    return TAbstract(reg0, reg1);
  }

  dynamic function TType(_: hl.types.ArrayObj): other {
    return TType(reg0, reg1);
  }

  dynamic function TDynamic(): other {
    return TDynamic(reg0);
  }

  dynamic function TFun(_: other): other {
    return TFun(reg0, reg1);
  }

  dynamic function TAnonymous(): other {
    return TAnonymous(reg0);
  }

  dynamic function TMono(): other {
    return TMono(reg0);
  }

  dynamic function TInst(_: hl.types.ArrayObj): other {
    return TInst(reg0, reg1);
  }

  dynamic function TLazy(): other {
    return TLazy(reg0);
  }
}

