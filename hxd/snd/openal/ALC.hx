// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.openal.ALC {
  static var ctx: hxd.snd.openal.Context;
  static var FALSE: Int;
  static var TRUE: Int;
  static var FREQUENCY: Int;
  static var REFRESH: Int;
  static var SYNC: Int;
  static var MONO_SOURCES: Int;
  static var STEREO_SOURCES: Int;
  static var NO_ERROR: Int;
  static var INVALID_DEVICE: Int;
  static var INVALID_CONTEXT: Int;
  static var INVALID_ENUM: Int;
  static var INVALID_VALUE: Int;
  static var OUT_OF_MEMORY: Int;
  static var MAJOR_VERSION: Int;
  static var MINOR_VERSION: Int;
  static var ATTRIBUTES_SIZE: Int;
  static var ALL_ATTRIBUTES: Int;
  static var DEFAULT_DEVICE_SPECIFIER: Int;
  static var DEVICE_SPECIFIER: Int;
  static var EXTENSIONS: Int;
  static var EXT_CAPTURE: Int;
  static var CAPTURE_DEVICE_SPECIFIER: Int;
  static var CAPTURE_DEFAULT_DEVICE_SPECIFIER: Int;
  static var CAPTURE_SAMPLES: Int;
  static var ENUMERATE_ALL_EXT: Int;
  static var DEFAULT_ALL_DEVICES_SPECIFIER: Int;
  static var ALL_DEVICES_SPECIFIER: Int;

  static function loadExtensions(alDevice: hxd.snd.openal.Device) {}

  static function openDevice(devicename: haxe.io.Bytes): hxd.snd.openal.Device {
    return new hxd.snd.openal.Device@6959();
  }

  static function getString(device: hxd.snd.openal.Device, param: Int): haxe.io.Bytes {
    // thrown@23
    throw thrown("TODO")
  }

  static function getEnumValue(device: hxd.snd.openal.Device, enumname: haxe.io.Bytes): Int {
    // thrown@23
    throw thrown("TODO")
  }

  static function destroyContext(context: hxd.snd.openal.Context) {}

  static function createContext(device: hxd.snd.openal.Device, attrlist: haxe.io.Bytes): hxd.snd.openal.Context {
    return new hxd.snd.openal.Context@6958(device);
  }

  static function makeContextCurrent(context: hxd.snd.openal.Context): Bool {
    hxd.snd.openal.$ALC.ctx = context;
    return true;
  }

  static function processContext(context: hxd.snd.openal.Context) {}

  static function getContextsDevice(context: hxd.snd.openal.Context): hxd.snd.openal.Device {
    return hxd.snd.openal.$ALC.ctx.device;
  }

  static function suspendContext(context: hxd.snd.openal.Context) {}

  static function isExtensionPresent(device: hxd.snd.openal.Device, extname: haxe.io.Bytes): Bool {
    return false;
  }

  static function closeDevice(device: hxd.snd.openal.Device): Bool {
    return true;
  }

  static function getError(device: hxd.snd.openal.Device): Int {
    return 0;
  }

  static function getCurrentContext(): hxd.snd.openal.Context {
    return hxd.snd.openal.$ALC.ctx;
  }

  static function getIntegerv(device: hxd.snd.openal.Device, param: Int, size: Int, values: haxe.io.Bytes) {
    if (param != 131075) {
      // hex@16273
      // __add__@21
      // thrown@23
      throw thrown("Unsupported param 0x" + hex(param, null))
    }
  }
}

