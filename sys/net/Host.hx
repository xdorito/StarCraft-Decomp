// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.net.$Host extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.host = name;
    // utf16_to_utf8@335
    // host_resolve@19435
    this.ip = host_resolve(utf16_to_utf8(name.bytes, 0, null));
    if (this.ip == -1) {
      // thrown@23
      throw thrown(new SysError@10314("Unresolved host "))
    }
  }

  dynamic function localhost(): <none> {
    // fromUTF8@19
    return fromUTF8(host_local());
  }
}

class sys.net.Host {
  var host: <none>;
  var ip: Int;

  static function __constructor__(name: sys.net.Host, _: <none>) {
    this.host = name;
    // utf16_to_utf8@335
    // host_resolve@19435
    this.ip = host_resolve(utf16_to_utf8(name.bytes, 0, null));
    if (this.ip == -1) {
      // thrown@23
      throw thrown(new SysError@10314("Unresolved host "))
    }
  }

  static function localhost(): <none> {
    // fromUTF8@19
    return fromUTF8(host_local());
  }

  function toString(): <none> {
    // host_to_string@19436
    // fromUTF8@19
    return fromUTF8(host_to_string(this.ip));
  }

  function __string(): hl.Bytes {
    // toString@19352
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

