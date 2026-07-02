// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.video.$AV1 extends hl.Class {

  dynamic function __constructor__() {
    this.iter = null;
    this.codec = aom_codec_get_av1();
    if (this.codec == null) {
      // thrown@23
      throw thrown("Can't create AV1 codec")
    }
  }
}

class hl.video.AV1 {
  var codec: other;
  var iter: other;
  var : other;

  static function __constructor__(_: hl.video.AV1) {
    this.iter = null;
    this.codec = aom_codec_get_av1();
    if (this.codec == null) {
      // thrown@23
      throw thrown("Can't create AV1 codec")
    }
  }

  function decode(_: haxe.io.Bytes) {
    if (this.codec == null) {
      return;
    }
    if (frame != null) {
      // aom_codec_decode@31322
      aom_codec_decode(this.codec, frame.b, frame.length);
      this.iter = aom_codec_init_iter();
      if (this.iter == null) {
        // thrown@23
        throw thrown("Failed to alloc iterator")
      }
    } else {
      this.iter = null;
    }
  }

  function getNextFrame(_: haxe.io.Bytes): Bool {
    if (this.codec != null) {
    }
    if (this.iter == null) {
      return false;
    }
    // aom_codec_get_frame@31324
    var image = aom_codec_get_frame(this.codec, this.iter);
    if (this.iter == null) {
      // thrown@23
      throw thrown("Iterator didn't allocated properly")
    }
    if (image == null) {
      return false;
    }
    if (buffer == null) {
      return false;
    }
    // aom_image_get_buffer@31326
    aom_image_get_buffer(image, buffer.b);
    return true;
  }

  function close() {
    // aom_codec_destroy@31325
    aom_codec_destroy(this.codec);
    this.codec = null;
  }
}

