// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $Date extends hl.Class {

  dynamic function __constructor__(month: Int, day: Int, hour: Int, min: Int, sec: Int, _: Int) {
    // date_new@2478
    this.t = date_new(year, month, day, hour, min, sec);
  }

  dynamic function now(): Date {
    return [missing expr];
  }

  dynamic function fromTime(): Date {
    return [missing expr];
  }

  dynamic function fromInt(): Date {
    return [missing expr];
  }

  dynamic function fromString(): Date {
    return [missing expr];
  }
}

class Date {
  var t: Int;

  static function __constructor__(year: Date, month: Int, day: Int, hour: Int, min: Int, sec: Int, _: Int) {
    // date_new@2478
    this.t = date_new(year, month, day, hour, min, sec);
  }

  static function now(): Date {
    return [missing expr];
  }

  static function fromTime(t: Float): Date {
    return [missing expr];
  }

  static function fromInt(t: Int): Date {
    return [missing expr];
  }

  static function fromString(s: <none>): Date {
    return [missing expr];
  }

  function getTime(): Float {
    // date_get_time@2479
    return date_get_time(this.t);
  }

  function getFullYear(): Int {
    var v = 0;
    // date_get_inf@2480
    date_get_inf(this.t, v, null, null, null, null, null, null);
    return v;
  }

  function getMonth(): Int {
    var v = 0;
    // date_get_inf@2480
    date_get_inf(this.t, null, v, null, null, null, null, null);
    return v;
  }

  function getDate(): Int {
    var v = 0;
    // date_get_inf@2480
    date_get_inf(this.t, null, null, v, null, null, null, null);
    return v;
  }

  function getHours(): Int {
    var v = 0;
    // date_get_inf@2480
    date_get_inf(this.t, null, null, null, v, null, null, null);
    return v;
  }

  function getMinutes(): Int {
    var v = 0;
    // date_get_inf@2480
    date_get_inf(this.t, null, null, null, null, v, null, null);
    return v;
  }

  function getSeconds(): Int {
    var v = 0;
    // date_get_inf@2480
    date_get_inf(this.t, null, null, null, null, null, v, null);
    return v;
  }

  function getDay(): Int {
    var v = 0;
    // date_get_inf@2480
    date_get_inf(this.t, null, null, null, null, null, null, v);
    return v;
  }

  function getTimezoneOffset(): Int {
    var y = 0;
    var mo = 0;
    var d = 0;
    var h = 0;
    var m = 0;
    var s = 0;
    // date_get_utc_inf@2481
    date_get_utc_inf(this.t, y, mo, d, h, m, s, null);
    // date_new@2478
    return date_new(y, mo, d, h, m, s) - this.t / 60;
  }

  function toString(): <none> {
    var outLen = 0;
    // date_to_string@2482
    var bytes = date_to_string(this.t, outLen);
    return [missing expr];
  }

  function __string(): hl.Bytes {
    // toString@427
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

