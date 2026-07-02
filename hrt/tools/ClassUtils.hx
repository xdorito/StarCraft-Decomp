// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.tools.$ClassUtils extends hl.Class {

  dynamic function getCommonClassInstance(baseClass: hl.Class): hl.Class {
    // alloc_array@333
    // <none>@334
    while (instances.get_length() > 0) {
      // get_length@552
      var i = instances.array(0);
      0++;
      // getClass@15771
      // push@64
    }
    // getCommonClass@24682
    return getCommonClass(<none>(alloc_array([missing expr], 0)), baseClass);
  }

  dynamic function getInheritance(baseClass: hl.Class): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var classes = <none>(alloc_array([missing expr], 0));
    var cl = startClass;
    while (true) {
      // unshift@71
      classes.unshift(cl);
      if (cl == baseClass) {
        break;
      }
      // getSuperClass@16364
      cl = getSuperClass(cl);
    }
    return classes;
  }

  dynamic function getCommonClass(baseClass: hl.Class): hl.Class {
    if (classes.length == 0) {
      return baseClass;
    }
    if (classes.length <= 0) {
    }
    // getInheritance@35953
    var commonDenominator = getInheritance(classes.array[0], baseClass);
    while (classes.length > 0) {
      if (classes.length <= 0) {
        var cl = null;
      }
      cl = classes.array[0];
      0++;
      // getInheritance@35953
      var inheritance = getInheritance(cl, baseClass);
      if (commonDenominator.length > inheritance.length) {
        var min = inheritance.length;
      }
      min = commonDenominator.length;
      var lastCommon = min - 1;
      while (min > 0) {
        var index = 0;
        index++;
        if (commonDenominator.length <= index) {
        }
        if (inheritance.length <= index) {
        }
        if (commonDenominator.array[index] != inheritance.array[index]) {
          lastCommon = index - 1;
          break;
        }
      }
      // slice@67
      commonDenominator = commonDenominator.slice(0, lastCommon + 1);
    }
    // pop@63
    return commonDenominator.pop();
  }
}

class hrt.tools.ClassUtils {

  static function getCommonClassInstance(instances: hl.types.ArrayDyn, baseClass: hl.Class): hl.Class {
    // alloc_array@333
    // <none>@334
    while (instances.get_length() > 0) {
      // get_length@552
      var i = instances.array(0);
      0++;
      // getClass@15771
      // push@64
    }
    // getCommonClass@24682
    return getCommonClass(<none>(alloc_array([missing expr], 0)), baseClass);
  }

  static function getInheritance(startClass: hl.Class, baseClass: hl.Class): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var classes = <none>(alloc_array([missing expr], 0));
    var cl = startClass;
    while (true) {
      // unshift@71
      classes.unshift(cl);
      if (cl == baseClass) {
        break;
      }
      // getSuperClass@16364
      cl = getSuperClass(cl);
    }
    return classes;
  }

  static function getCommonClass(classes: hl.types.ArrayObj, baseClass: hl.Class): hl.Class {
    if (classes.length == 0) {
      return baseClass;
    }
    if (classes.length <= 0) {
    }
    // getInheritance@35953
    var commonDenominator = getInheritance(classes.array[0], baseClass);
    while (classes.length > 0) {
      if (classes.length <= 0) {
        var cl = null;
      }
      cl = classes.array[0];
      0++;
      // getInheritance@35953
      var inheritance = getInheritance(cl, baseClass);
      if (commonDenominator.length > inheritance.length) {
        var min = inheritance.length;
      }
      min = commonDenominator.length;
      var lastCommon = min - 1;
      while (min > 0) {
        var index = 0;
        index++;
        if (commonDenominator.length <= index) {
        }
        if (inheritance.length <= index) {
        }
        if (commonDenominator.array[index] != inheritance.array[index]) {
          lastCommon = index - 1;
          break;
        }
      }
      // slice@67
      commonDenominator = commonDenominator.slice(0, lastCommon + 1);
    }
    // pop@63
    return commonDenominator.pop();
  }
}

