{ lib
, python3
, rustPlatform
, maturin
}:

python3.pkgs.buildPythonPackage rec {
  pname = "rustbpe";
  version = "0.1.0";
  format = "pyproject";
  
  src = ../..;
  
  postUnpack = ''
    cd "$sourceRoot/rustbpe"
    sourceRoot="."
  '';
  
  cargoDeps = rustPlatform.importCargoLock {
    lockFile = ../../rustbpe/Cargo.lock;
  };
  
  nativeBuildInputs = [
    maturin
    rustPlatform.cargoSetupHook
    rustPlatform.maturinBuildHook
  ];
  
  dontUsePythonRuntimeDepsCheck = true;
  
  postPatch = ''
    # Create a minimal pyproject.toml for rustbpe only
    cat > pyproject.toml << 'EOF'
[build-system]
requires = ["maturin>=1.7,<2.0"]
build-backend = "maturin"

[project]
name = "rustbpe"
version = "0.1.0"
requires-python = ">=3.10"

[tool.maturin]
module-name = "rustbpe"
bindings = "pyo3"
python-source = "."
manifest-path = "Cargo.toml"
EOF
  '';
  
  pythonImportsCheck = [ "rustbpe" ];
  
  meta = with lib; {
    description = "Fast BPE tokenizer for nanochat";
    homepage = "https://github.com/karpathy/nanochat";
    license = licenses.mit;
    platforms = platforms.unix;
  };
}
