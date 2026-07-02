// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.gif.$Version extends hl.Enum {
  var GIF87a: other;
  var GIF89a: other;

  dynamic function Unknown(): other {
    return Unknown(reg0);
  }
}

class format.gif.$DisposalMethod extends hl.Enum {
  var FILL_BACKGROUND: other;
  var NO_ACTION: other;
  var RENDER_PREVIOUS: other;
  var UNSPECIFIED: other;

  dynamic function UNDEFINED(): other {
    return UNDEFINED(reg0);
  }
}

class format.gif.$ApplicationExtension extends hl.Enum {

  dynamic function AEUnknown(_: <none>, _: haxe.io.Bytes): other {
    return AEUnknown(reg0, reg1, reg2);
  }

  dynamic function AENetscapeLooping(): other {
    return AENetscapeLooping(reg0);
  }
}

class format.gif.$Extension extends hl.Enum {

  dynamic function EUnknown(_: haxe.io.Bytes): other {
    return EUnknown(reg0, reg1);
  }

  dynamic function EText(): other {
    return EText(reg0);
  }

  dynamic function EComment(): other {
    return EComment(reg0);
  }

  dynamic function EGraphicControl(): other {
    return EGraphicControl(reg0);
  }

  dynamic function EApplicationExtension(): other {
    return EApplicationExtension(reg0);
  }
}

class format.gif.$Block extends hl.Enum {
  var BEOF: other;

  dynamic function BExtension(): other {
    return BExtension(reg0);
  }

  dynamic function BFrame(): other {
    return BFrame(reg0);
  }
}

