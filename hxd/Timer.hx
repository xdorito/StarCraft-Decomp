// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$Timer extends hl.Class {
  var wantedFPS: Float;
  var maxDeltaTime: Float;
  var smoothFactor: Float;
  var lastTimeStamp: Float;
  var elapsedTime: Float;
  var frameCount: Int;
  var dt: Float;
  var currentDT: Float;

  dynamic function update() {
    hxd.$Timer.frameCount++;
    hxd.$Timer.frameCount = hxd.$Timer.frameCount;
    var newTime = sys_time();
    hxd.$Timer.elapsedTime = newTime - hxd.$Timer.lastTimeStamp;
    hxd.$Timer.lastTimeStamp = newTime;
    hxd.$Timer.currentDT = hxd.$Timer.elapsedTime + hxd.$Timer.smoothFactor * hxd.$Timer.currentDT - hxd.$Timer.elapsedTime;
    hxd.$Timer.elapsedTime = 1 / hxd.$Timer.wantedFPS;
    hxd.$Timer.dt = hxd.$Timer.currentDT;
  }

  dynamic function set_tmod(): Float {
    hxd.$Timer.dt = v / hxd.$Timer.wantedFPS;
    return v;
  }

  dynamic function skip() {
    hxd.$Timer.lastTimeStamp = sys_time();
  }

  dynamic function get_tmod(): Float {
    return hxd.$Timer.dt * hxd.$Timer.wantedFPS;
  }

  dynamic function reset() {
    hxd.$Timer.lastTimeStamp = sys_time();
    hxd.$Timer.currentDT = 1 / hxd.$Timer.wantedFPS;
    hxd.$Timer.dt = 1 / hxd.$Timer.wantedFPS;
  }

  dynamic function fps(): Float {
    return 1 / hxd.$Timer.currentDT;
  }
}

class hxd.Timer {
  static var wantedFPS: Float;
  static var maxDeltaTime: Float;
  static var smoothFactor: Float;
  static var lastTimeStamp: Float;
  static var elapsedTime: Float;
  static var frameCount: Int;
  static var dt: Float;
  static var currentDT: Float;

  static function update() {
    hxd.$Timer.frameCount++;
    hxd.$Timer.frameCount = hxd.$Timer.frameCount;
    var newTime = sys_time();
    hxd.$Timer.elapsedTime = newTime - hxd.$Timer.lastTimeStamp;
    hxd.$Timer.lastTimeStamp = newTime;
    hxd.$Timer.currentDT = hxd.$Timer.elapsedTime + hxd.$Timer.smoothFactor * hxd.$Timer.currentDT - hxd.$Timer.elapsedTime;
    hxd.$Timer.elapsedTime = 1 / hxd.$Timer.wantedFPS;
    hxd.$Timer.dt = hxd.$Timer.currentDT;
  }

  static function set_tmod(v: Float): Float {
    hxd.$Timer.dt = v / hxd.$Timer.wantedFPS;
    return v;
  }

  static function skip() {
    hxd.$Timer.lastTimeStamp = sys_time();
  }

  static function get_tmod(): Float {
    return hxd.$Timer.dt * hxd.$Timer.wantedFPS;
  }

  static function reset() {
    hxd.$Timer.lastTimeStamp = sys_time();
    hxd.$Timer.currentDT = 1 / hxd.$Timer.wantedFPS;
    hxd.$Timer.dt = 1 / hxd.$Timer.wantedFPS;
  }

  static function fps(): Float {
    return 1 / hxd.$Timer.currentDT;
  }
}

