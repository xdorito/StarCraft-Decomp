// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx._GameController.DInputButton {
  var num: Int;
  var mask: Int;
  var axis: Int;

  static function __constructor__(num: dx._GameController.DInputButton, mask: Int, axis: Int, _: Int) {
    this.num = num;
    this.mask = mask;
    this.axis = axis;
  }
}

