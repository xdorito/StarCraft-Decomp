// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.uv.$Fs extends hl.Class {

  dynamic function __constructor__(path: other, onContentChanged: <none>, recursive: Function, _: other) {
    recursive = if (recursive == null) {
      false;
    } else {
      recursive;
    };
    if (loop == null) {
      loop = getCurrent();
    }
    // closure capture
    <construct0>().0 = onContentChanged;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31304
    // toUtf8@11
    // fs_start_wrap_ex@31302
    var handle = fs_start_wrap_ex(loop, (path: other, events: hl.Bytes, _: Int) -> {
      if (events == null) {
      } else {
        // fromUTF8@19
      }
      path.1.contentChangedPath = fromUTF8(events);
      path.0(reg2);
      path.1.contentChangedPath = null;
    }, path.toUtf8(), recursive);
    if (handle == null) {
      // __add__@21
      // thrown@23
      throw thrown("Couldn't create a watch file for file " + path)
    }
    // __constructor__@27225
    __constructor__(this, handle);
  }
}

class hl.uv.Fs extends hl.uv.Handle {
  var contentChangedPath: <none>;

  static function __constructor__(loop: hl.uv.Fs, path: other, onContentChanged: <none>, recursive: Function, _: other) {
    recursive = if (recursive == null) {
      false;
    } else {
      recursive;
    };
    if (loop == null) {
      loop = getCurrent();
    }
    // closure capture
    <construct0>().0 = onContentChanged;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31304
    // toUtf8@11
    // fs_start_wrap_ex@31302
    var handle = fs_start_wrap_ex(loop, (path: other, events: hl.Bytes, _: Int) -> {
      if (events == null) {
      } else {
        // fromUTF8@19
      }
      path.1.contentChangedPath = fromUTF8(events);
      path.0(reg2);
      path.1.contentChangedPath = null;
    }, path.toUtf8(), recursive);
    if (handle == null) {
      // __add__@21
      // thrown@23
      throw thrown("Couldn't create a watch file for file " + path)
    }
    // __constructor__@27225
    __constructor__(this, handle);
  }
}

static function <none>(path: other, events: hl.Bytes, _: Int) {
  if (events == null) {
  } else {
    // fromUTF8@19
  }
  path.1.contentChangedPath = fromUTF8(events);
  path.0(reg2);
  path.1.contentChangedPath = null;
}

