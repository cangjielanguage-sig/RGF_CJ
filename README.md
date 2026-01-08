<div align="center">
  <img alt="" src="https://24dim.com/_astro/0000.j2x77xnA_Z2oveuC.webp" style="display: inline-block;" />
  <h1>RGF_CJ</h1>
</div>

<p align="center">
  <img alt="" src="https://img.shields.io/badge/version-2.14.0-red" style="display: inline-block;" />
  <img alt="" src="https://img.shields.io/badge/cjc-v0.60.5～1.1.0-yellow" style="display: inline-block;" />
  <img alt="" src="https://img.shields.io/badge/cjcov-50%25-blue" style="display: inline-block;" />
  <img alt="" src="https://img.shields.io/badge/state-Incubating-green" style="display: inline-block;" />
  <img alt="" src="https://img.shields.io/badge/domain-Computer_Graphics-8A2BE2" style="display: inline-block;" />
  <img alt="" src="https://img.shields.io/badge/Apache_2.0_License-gold" style="display: inline-block;" />
  <a href="https://gitcode.com/Cangjie-SIG/RGF_CJ"><img alt="" src="https://atomgit.com/Cangjie-SIG/RGF_CJ/star/2025top.svg" style="display: inline-block;" /></a>
</p>

## Introduction

&nbsp;&nbsp;&nbsp;&nbsp;RGF is a general-purpose rendering framework (also serving as an application development framework) for Windows, built upon technologies such as Direct3D, Direct2D, DXGI, DirectWrite, WIC, GDI, and GDI+. The Cangjie edition of RGF (hereinafter referred to as "RGF") is a refined and encapsulated version derived from the original RGF (C/C++ edition). RGF provides developers with lightweight, secure, high-performance, and highly consistent 2D rendering capabilities along with common desktop application development tools. It also offers interfaces for integration with Direct3D to fulfill developers' needs for 3D rendering. For Windows development, RGF includes out-of-the-box Windows APIs within its sub-packages, enabling developers familiar with Win32 to get started quickly. Additionally, RGF encapsulates commonly used functionalities (e.g., XAudio2, Media Foundation) to assist developers in managing extended features such as audio and camera capture.

### Tutorials and Examples

#### Tutorials and Resources

RGF Online API Documentation: [Link](https://24dim.com/zh_cn/authors/rzj/doc/rgf/article/v2_x/)

This project is actively maintained. Follow us on [Bilibili (UID: 3546853029185667)](https://space.bilibili.com/3546853029185667) for video tutorials and the latest updates!

For more reference materials, see: [Usage Instructions](#usage-instructions)

### Project Features

- **Highly Consistent Cross-Technology Rendering Results**

&nbsp;&nbsp;&nbsp;&nbsp;RGF allows users to select underlying rendering technologies on demand—currently supporting both Direct2D and GDI/GDI+. Once development is completed using the RGF framework, users can seamlessly switch between these underlying implementations without code changes, while RGF guarantees consistent rendering output.

- **High Compatibility with Rendering Targets**

&nbsp;&nbsp;&nbsp;&nbsp;RGF supports various window types, including but not limited to: standard windows, popup windows, layered (semi-transparent) windows, and irregular-shaped windows. Moreover, RGF enables rendering content into non-client areas (NC) or any HDC-supported device (e.g., printers) via bound rendering surfaces.

- **Safe Usage Mechanism**

&nbsp;&nbsp;&nbsp;&nbsp;RGF adopts a lifecycle-oriented design philosophy, enforcing standardized creation, usage, and destruction of related objects to prevent issues like memory leaks. Built-in lifecycle management macros automatically handle object deallocation.

- **Native Platform Focus**

&nbsp;&nbsp;&nbsp;&nbsp;RGF is dedicated exclusively to the Windows operating system, avoiding redundant cross-platform compatibility code and associated performance overhead.

- **Thread Safety**

&nbsp;&nbsp;&nbsp;&nbsp;RGF’s core rendering pipeline is protected by atomic operations on the C++ side, ensuring safe rendering under both system-level multithreading and Cangjie user-space threads. Additionally, its locking mechanism includes timeout protection to automatically release locks in extreme scenarios, preventing indefinite application hangs.

### Source Code Structure

```shell
 .
 ├┈.gitignore ----------------------------------# Git ignore rules
 ├┈CHANGELOG.md --------------------------------# Changelog
 ├┈cjpm.lock
 ├┈cjpm.toml
 ├┈LICENSE -------------------------------------# Open-source license
 ├┈README.md -----------------------------------# General introduction
 ├┈*.bat|py ------------------------------------# Automated build scripts
 ├─doc/ ----------------------------------------# Documentation (design docs, API references, etc.)
 │  ├─api/ -------------------------------------# API documentation
 │  ├─assets/ ----------------------------------# Documentation assets
 │  └─course/ ----------------------------------# Tutorial/course materials
 ├─libs/ ---------------------------------------# Library files
 │  ├┈*.a
 │  ├┈*.lib
 │  └┈*.dll
 ├─res/ ----------------------------------------# Test-dependent resources
 ├─src/ ----------------------------------------# Source code
 │  ├┈rgf.cj
 │  ├─protected_*/ -----------------------------# Internal helper packages
 │  ├─rgf_camera/ ------------------------------# Camera management
 │  ├─rgf_audio/ -------------------------------# Audio management
 │  ├─rgf_core/ --------------------------------# Core RGF library
 │  ├─rgf_cursor/ ------------------------------# Cursor management
 │  ├─rgf_icon/ --------------------------------# Icon management
 │  ├─rgf_menu/ --------------------------------# Menu management
 │  ├─rgf_utils/ -------------------------------# RGF utility toolkit
 │  ├─win_def/ ---------------------------------# Windows API wrappers
 │  └─win_imm/ ---------------------------------# Windows IME management
 └─test/ ---------------------------------------# Test source code
```

### API Reference

For detailed descriptions of main classes and function interfaces, see: [API](https://gitcode.com/Cangjie-SIG/RGF_CJ/blob/master/doc/feature_api.md)


## Usage Instructions

For detailed usage, refer to the [Course Tutorials](https://gitcode.com/Cangjie-SIG/RGF_CJ/blob/master/doc/course/README.md).

### Example Code

For GUI control implementation examples, see this repository: [Link](https://gitcode.com/raozj/RGF_UI)

Course code and additional examples are available here: [Link](https://gitcode.com/raozj/RGF_CJ_Example)

Other RGF-related projects can be found in this collection: [Link](https://ai.gitcode.com/collections/1972846660882321410)

## Constraints and Limitations

<table>
  <tr>
    <th>Windows 7<br/>(Not yet supported by Cangjie)</th>
    <th>Windows 8<br/>(Not yet supported by Cangjie)</th>
    <th>Windows 10</th>
    <th>Windows 11</th>
  </tr>
  <tr>
    <th>√</th>
    <th>√</th>
    <th>√</th>
    <th>√</th>
  </tr>
</table>

- Different RGF library versions have slightly varying runtime environment requirements, as detailed below:

  - **D3D-Compatible Version (DX10)**

  > Minimum supported platforms:<br/>
  > `Windows 7, Windows Vista SP2 with Platform Update for Windows Vista [Desktop Apps | UWP Apps]`<br/>
  > Also supports interoperability with Direct3D.

  - **D3D-Compatible Version (DX11)**

  > Minimum supported platforms:<br/>
  > `Windows 8 and Platform Update for Windows 7 [Desktop Apps | UWP Apps]`<br/>
  > Also supports interoperability with Direct3D.

  - **Non-D3D-Compatible Version (D2D 1.0)**

  > Minimum supported platforms:<br/>
  > `Windows 7, Windows Vista SP2 with Platform Update for Windows Vista [Desktop Apps | UWP Apps]`

  - **Non-D3D-Compatible Version (D2D 1.1)**

  > Minimum supported platforms:<br/>
  > `Windows 8 and Platform Update for Windows 7 [Desktop Apps | UWP Apps]`

  - **Fallback Version (No current implementation planned)**

  > Minimum supported platforms:<br/>
  > `Windows XP, Windows 2000 Professional [Desktop Apps only]`<br/>
  > This version would be restricted to GDI+ only and exclude DirectWrite-based text rendering.

(Note: Each version further differentiates between parallel-accelerated vs. non-accelerated builds, and 32-bit vs. 64-bit architectures.)

## 开源协议

See the [LICENSE](./LICENSE) file for details.

## 联系方式 ##

![QQ](https://24dim.com/other/qq%20group.png)
<a href="https://24dim.com/other/qq%20group.png"><img alt="QQ" src="https://24dim.com/other/qq%20group.png" style="display: inline-block;" /></a>

Note: Due to external linking, some platforms may not render the image inline. Please download the file for local viewing, or click the broken image icon to attempt direct access.

## Contributing

We welcome pull requests, issue reports, and all forms of community contributions!