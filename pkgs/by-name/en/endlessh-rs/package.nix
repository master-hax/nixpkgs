{
  lib,
  rustPlatform,
  fetchFromGitHub,
  nix-update-script,
  versionCheckHook,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "endlessh-rs";
  version = "0.0.2";

  src = fetchFromGitHub {
    owner = "master-hax";
    repo = "endlessh-rs";
    tag = finalAttrs.version;
    hash = "sha256-HtREAWyX/dsaN3jLbVJ6Xn5hxiet9QR5iRZAE/YzVw0=";
  };

  cargoHash = "sha256-0Tu4FV3XE2dzba5ZfseeAdysxSb0s7oW9Z4F2hTTTkE=";

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "SSH tarpit inspired by endlessh, with optional Prometheus metrics";
    homepage = "https://github.com/master-hax/endlessh-rs";
    changelog = "https://github.com/master-hax/endlessh-rs/releases/tag/${finalAttrs.version}";
    license = with lib.licenses; [
      mit
      asl20
    ];
    maintainers = with lib.maintainers; [ master-hax ];
    mainProgram = "endlessh-rs";
  };
})
