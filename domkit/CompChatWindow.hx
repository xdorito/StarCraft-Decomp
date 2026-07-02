// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompChatWindow extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompChatWindow;

  static function __constructor__(_: domkit.CompChatWindow) {
    // closure : <none>@20066
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompChatWindow cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20067
    }
    // __constructor__@3837
    __constructor__(this, "chat-window", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompChatWindow cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$ChatWindow;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

