{
  makeWrapper,
  stdenvNoCC,
  vscode-extensions,
  vscode-gradle ? vscode-extensions.vscjava.vscode-gradle,
  jdk_headless,
  jre_minimal,
}:

let
  jre = jre_minimal.override {
    modules = [
      "java.base"
      "java.logging"
      "java.xml"
      "jdk.crypto.ec"
      "java.desktop"
      "java.sql"
    ];
    jdk = jdk_headless;
  };
  libDir = "${vscode-gradle}/share/vscode/extensions/vscjava.vscode-gradle/lib";
in
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "gradle-language-server";
  version = vscode-gradle.version;
  __structuredAttrs = true;

  src = ./.;

  nativeBuildInputs = [
    makeWrapper
    jdk_headless
  ];

  buildInputs = [
    jre
  ];

  buildPhase = ''
    runHook preBuild

    cp ${./StdioLauncher.java} StdioLauncher.java
    ${jdk_headless}/bin/javac -cp "${libDir}/*" -d classes StdioLauncher.java
    ${jdk_headless}/bin/jar --create --file gradle-lsp-stdio.jar -C classes .

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/gradle-language-server
    cp gradle-lsp-stdio.jar $out/share/gradle-language-server/

    makeWrapper ${jre}/bin/java $out/bin/gradle-language-server \
      --add-flags "-Dfile.encoding=UTF-8 -cp '${libDir}/*:$out/share/gradle-language-server/gradle-lsp-stdio.jar' StdioLauncher"

    runHook postInstall
  '';
})
