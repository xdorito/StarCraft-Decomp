// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class mpman.client.$TrieNode>

// <failed to decompile class mpman.client.TrieNode>

class mpman.client.$StringMatchingDB extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.root = new mpman.client.TrieNode@7171();
    while (raw.length > 0) {
      if (raw.length <= 0) {
        var a = null;
      }
      a = raw.array[0];
      0++;
      if (a.length <= 0) {
        continue;
      }
      // toLowerCase@1
      // charCodesFromString@37942
      // updateSubTrie@37937
      this.root.updateSubTrie(charCodesFromString(a.toLowerCase()), null);
    }
    // compute@37936
    compute(this.root);
  }

  dynamic function stringFromCharCodes(): <none> {
    var s = "";
    while (arr.length > 0) {
      if (arr.length <= 0) {
        var i = 0;
      }
      i = arr.bytes[0 << 2];
      0++;
      try {
        // fromCharCode@15
        // __add__@21
        s = s + fromCharCode(i);
      }
      // __add__@21
      s = s + "?";
    }
    return s;
  }

  dynamic function charCodesFromString(): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    if (str.length > 0) {
      if (allocI32(alloc_bytes(0), 0).length <= str.length - 1) {
        // __expand@332
        allocI32(alloc_bytes(0), 0).__expand(str.length - 1);
      }
      allocI32(alloc_bytes(0), 0).bytes[str.length - 1 << 2] = null;
    }
    var arr = allocI32(alloc_bytes(0), 0);
    while (str.length > 0) {
      var i = 0;
      i++;
      // charCodeAt@3
      if (arr.length <= i) {
        // __expand@332
        arr.__expand(i);
      }
      arr.bytes[i << 2] = str.charCodeAt(i);
    }
    return arr;
  }
}

class mpman.client.$ProfanityFilter extends hl.Class {
  var db: mpman.client.StringMatchingDB;

  dynamic function setWords() {
    mpman.client.$ProfanityFilter.db = new mpman.client.StringMatchingDB@7176(texts);
  }

  dynamic function check(): <none> {
    if (mpman.client.$ProfanityFilter.db == null) {
      return text;
    }
    // check@37945
    return mpman.client.$ProfanityFilter.db.check(text);
  }
}

class mpman.client.StringMatchingDB {
  var root: mpman.client.TrieNode;

  static function __constructor__(raw: mpman.client.StringMatchingDB, _: hl.types.ArrayObj) {
    this.root = new mpman.client.TrieNode@7171();
    while (raw.length > 0) {
      if (raw.length <= 0) {
        var a = null;
      }
      a = raw.array[0];
      0++;
      if (a.length <= 0) {
        continue;
      }
      // toLowerCase@1
      // charCodesFromString@37942
      // updateSubTrie@37937
      this.root.updateSubTrie(charCodesFromString(a.toLowerCase()), null);
    }
    // compute@37936
    compute(this.root);
  }

  static function stringFromCharCodes(arr: hl.types.ArrayBytes_Int): <none> {
    var s = "";
    while (arr.length > 0) {
      if (arr.length <= 0) {
        var i = 0;
      }
      i = arr.bytes[0 << 2];
      0++;
      try {
        // fromCharCode@15
        // __add__@21
        s = s + fromCharCode(i);
      }
      // __add__@21
      s = s + "?";
    }
    return s;
  }

  static function charCodesFromString(str: <none>): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    if (str.length > 0) {
      if (allocI32(alloc_bytes(0), 0).length <= str.length - 1) {
        // __expand@332
        allocI32(alloc_bytes(0), 0).__expand(str.length - 1);
      }
      allocI32(alloc_bytes(0), 0).bytes[str.length - 1 << 2] = null;
    }
    var arr = allocI32(alloc_bytes(0), 0);
    while (str.length > 0) {
      var i = 0;
      i++;
      // charCodeAt@3
      if (arr.length <= i) {
        // __expand@332
        arr.__expand(i);
      }
      arr.bytes[i << 2] = str.charCodeAt(i);
    }
    return arr;
  }

  function check(_: <none>): <none> {
    // charCodesFromString@37942
    var result = charCodesFromString(text);
    // alloc_array@333
    // <none>@334
    var lens = <none>(alloc_array([missing expr], 0));
    // toLowerCase@1
    // charCodesFromString@37942
    var values = charCodesFromString(text.toLowerCase());
    var next = {node: this.root, pos: 0};
    while (next != null) {
      // check@37938
      next = next.node.check(values, next.pos, lens);
    }
    if (lens.length == 0) {
      return text;
    }
    while (lens.length > 0) {
      if (lens.length <= 0) {
        var i = null;
      }
      i = lens.array[0];
      0++;
      while (i.pos + i.length > i.pos) {
        var j = i.pos;
        j++;
        if (result.length <= j) {
          // __expand@332
          result.__expand(j);
        }
        result.bytes[j << 2] = 42;
      }
    }
    // stringFromCharCodes@37943
    return stringFromCharCodes(result);
  }
}

class mpman.client.ProfanityFilter {
  static var db: mpman.client.StringMatchingDB;

  static function setWords(texts: hl.types.ArrayObj) {
    mpman.client.$ProfanityFilter.db = new mpman.client.StringMatchingDB@7176(texts);
  }

  static function check(text: <none>): <none> {
    if (mpman.client.$ProfanityFilter.db == null) {
      return text;
    }
    // check@37945
    return mpman.client.$ProfanityFilter.db.check(text);
  }
}

