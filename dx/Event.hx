// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.$Event extends hl.Class {

  dynamic function __constructor__() {}
}

class dx.Event {
  var type: Int;
  var mouseX: Int;
  var mouseY: Int;
  var mouseXRel: Int;
  var mouseYRel: Int;
  var button: Int;
  var wheelDelta: Int;
  var state: Int;
  var keyCode: Int;
  var scanCode: Int;
  var keyRepeat: Bool;
  var controller: Int;
  var value: Int;
  var dropFile: hl.Bytes;
  var windowId: Int;

  static function __constructor__(_: dx.Event) {}
}

