// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $DateTools extends hl.Class {
  var DAY_SHORT_NAMES: hl.types.ArrayObj;
  var DAY_NAMES: hl.types.ArrayObj;
  var MONTH_SHORT_NAMES: hl.types.ArrayObj;
  var MONTH_NAMES: hl.types.ArrayObj;

  dynamic function __format_get(e: <none>): <none> {
    if (e != null) {
      if (e.length == 1) {
        // string_compare@2484
      }
    }
    if (string_compare(e.bytes, "%", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "A", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "B", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "C", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "D", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "F", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "M", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "R", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "S", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "T", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "Y", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "a", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "d", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "e", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "b", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
      if (string_compare(e.bytes, "h", e.length) != 0) {
        if (e != null) {
          if (e.length == 1) {
            // string_compare@2484
          }
        }
      }
    }
    if (string_compare(e.bytes, "H", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
      if (string_compare(e.bytes, "k", e.length) != 0) {
        if (e != null) {
          if (e.length == 1) {
            // string_compare@2484
          }
        }
      }
    }
    if (string_compare(e.bytes, "I", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
      if (string_compare(e.bytes, "l", e.length) != 0) {
        if (e != null) {
          if (e.length == 1) {
            // string_compare@2484
          }
        }
      }
    }
    if (string_compare(e.bytes, "m", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "n", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "p", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "r", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "s", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "t", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "u", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "w", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "y", e.length) != 0) {
      new dynobj@10325()["fileName"] = "DateTools.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "DateTools";
      new dynobj@10325()["methodName"] = "__format_get";
      throw new haxe.exceptions.NotImplementedException@10324("Date.format %", null, new dynobj@10325())
      return "%";
      // getDay@425
      if ($DateTools.DAY_NAMES.length <= d.getDay()) {
      }
      return $DateTools.DAY_NAMES.array[d.getDay()];
      // getMonth@420
      if ($DateTools.MONTH_NAMES.length <= d.getMonth()) {
      }
      return $DateTools.MONTH_NAMES.array[d.getMonth()];
      // getFullYear@419
      // string@388
      // lpad@2504
      return lpad(string(d.getFullYear() / 100), "0", 2);
      // __format@2502
      return __format(d, "%m/%d/%y");
      // __format@2502
      return __format(d, "%Y-%m-%d");
      // getMinutes@423
      // string@388
      // lpad@2504
      return lpad(string(d.getMinutes()), "0", 2);
      // __format@2502
      return __format(d, "%H:%M");
      // getSeconds@424
      // string@388
      // lpad@2504
      return lpad(string(d.getSeconds()), "0", 2);
      // __format@2502
      return __format(d, "%H:%M:%S");
      // getFullYear@419
      // string@388
      return string(d.getFullYear());
      // getDay@425
      if ($DateTools.DAY_SHORT_NAMES.length <= d.getDay()) {
      }
      return $DateTools.DAY_SHORT_NAMES.array[d.getDay()];
      // getDate@421
      // string@388
      // lpad@2504
      return lpad(string(d.getDate()), "0", 2);
      // getDate@421
      // string@388
      return string(d.getDate());
      // getMonth@420
      if ($DateTools.MONTH_SHORT_NAMES.length <= d.getMonth()) {
      }
      return $DateTools.MONTH_SHORT_NAMES.array[d.getMonth()];
      // getHours@422
      // string@388
      if (e == "H") {
      }
      // lpad@2504
      return lpad(string(d.getHours()), " ", 2);
      // getHours@422
      var hour = d.getHours() % 12;
      if (hour == 0) {
      }
      // string@388
      if (e == "I") {
      }
      // lpad@2504
      return lpad(string(hour), " ", 2);
      // getMonth@420
      // string@388
      // lpad@2504
      return lpad(string(d.getMonth() + 1), "0", 2);
      return "
";
      // getHours@422
      if (d.getHours() > 11) {
        return "PM";
      }
      return "AM";
      // __format@2502
      return __format(d, "%I:%M:%S %p");
      // getTime@418
      // string@388
      return string(d.getTime() / 1000);
      return "	";
      // getDay@425
      var t = d.getDay();
      if (t == 0) {
        return "7";
      }
      // string@388
      return string(t);
      // getDay@425
      // string@388
      return string(d.getDay());
    }
    // getFullYear@419
    // string@388
    // lpad@2504
    return lpad(string(d.getFullYear() % 100), "0", 2);
  }

  dynamic function format(f: <none>): <none> {
    // __format@2502
    return __format(d, f);
  }

  dynamic function __format(f: <none>): <none> {
    var r = new StringBuf@3665();
    var p = 0;
    while (true) {
      // indexOf@5
      var np = f.indexOf("%", p);
      if (0 > np) {
        break;
      }
      // addSub@378
      r.addSub(f, p, np - p);
      // substr@8
      // __format_get@2483
      // add@377
      r.add(__format_get(d, f.substr(np + 1, 1)));
      p = np + 2;
    }
    // addSub@378
    r.addSub(f, p, f.length - p);
    // toString@380
    return r.toString();
  }
}

class DateTools {
  static var DAY_SHORT_NAMES: hl.types.ArrayObj;
  static var DAY_NAMES: hl.types.ArrayObj;
  static var MONTH_SHORT_NAMES: hl.types.ArrayObj;
  static var MONTH_NAMES: hl.types.ArrayObj;

  static function __format_get(d: Date, e: <none>): <none> {
    if (e != null) {
      if (e.length == 1) {
        // string_compare@2484
      }
    }
    if (string_compare(e.bytes, "%", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "A", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "B", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "C", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "D", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "F", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "M", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "R", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "S", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "T", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "Y", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "a", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "d", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "e", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "b", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
      if (string_compare(e.bytes, "h", e.length) != 0) {
        if (e != null) {
          if (e.length == 1) {
            // string_compare@2484
          }
        }
      }
    }
    if (string_compare(e.bytes, "H", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
      if (string_compare(e.bytes, "k", e.length) != 0) {
        if (e != null) {
          if (e.length == 1) {
            // string_compare@2484
          }
        }
      }
    }
    if (string_compare(e.bytes, "I", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
      if (string_compare(e.bytes, "l", e.length) != 0) {
        if (e != null) {
          if (e.length == 1) {
            // string_compare@2484
          }
        }
      }
    }
    if (string_compare(e.bytes, "m", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "n", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "p", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "r", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "s", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "t", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "u", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "w", e.length) != 0) {
      if (e != null) {
        if (e.length == 1) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(e.bytes, "y", e.length) != 0) {
      new dynobj@10325()["fileName"] = "DateTools.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "DateTools";
      new dynobj@10325()["methodName"] = "__format_get";
      throw new haxe.exceptions.NotImplementedException@10324("Date.format %", null, new dynobj@10325())
      return "%";
      // getDay@425
      if ($DateTools.DAY_NAMES.length <= d.getDay()) {
      }
      return $DateTools.DAY_NAMES.array[d.getDay()];
      // getMonth@420
      if ($DateTools.MONTH_NAMES.length <= d.getMonth()) {
      }
      return $DateTools.MONTH_NAMES.array[d.getMonth()];
      // getFullYear@419
      // string@388
      // lpad@2504
      return lpad(string(d.getFullYear() / 100), "0", 2);
      // __format@2502
      return __format(d, "%m/%d/%y");
      // __format@2502
      return __format(d, "%Y-%m-%d");
      // getMinutes@423
      // string@388
      // lpad@2504
      return lpad(string(d.getMinutes()), "0", 2);
      // __format@2502
      return __format(d, "%H:%M");
      // getSeconds@424
      // string@388
      // lpad@2504
      return lpad(string(d.getSeconds()), "0", 2);
      // __format@2502
      return __format(d, "%H:%M:%S");
      // getFullYear@419
      // string@388
      return string(d.getFullYear());
      // getDay@425
      if ($DateTools.DAY_SHORT_NAMES.length <= d.getDay()) {
      }
      return $DateTools.DAY_SHORT_NAMES.array[d.getDay()];
      // getDate@421
      // string@388
      // lpad@2504
      return lpad(string(d.getDate()), "0", 2);
      // getDate@421
      // string@388
      return string(d.getDate());
      // getMonth@420
      if ($DateTools.MONTH_SHORT_NAMES.length <= d.getMonth()) {
      }
      return $DateTools.MONTH_SHORT_NAMES.array[d.getMonth()];
      // getHours@422
      // string@388
      if (e == "H") {
      }
      // lpad@2504
      return lpad(string(d.getHours()), " ", 2);
      // getHours@422
      var hour = d.getHours() % 12;
      if (hour == 0) {
      }
      // string@388
      if (e == "I") {
      }
      // lpad@2504
      return lpad(string(hour), " ", 2);
      // getMonth@420
      // string@388
      // lpad@2504
      return lpad(string(d.getMonth() + 1), "0", 2);
      return "
";
      // getHours@422
      if (d.getHours() > 11) {
        return "PM";
      }
      return "AM";
      // __format@2502
      return __format(d, "%I:%M:%S %p");
      // getTime@418
      // string@388
      return string(d.getTime() / 1000);
      return "	";
      // getDay@425
      var t = d.getDay();
      if (t == 0) {
        return "7";
      }
      // string@388
      return string(t);
      // getDay@425
      // string@388
      return string(d.getDay());
    }
    // getFullYear@419
    // string@388
    // lpad@2504
    return lpad(string(d.getFullYear() % 100), "0", 2);
  }

  static function format(d: Date, f: <none>): <none> {
    // __format@2502
    return __format(d, f);
  }

  static function __format(d: Date, f: <none>): <none> {
    var r = new StringBuf@3665();
    var p = 0;
    while (true) {
      // indexOf@5
      var np = f.indexOf("%", p);
      if (0 > np) {
        break;
      }
      // addSub@378
      r.addSub(f, p, np - p);
      // substr@8
      // __format_get@2483
      // add@377
      r.add(__format_get(d, f.substr(np + 1, 1)));
      p = np + 2;
    }
    // addSub@378
    r.addSub(f, p, f.length - p);
    // toString@380
    return r.toString();
  }
}

