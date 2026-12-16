{
  lib,
  buildDotnetModule,
  fetchFromGitHub,
  dotnetCorePackages,
}:
buildDotnetModule (finalAttrs: {
  pname = "msbuild-project-tools-server";
  version = "0.7.0-unstable-2026-10-05";

  __structuredAttrs = true;
  src = fetchFromGitHub {
    owner = "tintoy";
    repo = "msbuild-project-tools-server";
    # tag = "v${finalAttrs.version}";
    rev = "b3ec7ab444d38abc31ecfc1f707efaa0ec3b9682";
    hash = "sha256-hgnSDnWhF4D24j1095W8W3KSPqnt3U+puTNQWnPccVU=";
  };

  nugetDeps = ./deps.json;
  dotnet-sdk = dotnetCorePackages.sdk_8_0;
  projectFile = "src/LanguageServer/LanguageServer.csproj";
  useDotnetFromEnv = true;
  executables = [ "MSBuildProjectTools.LanguageServer.Host" ];

  meta = {
    description = "Language server for MSBuild intellisense";
    homepage = "https://github.com/tintoy/msbuild-project-tools-server";
    changelog = "https://github.com/tintoy/msbuild-project-tools-server/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
    mainProgram = "MSBuildProjectTools.LanguageServer.Host";
  };
})
