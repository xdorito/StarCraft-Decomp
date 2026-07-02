// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.debug._FpsGraph.FrameData_Impl_ {

  static function get(this: shiro.debug.FrameDataImpl, index: Int): Float {
    if (this.max <= this.tail + index) {
    }
    if (this.arr.length <= this.tail + index - this.max) {
    }
    return this.arr.bytes[this.tail + index - this.max << 3];
  }

  static function _hx_new(max: Int): shiro.debug.FrameDataImpl {
    return new shiro.debug.FrameDataImpl@9731(max);
  }
}

