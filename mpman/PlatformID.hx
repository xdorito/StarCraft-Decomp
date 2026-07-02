// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.$PlatformID extends hl.Enum {
  var Null: other;

  dynamic function Unknown(): other {
    return Unknown(reg0);
  }

  dynamic function Dev(): other {
    return Dev(reg0);
  }

  dynamic function PS4(): other {
    return PS4(reg0);
  }

  dynamic function Internal(): other {
    return Internal(reg0);
  }

  dynamic function Session(_: <none>): other {
    return Session(reg0, reg1);
  }

  dynamic function WServer(_: Int, _: Bool, _: <none>): other {
    return WServer(reg0, reg1, reg2, reg3);
  }

  dynamic function Mobile(_: <none>): other {
    return Mobile(reg0, reg1);
  }

  dynamic function NX(): other {
    return NX(reg0);
  }

  dynamic function Origin(): other {
    return Origin(reg0);
  }

  dynamic function LocalProcess(): other {
    return LocalProcess(reg0);
  }

  dynamic function GOG(): other {
    return GOG(reg0);
  }

  dynamic function Steam(): other {
    return Steam(reg0);
  }

  dynamic function EGS(): other {
    return EGS(reg0);
  }

  dynamic function XBoxLive(): other {
    return XBoxLive(reg0);
  }

  dynamic function RelayP2P(_: Int, _: Bool, _: <none>): other {
    return RelayP2P(reg0, reg1, reg2, reg3);
  }

  dynamic function Lobby(): other {
    return Lobby(reg0);
  }

  dynamic function MultiID(): other {
    return MultiID(reg0);
  }

  dynamic function XBoxLive2(): other {
    return XBoxLive2(reg0);
  }
}

