// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$DroppedFile extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    this.file = file;
  }
}

class hxd.$DropFileEvent extends hl.Class {

  dynamic function __constructor__(dx: hl.types.ArrayObj, dy: Int, _: Int) {
    this.files = files;
    this.dropX = dx;
    this.dropY = dy;
  }
}

class hxd.DropFileEvent {
  var files: hl.types.ArrayObj;
  var dropX: Int;
  var dropY: Int;

  static function __constructor__(files: hxd.DropFileEvent, dx: hl.types.ArrayObj, dy: Int, _: Int) {
    this.files = files;
    this.dropX = dx;
    this.dropY = dy;
  }

  function get_file(): hxd.DroppedFile {
    if (this.files.length <= 0) {
    }
    return this.files.array[0];
  }
}

