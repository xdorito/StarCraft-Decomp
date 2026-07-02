// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.ssl.$Certificate extends hl.Class {

  dynamic function loadFile(): sys.ssl.Certificate {
    return new sys.ssl.Certificate@3443([missing expr], null);
  }

  dynamic function fromString(): sys.ssl.Certificate {
    return new sys.ssl.Certificate@3443(null, null);
  }

  dynamic function __constructor__(h: other, _: sys.ssl.Certificate) {
    this.__x = x;
    this.__h = h;
  }

  dynamic function loadDefaults(): sys.ssl.Certificate {
    var x = cert_load_defaults();
    if (x != null) {
      return new sys.ssl.Certificate@3443(x, null);
    }
    var defPaths = null;
    if (systemName() != null) {
      if (systemName().length == 7) {
        // string_compare@2484
      }
    }
    if (string_compare(systemName().bytes, "Android", systemName().length) != 0) {
      if (systemName() != null) {
        if (systemName().length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(systemName().bytes, "BSD", systemName().length) != 0) {
      if (systemName() != null) {
        if (systemName().length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(systemName().bytes, "Linux", systemName().length) != 0) {
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "/system/etc/security/cacerts";
      // <none>@334
      defPaths = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = "/usr/local/share/certs/ca-root-nss.crt";
      alloc_array([missing expr], 3)[1] = "/etc/ssl/cert.pem";
      alloc_array([missing expr], 3)[2] = "/etc/openssl/certs/ca-certificates.crt";
      // <none>@334
      defPaths = <none>(alloc_array([missing expr], 3));
      // alloc_array@333
      alloc_array([missing expr], 6)[0] = "/etc/ssl/certs/ca-certificates.crt";
      alloc_array([missing expr], 6)[1] = "/etc/pki/tls/certs/ca-bundle.crt";
      alloc_array([missing expr], 6)[2] = "/etc/ssl/ca-bundle.pem";
      alloc_array([missing expr], 6)[3] = "/etc/pki/tls/cacert.pem";
      alloc_array([missing expr], 6)[4] = "/etc/ssl/certs";
      alloc_array([missing expr], 6)[5] = "/system/etc/security/cacerts";
      // <none>@334
      defPaths = <none>(alloc_array([missing expr], 6));
    }
    if (defPaths != null) {
      while (defPaths.length > 0) {
        if (defPaths.length <= 0) {
          var path = null;
        }
        path = defPaths.array[0];
        0++;
        // exists@407
        if (exists(path)) {
          // isDirectory@442
          if (isDirectory(path)) {
            // loadPath@16863
            return loadPath(path);
          }
          // loadFile@16862
          return loadFile(path);
        }
      }
    }
    return null;
  }

  dynamic function loadPath(): sys.ssl.Certificate {
    return new sys.ssl.Certificate@3443([missing expr], null);
  }
}

class sys.ssl.Certificate {
  var __h: sys.ssl.Certificate;
  var __x: other;

  static function loadFile(file: <none>): sys.ssl.Certificate {
    return new sys.ssl.Certificate@3443([missing expr], null);
  }

  static function fromString(str: <none>): sys.ssl.Certificate {
    return new sys.ssl.Certificate@3443(null, null);
  }

  static function __constructor__(x: sys.ssl.Certificate, h: other, _: sys.ssl.Certificate) {
    this.__x = x;
    this.__h = h;
  }

  static function loadDefaults(): sys.ssl.Certificate {
    var x = cert_load_defaults();
    if (x != null) {
      return new sys.ssl.Certificate@3443(x, null);
    }
    var defPaths = null;
    if (systemName() != null) {
      if (systemName().length == 7) {
        // string_compare@2484
      }
    }
    if (string_compare(systemName().bytes, "Android", systemName().length) != 0) {
      if (systemName() != null) {
        if (systemName().length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(systemName().bytes, "BSD", systemName().length) != 0) {
      if (systemName() != null) {
        if (systemName().length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(systemName().bytes, "Linux", systemName().length) != 0) {
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "/system/etc/security/cacerts";
      // <none>@334
      defPaths = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = "/usr/local/share/certs/ca-root-nss.crt";
      alloc_array([missing expr], 3)[1] = "/etc/ssl/cert.pem";
      alloc_array([missing expr], 3)[2] = "/etc/openssl/certs/ca-certificates.crt";
      // <none>@334
      defPaths = <none>(alloc_array([missing expr], 3));
      // alloc_array@333
      alloc_array([missing expr], 6)[0] = "/etc/ssl/certs/ca-certificates.crt";
      alloc_array([missing expr], 6)[1] = "/etc/pki/tls/certs/ca-bundle.crt";
      alloc_array([missing expr], 6)[2] = "/etc/ssl/ca-bundle.pem";
      alloc_array([missing expr], 6)[3] = "/etc/pki/tls/cacert.pem";
      alloc_array([missing expr], 6)[4] = "/etc/ssl/certs";
      alloc_array([missing expr], 6)[5] = "/system/etc/security/cacerts";
      // <none>@334
      defPaths = <none>(alloc_array([missing expr], 6));
    }
    if (defPaths != null) {
      while (defPaths.length > 0) {
        if (defPaths.length <= 0) {
          var path = null;
        }
        path = defPaths.array[0];
        0++;
        // exists@407
        if (exists(path)) {
          // isDirectory@442
          if (isDirectory(path)) {
            // loadPath@16863
            return loadPath(path);
          }
          // loadFile@16862
          return loadFile(path);
        }
      }
    }
    return null;
  }

  static function loadPath(path: <none>): sys.ssl.Certificate {
    return new sys.ssl.Certificate@3443([missing expr], null);
  }
}

