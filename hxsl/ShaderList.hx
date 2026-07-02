// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hxsl.ShaderList>

// <failed to decompile class hxsl.$ShaderList>

class hxsl._ShaderList.$ShaderIterator extends hl.Class {

  dynamic function __constructor__(last: hxsl.ShaderList, _: hxsl.ShaderList) {
    this.l = l;
    this.last = last;
  }
}

class hxsl._ShaderList.ShaderIterator {
  var l: hxsl.ShaderList;
  var last: hxsl.ShaderList;

  static function __constructor__(l: hxsl._ShaderList.ShaderIterator, last: hxsl.ShaderList, _: hxsl.ShaderList) {
    this.l = l;
    this.last = last;
  }

  function hasNext(): Bool {
    if (this.l != this.last) {
    }
    return false;
  }

  function next(): hxsl.Shader {
    var s = this.l.s;
    this.l = this.l.next;
    return s;
  }
}

