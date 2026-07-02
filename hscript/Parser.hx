// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hscript.$Parser extends hl.Class {

  dynamic function __constructor__() {
    this.uid = 0;
    this.preprocesorValues = new haxe.ds.StringMap@137();
    this.line = 1;
    this.opChars = "+*/-=!><&|^%~";
    this.identChars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_";
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "%";
    // <none>@334
    alloc_array([missing expr], 13)[0] = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "*";
    alloc_array([missing expr], 2)[1] = "/";
    // <none>@334
    alloc_array([missing expr], 13)[1] = <none>(alloc_array([missing expr], 2));
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "+";
    alloc_array([missing expr], 2)[1] = "-";
    // <none>@334
    alloc_array([missing expr], 13)[2] = <none>(alloc_array([missing expr], 2));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = "<<";
    alloc_array([missing expr], 3)[1] = ">>";
    alloc_array([missing expr], 3)[2] = ">>>";
    // <none>@334
    alloc_array([missing expr], 13)[3] = <none>(alloc_array([missing expr], 3));
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = "|";
    alloc_array([missing expr], 3)[1] = "&";
    alloc_array([missing expr], 3)[2] = "^";
    // <none>@334
    alloc_array([missing expr], 13)[4] = <none>(alloc_array([missing expr], 3));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "??";
    // <none>@334
    alloc_array([missing expr], 13)[5] = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 6)[0] = "==";
    alloc_array([missing expr], 6)[1] = "!=";
    alloc_array([missing expr], 6)[2] = ">";
    alloc_array([missing expr], 6)[3] = "<";
    alloc_array([missing expr], 6)[4] = ">=";
    alloc_array([missing expr], 6)[5] = "<=";
    // <none>@334
    alloc_array([missing expr], 13)[6] = <none>(alloc_array([missing expr], 6));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "...";
    // <none>@334
    alloc_array([missing expr], 13)[7] = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "&&";
    // <none>@334
    alloc_array([missing expr], 13)[8] = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "||";
    // <none>@334
    alloc_array([missing expr], 13)[9] = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 13)[0] = "=";
    alloc_array([missing expr], 13)[1] = "+=";
    alloc_array([missing expr], 13)[2] = "-=";
    alloc_array([missing expr], 13)[3] = "*=";
    alloc_array([missing expr], 13)[4] = "/=";
    alloc_array([missing expr], 13)[5] = "%=";
    alloc_array([missing expr], 13)[6] = "<<=";
    alloc_array([missing expr], 13)[7] = ">>=";
    alloc_array([missing expr], 13)[8] = ">>>=";
    alloc_array([missing expr], 13)[9] = "|=";
    alloc_array([missing expr], 13)[10] = "&=";
    alloc_array([missing expr], 13)[11] = "^=";
    alloc_array([missing expr], 13)[12] = "=>";
    // <none>@334
    alloc_array([missing expr], 13)[10] = <none>(alloc_array([missing expr], 13));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "->";
    // <none>@334
    alloc_array([missing expr], 13)[11] = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "in";
    alloc_array([missing expr], 2)[1] = "is";
    // <none>@334
    alloc_array([missing expr], 13)[12] = <none>(alloc_array([missing expr], 2));
    // <none>@334
    var priorities = <none>(alloc_array([missing expr], 13));
    this.opPriority = new haxe.ds.StringMap@137();
    this.opRightAssoc = new haxe.ds.StringMap@137();
    while (priorities.length > 0) {
      var i = 0;
      i++;
      if (priorities.length <= i) {
      }
      if (priorities.array[i].length <= 0) {
      }
      if (priorities.array[i].array[0] == "=") {
        var isEq = true;
      }
      isEq = false;
      if (priorities.length <= i) {
      }
      while (priorities.array[i].length > 0) {
        if (priorities.array[i].length <= 0) {
          var x = null;
        }
        x = priorities.array[i].array[0];
        0++;
        // set@533
        this.opPriority.set(x, i);
        if (isEq) {
          // set@533
          this.opRightAssoc.set(x, true);
        }
      }
    }
    x = "!";
    if (x != "++") {
    }
    if (x == "--") {
    }
    // set@533
    this.opPriority.set(x, -2);
    var x1 = "++";
    if (x1 != "++") {
    }
    if (x1 == "--") {
    }
    // set@533
    this.opPriority.set(x1, -2);
    var x2 = "--";
    if (x2 != "++") {
    }
    if (x2 == "--") {
    }
    // set@533
    this.opPriority.set(x2, -2);
    var x3 = "~";
    if (x3 != "++") {
    }
    if (x3 == "--") {
    }
    // set@533
    this.opPriority.set(x3, -2);
  }
}

// <failed to decompile class hscript.Parser>

class hscript.$Token extends hl.Enum {
  var TBkClose: other;
  var TBkOpen: other;
  var TBrClose: other;
  var TBrOpen: other;
  var TComma: other;
  var TDot: other;
  var TDoubleDot: other;
  var TEof: other;
  var TPClose: other;
  var TPOpen: other;
  var TQuestion: other;
  var TQuestionDot: other;
  var TSemicolon: other;

  dynamic function TMeta(): other {
    return TMeta(reg0);
  }

  dynamic function TId(): other {
    return TId(reg0);
  }

  dynamic function TOp(): other {
    return TOp(reg0);
  }

  dynamic function TPrepro(): other {
    return TPrepro(reg0);
  }

  dynamic function TConst(): other {
    return TConst(reg0);
  }
}

static function <none>(args: hscript.Parser, _: hl.types.ArrayObj): other {
  // token@18003
  var t = args.token();
  if (t.constructorIndex == 3) {
    if (t.0 != "->") {
      // unexpected@17968
    }
  } else {
    // unexpected@17968
  }
  // parseType@17993
  return CTFun(reg1, args.parseType());
}

