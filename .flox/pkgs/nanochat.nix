{ stdenv
, lib
, python3
, makeWrapper
, rustbpe
}:

stdenv.mkDerivation rec {
  pname = "nanochat";
  version = "0.1.0";
  
  src = ../../.;
  
  nativeBuildInputs = [ makeWrapper python3 rustbpe ];
  
  installPhase = ''
    mkdir -p $out/share/nanochat
    mkdir -p $out/bin
    
    # Copy Python modules
    cp -r nanochat $out/share/nanochat/
    cp -r scripts $out/share/nanochat/
    cp -r tasks $out/share/nanochat/
    cp pyproject.toml $out/share/nanochat/
    cp uv.lock $out/share/nanochat/
    
    # Create wrapper scripts
    makeWrapper ${python3}/bin/python3 $out/bin/nanochat-train \
      --prefix PYTHONPATH : "$out/share/nanochat:${rustbpe}/${python3.sitePackages}" \
      --set NANOCHAT_BASE_DIR "\''${NANOCHAT_BASE_DIR:-\$HOME/.cache/nanochat}" \
      --set OMP_NUM_THREADS "1" \
      --add-flags "-m scripts.base_train"
    
    makeWrapper ${python3}/bin/python3 $out/bin/nanochat-chat \
      --prefix PYTHONPATH : "$out/share/nanochat:${rustbpe}/${python3.sitePackages}" \
      --set NANOCHAT_BASE_DIR "\''${NANOCHAT_BASE_DIR:-\$HOME/.cache/nanochat}" \
      --set OMP_NUM_THREADS "1" \
      --add-flags "-m scripts.chat_cli"
    
    makeWrapper ${python3}/bin/python3 $out/bin/nanochat-web \
      --prefix PYTHONPATH : "$out/share/nanochat:${rustbpe}/${python3.sitePackages}" \
      --set NANOCHAT_BASE_DIR "\''${NANOCHAT_BASE_DIR:-\$HOME/.cache/nanochat}" \
      --set OMP_NUM_THREADS "1" \
      --add-flags "-m scripts.chat_web"
  '';
  
  meta = with lib; {
    description = "nanochat LLM training and inference - The best ChatGPT that $100 can buy";
    homepage = "https://github.com/karpathy/nanochat";
    license = licenses.mit;
    platforms = platforms.unix;
    maintainers = [ ];
  };
}
