// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.$StackItem extends hl.Enum {
  var CFunction: other;

  dynamic function Module(): other {
    return Module(reg0);
  }

  dynamic function FilePos(_: <none>, _: Int, _: other): other {
    return FilePos(reg0, reg1, reg2, reg3);
  }

  dynamic function Method(_: <none>): other {
    return Method(reg0, reg1);
  }

  dynamic function LocalFunction(): other {
    return LocalFunction(reg0);
  }
}

class haxe._CallStack.$CallStack_Impl_ extends hl.Class {

  dynamic function equalItems(item2: other): Bool {
    if (item1 == null) {
      if (item2 == null) {
      }
      return false;
    }
    switch (item1.constructorIndex) {
      case 0:
        if (item2 == null) {
          return false;
        }
        if (item2.constructorIndex == 0) {
        }
        return false;
        if (item2 == null) {
          return false;
        }
        if (item2.constructorIndex == 1) {
          var m2 = item2.0;
          var m1 = item1.0;
          if (m1 == m2) {
          }
          return false;
        }
        return false;
        if (item2 == null) {
          return false;
        }
        if (item2.constructorIndex == 2) {
          item2 = item2.0;
          var file2 = item2.1;
          var line2 = item2.2;
          var col2 = item2.3;
          var col1 = item1.3;
          var line1 = item1.2;
          var file1 = item1.1;
          item1 = item1.0;
          if (file1 == file2) {
            if (line1 == line2) {
              if (col1 == col2) {
                // equalItems@18773
              }
            }
          }
          if (equalItems(item1, item2)) {
          }
          return false;
        }
        return false;
        if (item2 == null) {
          return false;
        }
        if (item2.constructorIndex == 3) {
          var class2 = item2.0;
          var method2 = item2.1;
          var method1 = item1.1;
          var class1 = item1.0;
          if (class1 == class2) {
          }
          if (method1 == method2) {
          }
          return false;
        }
        return false;
        if (item2 == null) {
          return false;
        }
        if (item2.constructorIndex == 4) {
          var v2 = item2.0;
          var v1 = item1.0;
          if (v1 == v2) {
          }
          return false;
        }
        return false;
    }
    return false;
  }

  dynamic function itemToString(s: other) {
    switch (s.constructorIndex) {
      case 0:
        // add@377
        b.add("a C function");
      case 1:
        var m = s.0;
        // add@377
        b.add("module ");
        // add@377
        b.add(m);
      case 2:
        s = s.0;
        var file = s.1;
        var line = s.2;
        var col = s.3;
        if (s != null) {
          // itemToString@18772
          itemToString(b, s);
          // add@377
          b.add(" (");
        }
        // add@377
        b.add(file);
        // add@377
        b.add(" line ");
        // add@377
        b.add(line);
        if (col != null) {
          // add@377
          b.add(" column ");
          // add@377
          b.add(col);
        }
        if (s != null) {
          // add@377
          b.add(")");
        }
      case 3:
        var cname = s.0;
        var meth = s.1;
        if (cname == null) {
        }
        // add@377
        b.add(cname);
        // add@377
        b.add(".");
        // add@377
        b.add(meth);
      case 4:
        var n = s.0;
        // add@377
        b.add("local function #");
        // add@377
        b.add(n);
    }
  }

  dynamic function callStack(): hl.types.ArrayObj {
    // call_stack_raw@16277
    // alloc_array@333
    // call_stack_raw@16277
    if (alloc_array([missing expr], call_stack_raw(null)).length == 0) {
    } else {
      // alloc_array@333
      // array_blit@16278
      array_blit(alloc_array([missing expr], reg6.length - 1), 0, reg6, 1, reg6.length - 1);
    }
    // toHaxe@16279
    return toHaxe(alloc_array([missing expr], reg6.length - 1), null);
  }

  dynamic function toString(): <none> {
    var b = new StringBuf@3665();
    while (stack.length > 0) {
      if (stack.length <= 0) {
        var s = null;
      }
      s = stack.array[0];
      0++;
      // add@377
      b.add("
Called from ");
      // itemToString@18772
      itemToString(b, s);
    }
    // toString@380
    return b.toString();
  }

  dynamic function subtract(stack: hl.types.ArrayObj): hl.types.ArrayObj {
    var startIndex = -1;
    var i = -1;
    while (this.length > i) {
      i++;
      while (stack.length > 0) {
        var j = 0;
        j++;
        if (this.length <= i) {
        }
        if (stack.length <= j) {
        }
        // equalItems@18773
        if (equalItems(this.array[i], stack.array[j])) {
          if (0 > startIndex) {
            startIndex = i;
          }
          startIndex++;
          if (this.length <= startIndex) {
            break;
          }
        }
        startIndex = -1;
      }
      if (0 <= startIndex) {
        break;
      }
    }
    if (0 <= startIndex) {
      // slice@67
      return this.slice(0, startIndex);
    }
    return this;
  }

  dynamic function exceptionStack(): hl.types.ArrayObj {
    fullStack = if (fullStack == null) {
      false;
    } else {
      fullStack;
    };
    // toHaxe@16279
    var eStack = toHaxe(exceptionStack(), null);
    if (fullStack) {
    } else {
      // subtract@18771
    }
    return subtract(reg5, callStack());
  }
}

