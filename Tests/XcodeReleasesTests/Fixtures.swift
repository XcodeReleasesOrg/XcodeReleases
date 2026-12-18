import Foundation

/// Real entries copied from https://xcodereleases.com/api/1/all.json, chosen to cover the format's variations.
/// Newest first, like the endpoints.
enum Fixtures {

    /// Positions of the entries in ``sample``.
    enum Index {
        /// Xcode 27.3: current, two Xcode links (.xip and .aea) and release notes.
        static let current = 0
        /// Xcode 27.3 RC 1: identical download to the release.
        static let releaseCandidate = 1
        /// Xcode 16.2: simulator runtime links for iOS, watchOS, tvOS and visionOS.
        static let simulatorRuntimes = 2
        /// Xcode 9.3 beta 4: SDK versions with only a build, no release notes.
        static let beta = 3
        /// Xcode 8.2.1: a compiler version with only a number (llvm).
        static let numberOnlyCompiler = 4
        /// Xcode 12.1: a "gm" release.
        static let gm = 5
        /// Xcode 12.1 GM Seed 1.
        static let gmSeed = 6
        /// Xcode 5.1 DP 2: no SDKs, compilers or links.
        static let developerPreview = 7
        /// Xcode Tools 2.2.1: an early, differently named release with gcc.
        static let xcodeTools = 8
        /// Xcode 26.6: a universal download for arm64 and x86_64.
        static let universal = 9
    }

    static let sample = #"""
[
  {
    "compilers": [
      {
        "name": "clang",
        "version": {
          "build": "2100.5.3.3",
          "number": "21.0.0"
        }
      },
      {
        "name": "swift",
        "version": {
          "build": "6.4.4.3.6",
          "number": "6.4.4"
        }
      }
    ],
    "isCurrent": true,
    "links": [
      {
        "architectures": [
          "arm64"
        ],
        "checksums": {
          "sha1": "fcff971a9c3737d807eca5d1ee96dca1606b2544"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 2072504600,
        "url": "https://download.developer.apple.com/Developer_Tools/Xcode_27.3/Xcode_27.3.xip"
      },
      {
        "architectures": [
          "arm64"
        ],
        "checksums": {
          "sha1": "2fff63793d86d398152afac551f1e73a0af7935c"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 2171974954,
        "url": "https://download.developer.apple.com/Developer_Tools/Xcode_27.3/Xcode_27.3.aea"
      },
      {
        "kind": {
          "name": "Release Notes"
        },
        "url": "https://developer.apple.com/documentation/xcode-release-notes/xcode-27_3-release-notes"
      }
    ],
    "name": "Xcode",
    "releaseDate": {
      "day": 14,
      "month": 12,
      "year": 2026
    },
    "releaseKind": {
      "name": "release"
    },
    "sdks": [
      {
        "platform": "macOS",
        "version": {
          "build": "26C57",
          "number": "27.3"
        }
      },
      {
        "platform": "iOS",
        "version": {
          "build": "24C60",
          "number": "27.3"
        }
      },
      {
        "platform": "watchOS",
        "version": {
          "build": "24S306",
          "number": "27.3"
        }
      },
      {
        "platform": "tvOS",
        "version": {
          "build": "24K308",
          "number": "27.3"
        }
      },
      {
        "platform": "visionOS",
        "version": {
          "build": "24N308",
          "number": "27.3"
        }
      }
    ],
    "supportedOSRange": {
      "minimum": {
        "number": "26.6"
      }
    },
    "version": {
      "build": "27C47",
      "number": "27.3"
    }
  },
  {
    "compilers": [
      {
        "name": "clang",
        "version": {
          "build": "2100.5.3.3",
          "number": "21.0.0"
        }
      },
      {
        "name": "swift",
        "version": {
          "build": "6.4.4.3.6",
          "number": "6.4.4"
        }
      }
    ],
    "links": [
      {
        "architectures": [
          "arm64"
        ],
        "checksums": {
          "sha1": "fcff971a9c3737d807eca5d1ee96dca1606b2544"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 2072504600,
        "url": "https://download.developer.apple.com/Developer_Tools/Xcode_27.3_Release_Candidate/Xcode_27.3_Release_Candidate.xip"
      },
      {
        "architectures": [
          "arm64"
        ],
        "checksums": {
          "sha1": "2fff63793d86d398152afac551f1e73a0af7935c"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 2171974954,
        "url": "https://download.developer.apple.com/Developer_Tools/Xcode_27.3_Release_Candidate/Xcode_27.3_Release_Candidate.aea"
      },
      {
        "kind": {
          "name": "Release Notes"
        },
        "url": "https://developer.apple.com/documentation/xcode-release-notes/xcode-27_3-release-notes"
      }
    ],
    "name": "Xcode",
    "releaseDate": {
      "day": 7,
      "month": 12,
      "year": 2026
    },
    "releaseKind": {
      "name": "rc",
      "number": 1
    },
    "sdks": [
      {
        "platform": "macOS",
        "version": {
          "build": "26C57",
          "number": "27.3"
        }
      },
      {
        "platform": "iOS",
        "version": {
          "build": "24C60",
          "number": "27.3"
        }
      },
      {
        "platform": "watchOS",
        "version": {
          "build": "24S306",
          "number": "27.3"
        }
      },
      {
        "platform": "tvOS",
        "version": {
          "build": "24K308",
          "number": "27.3"
        }
      },
      {
        "platform": "visionOS",
        "version": {
          "build": "24N308",
          "number": "27.3"
        }
      }
    ],
    "supportedOSRange": {
      "minimum": {
        "number": "26.6"
      }
    },
    "version": {
      "build": "27C47",
      "number": "27.3"
    }
  },
  {
    "compilers": [
      {
        "name": "clang",
        "version": {
          "build": "1600.0.26.6",
          "number": "16.0.0"
        }
      },
      {
        "name": "swift",
        "version": {
          "build": "6.0.3.1.10",
          "number": "6.0.3"
        }
      }
    ],
    "links": [
      {
        "checksums": {
          "sha1": "aa1a3f12d4217ab04ea4064f40e92399192e15f9"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 2969019672,
        "url": "https://download.developer.apple.com/Developer_Tools/Xcode_16.2/Xcode_16.2.xip"
      },
      {
        "kind": {
          "name": "Release Notes"
        },
        "url": "https://developer.apple.com/documentation/xcode-release-notes/xcode-16_2-release-notes"
      },
      {
        "checksums": {
          "sha1": "6acc1d48e85b22042f85cf63ef0f1e0ea4fdadc2"
        },
        "kind": {
          "name": "Simulator Runtime",
          "platform": "iOS"
        },
        "url": "https://download.developer.apple.com/Developer_Tools/iOS_18.2_Simulator_Runtime/iOS_18.2_Simulator_Runtime.dmg"
      },
      {
        "checksums": {
          "sha1": "fd88f12032b943ad29c04d18766aebe8a9dc56d2"
        },
        "kind": {
          "name": "Simulator Runtime",
          "platform": "watchOS"
        },
        "url": "https://download.developer.apple.com/Developer_Tools/watchOS_11.2_Simulator_Runtime/watchOS_11.2_Simulator_Runtime.dmg"
      },
      {
        "checksums": {
          "sha1": "8f34361e276d7c89d11a510fc10e5c6069fbb4a9"
        },
        "kind": {
          "name": "Simulator Runtime",
          "platform": "tvOS"
        },
        "url": "https://download.developer.apple.com/Developer_Tools/tvOS_18.2_Simulator_Runtime/tvOS_18.2_Simulator_Runtime.dmg"
      },
      {
        "checksums": {
          "sha1": "5092ec8e37814e5e3963de26287711031384c83e"
        },
        "kind": {
          "name": "Simulator Runtime",
          "platform": "visionOS"
        },
        "url": "https://download.developer.apple.com/Developer_Tools/visionOS_2.2_Simulator_Runtime/visionOS_2.2_Simulator_Runtime.dmg"
      }
    ],
    "name": "Xcode",
    "releaseDate": {
      "day": 11,
      "month": 12,
      "year": 2024
    },
    "releaseKind": {
      "name": "release"
    },
    "sdks": [
      {
        "platform": "macOS",
        "version": {
          "build": "24C94",
          "number": "15.2"
        }
      },
      {
        "platform": "iOS",
        "version": {
          "build": "22C146",
          "number": "18.2"
        }
      },
      {
        "platform": "watchOS",
        "version": {
          "build": "22S97",
          "number": "11.2"
        }
      },
      {
        "platform": "tvOS",
        "version": {
          "build": "22K152",
          "number": "18.2"
        }
      },
      {
        "platform": "visionOS",
        "version": {
          "build": "22N799",
          "number": "2.2"
        }
      }
    ],
    "supportedOSRange": {
      "minimum": {
        "number": "14.5"
      }
    },
    "version": {
      "build": "16C5032a",
      "number": "16.2"
    }
  },
  {
    "compilers": [
      {
        "name": "clang",
        "version": {
          "build": "902.0.37.1",
          "number": "9.1.0"
        }
      },
      {
        "name": "swift",
        "version": {
          "build": "902.0.43",
          "number": "4.1"
        }
      }
    ],
    "links": [
      {
        "checksums": {
          "sha1": "cb213d2a7164c62ee312d9f6aa89e5b1e7e5630d"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 5538868446,
        "url": "https://download.developer.apple.com/Developer_Tools/Xcode_9.3_beta_4/Xcode_9.3_beta_4.xip"
      }
    ],
    "name": "Xcode",
    "releaseDate": {
      "day": 5,
      "month": 3,
      "year": 2018
    },
    "releaseKind": {
      "name": "beta",
      "number": 4
    },
    "sdks": [
      {
        "platform": "macOS",
        "version": {
          "build": "17E170c"
        }
      },
      {
        "platform": "iOS",
        "version": {
          "build": "15E5201e"
        }
      },
      {
        "platform": "watchOS",
        "version": {
          "build": "15T5199e"
        }
      },
      {
        "platform": "tvOS",
        "version": {
          "build": "15L5198d"
        }
      }
    ],
    "supportedOSRange": {
      "minimum": {
        "number": "10.13.2"
      }
    },
    "version": {
      "build": "9Q127n",
      "number": "9.3"
    }
  },
  {
    "compilers": [
      {
        "name": "llvm",
        "version": {
          "number": "3.9.0"
        }
      },
      {
        "name": "clang",
        "version": {
          "build": "800.0.42.1",
          "number": "8.0.0"
        }
      },
      {
        "name": "swift",
        "version": {
          "build": "800.0.63",
          "number": "3.0.2"
        }
      }
    ],
    "links": [
      {
        "checksums": {
          "sha1": "84c69fcf79bc65388dbea75161b88d9984acea1f"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 4521385190,
        "url": "https://download.developer.apple.com/Developer_Tools/Xcode_8.2.1/Xcode_8.2.1.xip"
      },
      {
        "kind": {
          "name": "Release Notes"
        },
        "url": "https://developer.apple.com/library/content/releasenotes/DeveloperTools/RN-Xcode/Chapters/Introduction.html#//apple_ref/doc/uid/TP40001051-CH1-SW157"
      }
    ],
    "name": "Xcode",
    "releaseDate": {
      "day": 19,
      "month": 12,
      "year": 2016
    },
    "releaseKind": {
      "name": "release"
    },
    "sdks": [
      {
        "platform": "macOS",
        "version": {
          "build": "16C58"
        }
      },
      {
        "platform": "iOS",
        "version": {
          "build": "14C89"
        }
      },
      {
        "platform": "watchOS",
        "version": {
          "build": "14S471a"
        }
      },
      {
        "platform": "tvOS",
        "version": {
          "build": "14U591"
        }
      }
    ],
    "supportedOSRange": {
      "minimum": {
        "number": "10.11.5"
      }
    },
    "version": {
      "build": "8C1002",
      "number": "8.2.1"
    }
  },
  {
    "compilers": [
      {
        "name": "clang",
        "version": {
          "build": "1200.0.32.21",
          "number": "12.0.0"
        }
      },
      {
        "name": "swift",
        "version": {
          "build": "1200.0.29.2",
          "number": "5.3"
        }
      }
    ],
    "links": [
      {
        "checksums": {
          "sha1": "722c4f0316e7c469294c277eaf59975c1a40e061"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 11308399439,
        "url": "https://download.developer.apple.com/Developer_Tools/Xcode_12.1/Xcode_12.1.xip"
      },
      {
        "kind": {
          "name": "Release Notes"
        },
        "url": "https://developer.apple.com/documentation/xcode-release-notes/xcode-12_1-release-notes/"
      }
    ],
    "name": "Xcode",
    "releaseDate": {
      "day": 20,
      "month": 10,
      "year": 2020
    },
    "releaseKind": {
      "name": "gm"
    },
    "sdks": [
      {
        "platform": "macOS",
        "version": {
          "build": "19G68",
          "number": "10.15.6"
        }
      },
      {
        "platform": "iOS",
        "version": {
          "build": "18A8394",
          "number": "14.1"
        }
      },
      {
        "platform": "watchOS",
        "version": {
          "build": "18R382",
          "number": "7.0"
        }
      },
      {
        "platform": "tvOS",
        "version": {
          "build": "18J390",
          "number": "14.0"
        }
      }
    ],
    "supportedOSRange": {
      "minimum": {
        "number": "10.15.4"
      }
    },
    "version": {
      "build": "12A7403",
      "number": "12.1"
    }
  },
  {
    "compilers": [
      {
        "name": "clang",
        "version": {
          "build": "1200.0.32.21",
          "number": "12.0.0"
        }
      },
      {
        "name": "swift",
        "version": {
          "build": "1200.0.29.2",
          "number": "5.3"
        }
      }
    ],
    "links": [
      {
        "checksums": {
          "sha1": "722c4f0316e7c469294c277eaf59975c1a40e061"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 11308399439,
        "url": "https://download.developer.apple.com/Developer_Tools/Xcode_12.1_GM_seed/Xcode_12.1_GM_seed.xip"
      },
      {
        "kind": {
          "name": "Release Notes"
        },
        "url": "https://developer.apple.com/documentation/xcode-release-notes/xcode-12_1-release-notes"
      }
    ],
    "name": "Xcode",
    "releaseDate": {
      "day": 13,
      "month": 10,
      "year": 2020
    },
    "releaseKind": {
      "name": "gmSeed",
      "number": 1
    },
    "sdks": [
      {
        "platform": "macOS",
        "version": {
          "build": "19G68",
          "number": "10.15.6"
        }
      },
      {
        "platform": "iOS",
        "version": {
          "build": "18A8394",
          "number": "14.1"
        }
      },
      {
        "platform": "watchOS",
        "version": {
          "build": "18R382",
          "number": "7.0"
        }
      },
      {
        "platform": "tvOS",
        "version": {
          "build": "18J390",
          "number": "14.0"
        }
      }
    ],
    "supportedOSRange": {
      "minimum": {
        "number": "10.15.4"
      }
    },
    "version": {
      "build": "12A7403",
      "number": "12.1"
    }
  },
  {
    "name": "Xcode",
    "releaseDate": {
      "day": 5,
      "month": 12,
      "year": 2013
    },
    "releaseKind": {
      "name": "dp",
      "number": 2
    },
    "supportedOSRange": {
      "minimum": {
        "number": "10.8"
      }
    },
    "version": {
      "build": "5B71f",
      "number": "5.1"
    }
  },
  {
    "links": [
      {
        "checksums": {
          "sha1": "09b6520f017f6b49777de1b14b9ef53b46fd4427"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 863467316,
        "url": "https://download.developer.apple.com/Developer_Tools/xcode_tools_2.2.1/xcode_2.2.1_8g1165_018213632.dmg"
      },
      {
        "kind": {
          "name": "Release Notes"
        },
        "url": "https://download.developer.apple.com/Developer_Tools/xcode_tools_2.2.1/xcode_2.2.1_readme.pdf"
      }
    ],
    "name": "Xcode Tools",
    "releaseDate": {
      "day": 13,
      "month": 1,
      "year": 2006
    },
    "releaseKind": {
      "name": "release"
    },
    "supportedOSRange": {
      "minimum": {
        "number": "10.4"
      }
    },
    "version": {
      "build": "8G1165",
      "number": "2.2.1"
    }
  },
  {
    "compilers": [
      {
        "name": "clang",
        "version": {
          "build": "2100.1.1.101",
          "number": "21.0.0"
        }
      },
      {
        "name": "swift",
        "version": {
          "build": "6.3.3.1.3",
          "number": "6.3.3"
        }
      }
    ],
    "links": [
      {
        "architectures": [
          "arm64",
          "x86_64"
        ],
        "checksums": {
          "sha1": "31f49573964bb9b13f1c5f4bad83a23e3be2a44e"
        },
        "kind": {
          "name": "Xcode"
        },
        "sizeInBytes": 2965708631,
        "url": "https://download.developer.apple.com/Developer_Tools/Xcode_26.6/Xcode_26.6_Universal.xip"
      },
      {
        "kind": {
          "name": "Release Notes"
        },
        "url": "https://developer.apple.com/documentation/xcode-release-notes/xcode-26_6-release-notes"
      }
    ],
    "name": "Xcode",
    "releaseDate": {
      "day": 25,
      "month": 6,
      "year": 2026
    },
    "releaseKind": {
      "name": "release"
    },
    "sdks": [
      {
        "platform": "macOS",
        "version": {
          "build": "25F70",
          "number": "26.5"
        }
      },
      {
        "platform": "iOS",
        "version": {
          "build": "23F81a",
          "number": "26.5"
        }
      },
      {
        "platform": "watchOS",
        "version": {
          "build": "23T570",
          "number": "26.5"
        }
      },
      {
        "platform": "tvOS",
        "version": {
          "build": "23L470",
          "number": "26.5"
        }
      },
      {
        "platform": "visionOS",
        "version": {
          "build": "23O469",
          "number": "26.5"
        }
      }
    ],
    "supportedOSRange": {
      "minimum": {
        "number": "26.2"
      }
    },
    "version": {
      "build": "17F113",
      "number": "26.6"
    }
  }
]
"""#

    static var sampleData: Data { Data(sample.utf8) }
}
