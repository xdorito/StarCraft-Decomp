// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.DialogContext {
  var choicesVisibility: haxe.ds.StringMap;
  var choicesEnabled: haxe.ds.StringMap;
  var choicesErrors: haxe.ds.StringMap;
  var current: <none>;
  var vars: haxe.ds.StringMap;

  static function __constructor__(_: ui.win.DialogContext) {
    this.vars = new haxe.ds.StringMap@137();
    this.choicesErrors = new haxe.ds.StringMap@137();
    this.choicesEnabled = new haxe.ds.StringMap@137();
    this.choicesVisibility = new haxe.ds.StringMap@137();
  }
}

