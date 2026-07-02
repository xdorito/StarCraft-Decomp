// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.Timer {
  var event: haxe.Event;

  dynamic function run() {}

  static function delay(f: Function, time_ms: Int): haxe.Timer {
    var t = new haxe.Timer@311(time_ms);
    // closure capture
    <construct0>().0 = f;
    // closure capture
    <construct0>().1 = t;
    // closure : <none>@30826
    t.run = (_: other) -> {
      // stop@2829
      reg0.1.stop();
      reg0.0();
    };
    return t;
  }

  static function __constructor__(time_ms: haxe.Timer, _: Int) {
    if (this.run == null) {
      // closure : run@2830
      this.run = this.run;
    }
    // closure : <none>@30827
    // addTimer@2843
    this.event = get_current().addTimer(this.<none>, time_ms / 1000, null);
  }

  function stop() {
    if (this.event != null) {
      // stop@2832
      this.event.stop();
      this.event = null;
    }
  }
}

class haxe.$Timer extends hl.Class {

  dynamic function delay(time_ms: Int): haxe.Timer {
    var t = new haxe.Timer@311(time_ms);
    // closure capture
    <construct0>().0 = f;
    // closure capture
    <construct0>().1 = t;
    // closure : <none>@30826
    t.run = (_: other) -> {
      // stop@2829
      reg0.1.stop();
      reg0.0();
    };
    return t;
  }

  dynamic function __constructor__(_: Int) {
    if (this.run == null) {
      // closure : run@2830
      this.run = this.run;
    }
    // closure : <none>@30827
    // addTimer@2843
    this.event = get_current().addTimer(this.<none>, time_ms / 1000, null);
  }
}

static function <none>(_: other) {
  // stop@2829
  reg0.1.stop();
  reg0.0();
}

static function <none>(_: haxe.Timer) {
  reg0.run();
}

