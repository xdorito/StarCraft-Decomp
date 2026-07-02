// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$ServerMessage extends hl.Enum {
  var CheckAlive: other;
  var ConnectionRefused: other;
  var GetTime: other;
  var Ping: other;
  var ResetAccount: other;

  dynamic function Alive(): other {
    return Alive(reg0);
  }

  dynamic function SetTime(): other {
    return SetTime(reg0);
  }

  dynamic function Connect(_: Bool, _: <none>): other {
    return Connect(reg0, reg1, reg2);
  }
}

