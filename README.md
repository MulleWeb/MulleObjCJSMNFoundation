# MulleObjCJSMNFoundation

#### 🌼 JSON support for mulle-objc

JSON parsing, based on the [jsmn](//github.com/zserge/jsmn) parser.

Adds JSON capability for property lists via categories to **NSPropertyListSerialization**.





| Release Version                                       | Release Notes  | AI Documentation
|-------------------------------------------------------|----------------|---------------
| ![Mulle kybernetiK tag](https://img.shields.io/github/tag/MulleWeb/MulleObjCJSMNFoundation.svg) [![Build Status](https://github.com/MulleWeb/MulleObjCJSMNFoundation/workflows/CI/badge.svg)](//github.com/MulleWeb/MulleObjCJSMNFoundation/actions) | [RELEASENOTES](RELEASENOTES.md) | [DeepWiki for MulleObjCJSMNFoundation](https://deepwiki.com/MulleWeb/MulleObjCJSMNFoundation)








## Documentation & Guides

* [API Summary](asset/dox/api/toc)


### You are here

![Overview](overview.dot.svg)


## Add

Use [mulle-sde](https://mulle-sde.github.io/) to add MulleObjCJSMNFoundation to your project:

``` sh
mulle-sde add github:MulleWeb/MulleObjCJSMNFoundation
```

## Install

### Install with mulle-sde

Use [mulle-sde](https://mulle-sde.github.io/) to build and install MulleObjCJSMNFoundation and all dependencies:

``` sh
mulle-sde install --prefix /usr/local \
   https://github.com//MulleObjCJSMNFoundation/archive/latest.tar.gz
```

### Manual Installation

Install the requirements:

| Requirements                                 | Description
|----------------------------------------------|-----------------------
| [MulleFoundationBase](https://github.com/MulleFoundation/MulleFoundationBase)             | 🧱 MulleFoundationBase amalgamates Foundations projects
| [mulle-objc-tools](https://github.com/mulle-objc/mulle-objc-tools)             | 📒 Lists mulle-objc runtime information contained in executables.

Download the latest [tar](https://github.com/MulleWeb/MulleObjCJSMNFoundation/archive/refs/tags/latest.tar.gz) or [zip](https://github.com/MulleWeb/MulleObjCJSMNFoundation/archive/refs/tags/latest.zip) archive and unpack it.

Install **MulleObjCJSMNFoundation** into `/usr/local` with [cmake](https://cmake.org):

``` sh
PREFIX_DIR="/usr/local"
cmake -B build                               \
      -DMULLE_SDK_PATH="${PREFIX_DIR}"       \
      -DCMAKE_INSTALL_PREFIX="${PREFIX_DIR}" \
      -DCMAKE_PREFIX_PATH="${PREFIX_DIR}"    \
       -DCMAKE_BUILD_TYPE=Release &&
cmake --build build --config Release &&
cmake --install build --config Release
```

### Platforms and Compilers

All platforms and compilers supported by
[mulle-c11](//github.com/mulle-c/mulle-c11).


## Author

[Nat!](https://mulle-kybernetik.com/weblog) for Mulle kybernetiK  

