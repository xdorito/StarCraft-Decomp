// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.pak.FileSeek {

  static function seek(f: sys.io.FileInput, pos: Float, mode: other) {
    // file_seek2@36603
    if (!file_seek2(f.__f, pos, mode.constructorIndex)) {
      // thrown@23
      throw thrown(Custom("seek2 failure()"))
    }
  }
}

