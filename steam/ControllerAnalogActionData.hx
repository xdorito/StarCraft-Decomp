// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam.ControllerAnalogActionData {
  var bActive: Bool;
  var eMode: Int;
  var x: Float;
  var y: Float;

  static function __constructor__(_: steam.ControllerAnalogActionData) {
    this.y = 0;
    this.x = 0;
    this.eMode = 0;
    this.bActive = false;
  }
}

