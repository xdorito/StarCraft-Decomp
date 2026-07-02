// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.$InstanceBuffer extends hl.Class {
  var ELEMENT_SIZE: Int;

  dynamic function __constructor__() {
    this.triCount = 0;
    this.offset = 0;
  }
}

class h3d.impl.InstanceBuffer {
  var countBuffer: h3d.impl.BufferData;
  var data: h3d.impl.BufferData;
  var cpuData: hl.types.ArrayBytes_Int;
  var driver: h3d.impl.Driver;
  var offset: Int;
  var countOffset: Int;
  var indexCount: Int;
  var startIndex: Int;
  var triCount: Int;
  var commandCount: Int;
  var maxCommandCount: Int;
  static var ELEMENT_SIZE: Int;

  static function __constructor__(_: h3d.impl.InstanceBuffer) {
    this.triCount = 0;
    this.offset = 0;
  }

  function setCommand(indexCount: Int, startIndex: Int, _: other) {
    startIndex = if (startIndex == null) {
      0;
    } else {
      startIndex;
    };
    this.commandCount = commandCount;
    this.indexCount = indexCount;
    this.triCount = commandCount * indexCount / 3;
    this.startIndex = startIndex;
  }

  function updateTriCount(bytes: Int, _: haxe.io.Bytes) {
    this.triCount = 0;
    while (commandCount > 0) {
      var i = 0;
      i++;
      // getInt32@361
      var idxCount = bytes.getInt32(i * h3d.impl.$InstanceBuffer.ELEMENT_SIZE);
      // getInt32@361
      var instCount = bytes.getInt32(i * h3d.impl.$InstanceBuffer.ELEMENT_SIZE + 4);
      var tri = idxCount * instCount / 3;
      this.triCount = this.triCount + tri;
    }
  }

  function uploadBytes(bytes: Int, triCount: haxe.io.Bytes, _: other) {
    triCount = if (triCount == null) {
      -1;
    } else {
      triCount;
    };
    this.triCount = triCount;
    if (0 > triCount) {
      // updateTriCount@5947
      this.updateTriCount(commandCount, bytes);
    }
    this.commandCount = commandCount;
    this.indexCount = 0;
    this.driver = h3d.$Engine.CURRENT.driver;
    this.driver.<field35>(this, 0, commandCount, bytes, 0);
  }

  function allocFromBytes(bytes: Int, triCount: haxe.io.Bytes, _: other) {
    triCount = if (triCount == null) {
      -1;
    } else {
      triCount;
    };
    // dispose@5950
    this.dispose();
    this.triCount = triCount;
    if (0 > triCount) {
      // updateTriCount@5947
      this.updateTriCount(commandCount, bytes);
    }
    this.maxCommandCount = commandCount;
    this.commandCount = commandCount;
    this.indexCount = 0;
    this.driver = h3d.$Engine.CURRENT.driver;
    this.driver.<field34>(this, bytes);
  }

  function dispose() {
    if (this.data != null) {
      this.driver.<field38>(this);
    }
  }
}

