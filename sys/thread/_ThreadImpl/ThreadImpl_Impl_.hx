// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.thread._ThreadImpl.ThreadImpl_Impl_ {

  static function setName(impl: other, name: <none>) {
    // toUtf8@11
    // thread_set_name@19310
    thread_set_name(impl, name.toUtf8());
  }

  static function getName(impl: other): <none> {
    // thread_get_name@19312
    var name = thread_get_name(impl);
    if (name == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(name);
  }
}

