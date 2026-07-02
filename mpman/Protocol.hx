// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.$Protocol extends hl.Enum {
  var Console: other;
  var NX: other;
  var SteamGameServer: other;

  dynamic function Steam(_: other): other {
    return Steam(reg0, reg1);
  }

  dynamic function PS4(): other {
    return PS4(reg0);
  }

  dynamic function Mobile(): other {
    return Mobile(reg0);
  }

  dynamic function Origin(_: <none>, _: <none>, _: <none>): other {
    return Origin(reg0, reg1, reg2, reg3);
  }

  dynamic function DevAuth(_: <none>): other {
    return DevAuth(reg0, reg1);
  }

  dynamic function GOG(_: <none>): other {
    return GOG(reg0, reg1);
  }

  dynamic function MultiGameServer(): other {
    return MultiGameServer(reg0);
  }

  dynamic function EGS(_: <none>): other {
    return EGS(reg0, reg1);
  }

  dynamic function RelayP2P(_: Int, _: other, _: <none>): other {
    return RelayP2P(reg0, reg1, reg2, reg3);
  }

  dynamic function WSGameServer(_: Int, _: other): other {
    return WSGameServer(reg0, reg1, reg2);
  }

  dynamic function XBL(_: <none>): other {
    return XBL(reg0, reg1);
  }

  dynamic function LocalProcess(): other {
    return LocalProcess(reg0);
  }

  dynamic function LocalP2P(_: Int, _: Int): other {
    return LocalP2P(reg0, reg1, reg2);
  }

  dynamic function MPMan(): other {
    return MPMan(reg0);
  }
}

