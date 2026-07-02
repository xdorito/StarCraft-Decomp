// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.CameraLerp {
  var timer: Float;
  var duration: Float;
  var camCur: ui.input.CameraInfo;
  var camFrom: ui.input.CameraInfo;
  var camTo: ui.input.CameraInfo;
  var posCurve: Function;
  var rotCurve: Function;
  var onEnd: Function;
  var isLockSequence: Bool;

  static function __constructor__(_: ui.input.CameraLerp) {
    this.camTo = new ui.input.CameraInfo@2260();
    this.camFrom = new ui.input.CameraInfo@2260();
    this.camCur = new ui.input.CameraInfo@2260();
  }
}

