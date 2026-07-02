// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderDefInput extends hl.Enum {

  dynamic function Var(): other {
    return Var(reg0);
  }

  dynamic function ConstBool(): other {
    return ConstBool(reg0);
  }

  dynamic function Const(): other {
    return Const(reg0);
  }
}

class hrt.shgraph.$SgHxslVar extends hl.Enum {
  var SgConst: other;
  var SgInit: other;

  dynamic function SgInput(_: other): other {
    return SgInput(reg0, reg1);
  }

  dynamic function SgOutput(): other {
    return SgOutput(reg0);
  }
}

