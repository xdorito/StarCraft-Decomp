// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.debug.$DOptions extends hl.Class {

  dynamic function __constructor__(_: Int) {
    this.group = group;
    this.duration = 0;
    this.color = 16776960;
    this.lineSize = 2;
  }

  dynamic function For(): lib.debug.DOptions {
    return new lib.debug.DOptions@4692(group);
  }

  dynamic function Default(): lib.debug.DOptions {
    return new lib.debug.DOptions@4692(0);
  }
}

class lib.debug.DOptions {
  var group: Int;
  var duration: Float;
  var lineSize: Float;
  var color: Int;

  static function __constructor__(group: lib.debug.DOptions, _: Int) {
    this.group = group;
    this.duration = 0;
    this.color = 16776960;
    this.lineSize = 2;
  }

  static function For(group: Int): lib.debug.DOptions {
    return new lib.debug.DOptions@4692(group);
  }

  static function Default(): lib.debug.DOptions {
    return new lib.debug.DOptions@4692(0);
  }

  function WithDuration(_: Float): lib.debug.DOptions {
    this.duration = value;
    return this;
  }

  function Permanent(): lib.debug.DOptions {
    this.duration = -1;
    return this;
  }

  function WithLineSize(_: Float): lib.debug.DOptions {
    this.lineSize = value;
    return this;
  }

  function WithColor(_: Int): lib.debug.DOptions {
    this.color = value;
    return this;
  }

  function Red(): lib.debug.DOptions {
    this.color = 16711680;
    return this;
  }

  function Green(): lib.debug.DOptions {
    this.color = 65280;
    return this;
  }

  function Blue(): lib.debug.DOptions {
    this.color = 255;
    return this;
  }

  function Magenta(): lib.debug.DOptions {
    this.color = 16711935;
    return this;
  }

  function Yellow(): lib.debug.DOptions {
    this.color = 16776960;
    return this;
  }

  function Cyan(): lib.debug.DOptions {
    this.color = 65535;
    return this;
  }

  function Pink(): lib.debug.DOptions {
    this.color = 15204605;
    return this;
  }

  function Purple(): lib.debug.DOptions {
    this.color = 8651007;
    return this;
  }

  function White(): lib.debug.DOptions {
    this.color = 16777215;
    return this;
  }

  function Black(): lib.debug.DOptions {
    this.color = 0;
    return this;
  }
}

