{
  lib,
  stdenv,
  cmake,
  pkg-config,
  spdlog,
  nlohmann_json,
  cli11,
  hyprlang,
  libxkbcommon,
  autoPatchelfHook,
  version,
}:
stdenv.mkDerivation {
  pname = "hyprquery";
  inherit version;

  # Only what the build reads, so editing docs or Nix files does not rebuild it.
  src = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.unions [
      ../CMakeLists.txt
      ../LICENSE
      ../man
      ../src
    ];
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    autoPatchelfHook
  ];

  buildInputs = [
    spdlog
    nlohmann_json
    cli11
    hyprlang
    libxkbcommon
  ];

  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=Release"
    "-DCMAKE_EXPORT_COMPILE_COMMANDS=ON"
    "-DHYPRQUERY_DISTRO_BUILD=ON"
    "-DUSE_SYSTEM_HYPRLANG=ON"
  ];

  meta = with lib; {
    description = "A command-line utility for querying configuration values from Hyprland";
    homepage = "https://github.com/HyDE-Project/hyprquery";
    license = licenses.lgpl3Only;
    maintainers = [ "richen604" "ClementBobin" ];
    platforms = platforms.linux;
    mainProgram = "hyq";
  };
}