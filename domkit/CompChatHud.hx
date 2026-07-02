// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompChatHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompChatHud;

  static function __constructor__(_: domkit.CompChatHud) {
    // closure : <none>@20048
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ChatHud@2246(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@20049
    }
    // __constructor__@3837
    __constructor__(this, "chat-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ChatHud@2246(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.$ChatHud;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

