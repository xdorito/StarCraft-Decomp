// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$EErrorCode extends hl.Enum {

  dynamic function RequiredPermit(): other {
    return RequiredPermit(reg0);
  }

  dynamic function Custom(_: Dynamic): other {
    return Custom(reg0, reg1);
  }

  dynamic function RequiredAttribute(_: Int): other {
    return RequiredAttribute(reg0, reg1);
  }

  dynamic function InvalidAction(_: <none>, _: Dynamic): other {
    return InvalidAction(reg0, reg1, reg2);
  }
}

