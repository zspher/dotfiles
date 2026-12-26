{
  rustPlatform,
  fetchFromGitHub,
  python3,
  ensureNewerSourcesForZipFilesHook,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "django-language-server";
  version = "6.1.1";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "joshuadavidthomas";
    repo = "django-language-server";
    tag = "v${finalAttrs.version}";
    hash = "sha256-pEXO3hpA/uy4wfNncL33JWXkcAqkIjTZkODarpbpY2Y=";
  };

  cargoBuildFlags = [ "--package=djls" ];
  cargoHash = "sha256-+wQCD/P4novQNpth8Jl80YhoUQDG4dnAynSdHni8tjQ=";

  # Tests require additional setup and data files
  doCheck = false;

  nativeBuildInputs = [
    ensureNewerSourcesForZipFilesHook
    python3
  ];
})
