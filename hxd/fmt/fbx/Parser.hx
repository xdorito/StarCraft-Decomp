// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.fbx._Parser.$Token extends hl.Enum {
  var TBraceClose: other;
  var TBraceOpen: other;
  var TColon: other;
  var TEof: other;

  dynamic function TFloat(): other {
    return TFloat(reg0);
  }

  dynamic function TIdent(): other {
    return TIdent(reg0);
  }

  dynamic function TLength(): other {
    return TLength(reg0);
  }

  dynamic function TString(): other {
    return TString(reg0);
  }

  dynamic function TNode(): other {
    return TNode(reg0);
  }

  dynamic function TInt(): other {
    return TInt(reg0);
  }
}

class hxd.fmt.fbx.$Parser extends hl.Class {

  dynamic function parse(): other {
    if (data.length > 20) {
      // getString@364
      if (data.getString(0, 20, null) == "Kaydara FBX Binary  ") {
        // parseBytes@36544
        return new hxd.fmt.fbx.Parser@30792().parseBytes(data);
      }
    }
    // toString@365
    // parseText@36545
    return new hxd.fmt.fbx.Parser@30792().parseText(data.toString());
  }

  dynamic function __constructor__() {}
}

// <failed to decompile class hxd.fmt.fbx.Parser>

