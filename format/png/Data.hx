// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.png.$Color extends hl.Enum {
  var ColIndexed: other;

  dynamic function ColGrey(): other {
    return ColGrey(reg0);
  }

  dynamic function ColTrue(): other {
    return ColTrue(reg0);
  }
}

class format.png.$Chunk extends hl.Enum {
  var CEnd: other;

  dynamic function CPalette(): other {
    return CPalette(reg0);
  }

  dynamic function CUnknown(_: haxe.io.Bytes): other {
    return CUnknown(reg0, reg1);
  }

  dynamic function CHeader(): other {
    return CHeader(reg0);
  }

  dynamic function CData(): other {
    return CData(reg0);
  }
}

