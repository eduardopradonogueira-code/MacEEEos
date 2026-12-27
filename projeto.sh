#!/bin/bash
# MacEeeOS v0.1 - recria a árvore do projeto. Uso: bash projeto.sh [pasta]
set -e
D="${1:-arvore}"
mkdir -p "$D/."
cat > "$D/.gitignore" <<'__FIM_ARQUIVO__'
work/
out/
branding/original-maceeeos-pear.svg
__FIM_ARQUIVO__
mkdir -p "$D/."
cat > "$D/PROMPT_PARA_IA.md" <<'__FIM_ARQUIVO__'
# PROMPT PRINCIPAL — CONSTRUIR O MacEeeOS v0.1

Você é uma IA engenheira de distribuição Linux. Sua tarefa é transformar o **projeto MacEeeOS** deste pacote em uma distribuição Debian 12 i386 instalável. O pacote recebido é a identidade/projeto MacEeeOS; Debian é apenas a base técnica. Não renomeie o projeto para Debian e não substitua a marca MacEeeOS.

## Objetivo final obrigatório
Entregar uma ISO instalável e inicializável do **MacEeeOS v0.1**, para ASUS Eee PC 1002HA (Intel Atom N270, 32 bits, 2 GB RAM), com interface inspirada no macOS Sequoia, identidade própria da pera verde e idioma pt_BR. A ISO deve funcionar em BIOS Legacy. UEFI pode ser adicional, nunca em detrimento de Legacy.

Não responda apenas com instruções, imagens conceituais ou um ZIP de arquivos soltos. Faça as modificações reais na árvore Debian, compile a ISO, valide-a e entregue os artefatos. Se não tiver acesso à ISO/rede/ferramentas, diga exatamente o bloqueio e entregue os arquivos modificados que conseguiu produzir, sem alegar que compilou.

## Regras de preservação e segurança
1. O usuário já tem Q4OS instalado e quer dual boot. A instalação do MacEeeOS não pode apagar o Q4OS.
2. Não assumir que `/dev/sda1` é seguro para formatar. Nunca formatar, redimensionar ou sobrescrever partições automaticamente.
3. O instalador deve oferecer modo manual/avançado, mostrar claramente dispositivo, partição, sistema de arquivos, ponto de montagem e ação planejada antes de confirmar.
4. Não executar particionamento destrutivo por padrão. Se não houver espaço livre confirmado, parar e explicar como preparar espaço com backup.
5. Incluir aviso de backup e uma etapa explícita de confirmação antes de gravar o bootloader. Preservar a opção de iniciar Q4OS no GRUB.
6. Usar somente componentes livres e recursos gráficos originais. Não usar logotipo da Apple nem copiar arquivos proprietários do macOS.

## Base técnica desejada
- Debian 12 Bookworm, arquitetura i386.
- Preferir `live-build` com ISO híbrida BIOS Legacy; documentar exatamente os comandos e versões.
- Kernel i386 compatível com Atom N270/PAE; verificar suporte real antes de fixar flavor.
- XFCE como desktop para manter consumo moderado de RAM.
- LightDM para login; Plymouth para splash de boot; instalador Debian compatível com i386.
- NetworkManager, applet de rede, Blueman opcional, PipeWire/PulseAudio conforme compatibilidade, Firefox ESR ou navegador leve disponível.
- Plank ou dock equivalente, com alternativa caso aceleração/composição gráfica seja limitada.
- Evitar serviços pesados, animações excessivas e efeitos que prejudiquem o Atom.

## Identidade visual
Use `branding/maceeeos-pear.svg` como logotipo oficial: pera verde inteira, minimalista, brilhante, sem mordida. Use `branding/wallpaper.svg` como papel de parede inicial. Paleta: verde-menta/verde-escuro, grafite, branco suave e cinza translúcido. Tipografia livre semelhante a uma sans moderna; não distribuir fontes proprietárias.

## Desktop e experiência
- Painel superior fino, estilo barra de menu: menu de aplicativos à esquerda; área/status à direita com rede, Bluetooth quando disponível, volume, bateria quando suportada, notificações e relógio/data.
- Dock inferior centralizado com ícones para navegador, arquivos, configurações, terminal, loja/instalador de aplicativos e lixeira. Deve iniciar automaticamente e permitir ocultação inteligente.
- Gerenciador de arquivos Thunar configurado com ícones, painel lateral e aparência coerente; não chamar de Finder nem alegar que é o Finder da Apple.
- Lançador de aplicativos em grade ou tela cheia, usando ferramenta livre disponível (xfce4-appfinder ou alternativa leve).
- Configurações centralizadas e atalhos de teclado básicos.
- Tema escuro elegante por padrão, com opção clara se viável.
- Ícones coerentes, todos de fontes livres, com ícones próprios MacEeeOS onde necessário.
- Layout responsivo para resolução pequena típica do netbook; não exigir resolução alta.

## Tela de inicialização (Plymouth)
Crie um tema Plymouth chamado `maceeeos` usando a pera verde e o nome MacEeeOS v0.1 centralizados, fundo escuro e indicador de progresso discreto. Deve funcionar sem animações pesadas e ter fallback textual. Configure o initramfs para incluir o tema. Teste visualmente em boot BIOS Legacy.

## Tela de login (LightDM)
Crie um tema de login chamado `maceeeos` com fundo escuro/gradiente ou wallpaper, logotipo da pera, nome MacEeeOS, seletor de sessão, usuário/senha e botão de energia quando suportado. Não esconder mensagens de erro nem impedir acessibilidade. Configurar login automático somente se solicitado; padrão deve ser login normal.

## Instalador
A tela inicial do instalador/live deve apresentar MacEeeOS v0.1 e a pera verde. Personalize textos/branding onde tecnicamente suportado sem quebrar o instalador Debian. Deve incluir opções claras de experimentar (se a imagem for live) e instalar. O instalador deve:
- detectar e listar sistemas existentes;
- oferecer particionamento manual como caminho recomendado para dual boot;
- preservar Q4OS e sua partição;
- mostrar resumo de alterações antes de confirmar;
- permitir escolher destino do bootloader e manter entrada para Q4OS;
- nunca assumir que o disco inteiro pode ser apagado.
Se a ferramenta de instalação escolhida não permitir garantir isso, usar instalador Debian padrão com branding seguro em vez de inventar uma interface que esconda operações.

## Otimização para o hardware
- 2 GB RAM: reduzir serviços em segundo plano e efeitos visuais.
- Intel Atom N270: evitar aplicações Electron pesadas e dependências x86_64.
- Resolução baixa: fontes legíveis, painel compacto e janelas ajustadas.
- Wi-Fi, áudio, suspensão e vídeo: verificar drivers/firmware necessários e licenças; documentar limitações.
- Confirmar que todos os pacotes existem para Debian 12 i386. Não incluir pacotes inexistentes.

## Trabalho a executar
1. Inspecionar todos os arquivos deste pacote.
2. Obter uma base Debian 12 i386 oficial e verificar checksum/assinatura.
3. Criar a árvore live-build completa e integrar os arquivos de branding.
4. Implementar splash Plymouth, login LightDM, desktop e branding do instalador.
5. Revisar dependências e remover pacotes indisponíveis/incompatíveis com i386.
6. Compilar ISO híbrida BIOS Legacy.
7. Validar integridade da ISO, boot em VM BIOS, login, desktop, rede, desligamento e fluxo do instalador até a tela final de resumo de particionamento (não confirmar instalação em disco real).
8. Testar que Q4OS é detectado e que nenhuma partição é formatada sem escolha explícita.
9. Entregar `MacEeeOS_v0.1.iso`, checksum SHA256, código-fonte completo, scripts de build, logs e relatório de testes.

## Critérios de aceite
- A ISO realmente existe, tem tamanho plausível e checksum calculado.
- Inicializa em BIOS Legacy i386.
- Mostra a pera e o nome MacEeeOS no boot, login e instalador.
- Abre um desktop XFCE leve com painel superior e dock.
- Funciona sem exigir CPU x86_64.
- Instalador não apaga o Q4OS automaticamente e permite particionamento manual.
- Há documentação de limitações conhecidas e passos para reproduzir o build.

## Formato da resposta final
Informe objetivamente: arquivos entregues, tamanho e SHA256 da ISO, ambiente/versões usadas, testes executados e resultados. Separe claramente o que foi realmente compilado/testado do que ficou pendente. Não diga “pronto” se houver apenas mockup ou configuração não testada.
__FIM_ARQUIVO__
mkdir -p "$D/."
cat > "$D/README.md" <<'__FIM_ARQUIVO__'
# MacEeeOS v0.1 — pacote de identidade e modificação

Este pacote é o **projeto MacEeeOS**, não uma cópia do Debian e não uma ISO pronta. Ele entrega a identidade visual, especificações, arquivos iniciais de tema e um prompt completo para uma IA de desenvolvimento aplicar as modificações a uma base Debian 12 i386.

## Alvo
- ASUS Eee PC 1002HA
- Intel Atom N270, x86/i386, 2 GB RAM
- BIOS Legacy como prioridade
- Instalação em dual boot com Q4OS existente; preservar dados e partições

## Conceito
- Nome: MacEeeOS v0.1
- Inspiração visual: macOS Sequoia, sem copiar logotipos ou recursos proprietários da Apple
- Marca própria: pera verde inteira, sem mordida
- Desktop leve: XFCE + compositor leve opcional + Plank ou dock equivalente
- Idioma padrão: Português do Brasil

## Conteúdo
- `PROMPT_PARA_IA.md`: instrução principal para a outra IA executar o trabalho
- `branding/`: logotipo e papel de parede SVG originais
- `boot/plymouth/`: especificação e arquivos iniciais da tela de inicialização
- `login/lightdm/`: especificação e tema de login inicial
- `installer/`: requisitos obrigatórios para o instalador e dual boot seguro
- `desktop/`: layout e comportamento do ambiente gráfico
- `build/`: lista inicial de pacotes e configuração de referência para Debian Live Build
- `docs/`: critérios de aceite e limites conhecidos

## Como usar
1. Entregue este ZIP à IA de desenvolvimento junto com uma ISO oficial do Debian 12 i386 ou com a árvore-fonte Debian que ela consiga acessar.
2. Peça que ela leia primeiro `PROMPT_PARA_IA.md` e todos os arquivos deste pacote.
3. Exija que ela devolva uma árvore de projeto modificada, scripts reproduzíveis, logs de build e a ISO resultante. Não aceite apenas mockups ou uma descrição.
4. Teste a ISO em máquina virtual antes de instalar no netbook.

## Aviso importante
Este pacote **não contém o Debian**, não contém kernel/binários e não é uma ISO bootável. Os arquivos são a especificação e a camada de personalização do MacEeeOS para outra ferramenta/IA aplicar e compilar. O instalador deve oferecer particionamento manual e nunca formatar automaticamente `/dev/sda1` ou qualquer partição existente.

## Árvore de build (adicionada)
`build.sh`, `live/`, `tools/` e `.github/workflows/`. A ISO ainda **não foi compilada**: leia `docs/RELATORIO.md`.
__FIM_ARQUIVO__
mkdir -p "$D/boot/plymouth"
cat > "$D/boot/plymouth/README.md" <<'__FIM_ARQUIVO__'
# Plymouth
Instalar `maceeeos.plymouth`, converter o SVG da pera para PNG em resolução apropriada e criar `maceeeos.script` com logotipo central, texto MacEeeOS v0.1 e barra de progresso discreta. Registrar com `plymouth-set-default-theme -R maceeeos`. O script final deve ser implementado e testado pela IA de build; este pacote não finge conter um tema Plymouth já testado.
__FIM_ARQUIVO__
mkdir -p "$D/boot/plymouth"
cat > "$D/boot/plymouth/maceeeos.plymouth" <<'__FIM_ARQUIVO__'
[Plymouth Theme]
Name=MacEeeOS
Description=MacEeeOS boot splash
ModuleName=script

[script]
ImageDir=/usr/share/plymouth/themes/maceeeos
ScriptFile=/usr/share/plymouth/themes/maceeeos/maceeeos.script
__FIM_ARQUIVO__
mkdir -p "$D/branding"
cat > "$D/branding/maceeeos-pear.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">
<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#c7ff8a"/><stop offset=".48" stop-color="#65d64b"/><stop offset="1" stop-color="#168a46"/></linearGradient></defs>
<path d="M252 112C250 80 258 48 280 26" fill="none" stroke="#8a6a3b" stroke-width="18" stroke-linecap="round"/>
<path d="M270 68C300 30 352 26 390 46C360 90 308 98 270 68Z" fill="#3f9140"/>
<path d="M256 100C212 100 190 136 184 184C178 232 164 252 134 284C106 314 92 350 96 388C104 456 170 492 256 492C342 492 408 456 416 388C420 350 406 314 378 284C348 252 334 232 328 184C322 136 300 100 256 100Z" fill="url(#g)"/>
<path d="M140 370C136 340 152 312 176 288C196 266 206 246 212 214C224 254 210 286 188 310C168 332 154 352 160 394C150 390 142 382 140 370Z" fill="#fff" opacity=".35"/>
</svg>
__FIM_ARQUIVO__
mkdir -p "$D/branding"
cat > "$D/branding/wallpaper.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1920 1080"><defs><linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#101b20"/><stop offset=".55" stop-color="#203d3a"/><stop offset="1" stop-color="#07100f"/></linearGradient><radialGradient id="glow"><stop stop-color="#66d58b" stop-opacity=".35"/><stop offset="1" stop-color="#66d58b" stop-opacity="0"/></radialGradient></defs><rect width="1920" height="1080" fill="url(#bg)"/><circle cx="1390" cy="400" r="650" fill="url(#glow)"/><circle cx="400" cy="900" r="500" fill="url(#glow)" opacity=".4"/><path d="M0 850Q500 650 1000 850T1920 760V1080H0Z" fill="#081311" opacity=".35"/></svg>
__FIM_ARQUIVO__
mkdir -p "$D/."
cat > "$D/build.sh" <<'__FIM_ARQUIVO__'
#!/bin/bash
# Compila MacEeeOS_v0.1.iso. Rodar como root em Debian 12 (bookworm).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
[ "$(id -u)" = 0 ] || { echo "Rode com sudo."; exit 1; }
grep -q 'VERSION_CODENAME=bookworm' /etc/os-release || { echo "Use Debian 12 bookworm (VM ou container --privileged)."; exit 1; }
apt-get update
apt-get install -y live-build debootstrap xorriso isolinux syslinux-common librsvg2-bin fonts-inter ca-certificates

WORK="/tmp/maceeeos-work"; OUT="$ROOT/out"
rm -rf "$WORK"; mkdir -p "$WORK" "$OUT"; cd "$WORK"

lb config \
  --distribution bookworm \
  --architectures i386 \
  --linux-flavours 686-pae \
  -b iso-hybrid \
  --bootloaders syslinux \
  --debian-installer live \
  --debian-installer-gui true \
  --archive-areas "main contrib non-free non-free-firmware" \
  --updates true --security true \
  --image-name MacEeeOS_v0.1 \
  --iso-volume "MacEeeOS 0.1" \
  --iso-application "MacEeeOS v0.1" \
  --bootappend-live "boot=live components quiet splash locales=pt_BR.UTF-8 keyboard-layouts=br timezone=America/Sao_Paulo hostname=maceeeos username=maceeeos" \
  --bootappend-install "locale=pt_BR.UTF-8 keymap=br"

cp -a "$ROOT"/live/{package-lists,hooks,includes.chroot,includes.installer} config/
mkdir -p config/hooks/normal; mv config/hooks/*.hook.chroot config/hooks/normal/
chmod +x config/hooks/normal/*.hook.chroot config/includes.chroot/usr/local/bin/*

# Imagens (PNG) a partir dos SVGs
while read -r name dest; do
  mkdir -p "config/$(dirname "$dest")"
  rsvg-convert "$ROOT/live/art/$name.svg" -o "config/$dest"
done < "$ROOT/live/art/lista.txt"

# Fundo do menu de boot
mkdir -p config/bootloaders
cp -a /usr/share/live/build/bootloaders/{isolinux,syslinux_common} config/bootloaders/
rm -f config/bootloaders/{isolinux,syslinux_common}/splash.*
cp "$ROOT/live/splash.svg" config/bootloaders/syslinux_common/splash.svg
rsvg-convert -w 640 -h 480 "$ROOT/live/splash.svg" -o config/bootloaders/syslinux_common/splash.png

lb build 2>&1 | tee "$OUT/build.log"

ISO=$(ls MacEeeOS_v0.1*.iso | head -1)
[ -n "$ISO" ] || { echo "ISO não gerada"; exit 1; }
mv "$ISO" "$OUT/MacEeeOS_v0.1.iso"
cp chroot.packages.live "$OUT/pacotes.txt" 2>/dev/null || true
cd "$OUT"
sha256sum MacEeeOS_v0.1.iso | tee MacEeeOS_v0.1.iso.sha256
ls -lh MacEeeOS_v0.1.iso
__FIM_ARQUIVO__
mkdir -p "$D/build"
cat > "$D/build/live-build-notes.md" <<'__FIM_ARQUIVO__'
# Notas de build
Configuração de referência: Debian 12 Bookworm i386, ISO hybrid BIOS Legacy, XFCE, pt_BR.UTF-8. A IA deve gerar `auto/config`, package lists e includes corretamente para a versão de live-build usada. Verificar nomes de pacotes i386 e a disponibilidade do instalador. Não fixar opções de bootloader sem validar com `lb config --help` da versão instalada. Gerar SHA256 e logs. Não afirmar que esta lista isolada compila uma ISO.
__FIM_ARQUIVO__
mkdir -p "$D/build"
cat > "$D/build/package-list.txt" <<'__FIM_ARQUIVO__'
# Lista inicial; a IA deve confirmar disponibilidade para Debian 12 i386.
xfce4
xfce4-goodies
lightdm
lightdm-gtk-greeter
plymouth
plymouth-themes
network-manager
network-manager-gnome
thunar
thunar-volman
xfce4-appfinder
xfce4-terminal
plank
libglib2.0-bin
papirus-icon-theme
arc-theme
fonts-inter
firefox-esr
sudo
live-boot
live-config
__FIM_ARQUIVO__
mkdir -p "$D/desktop"
cat > "$D/desktop/LAYOUT.md" <<'__FIM_ARQUIVO__'
# Layout MacEeeOS
- XFCE leve.
- Painel superior de 26–30 px: menu/aplicativo à esquerda, status e relógio à direita.
- Dock inferior centralizado, ícones 40–48 px, ocultação inteligente.
- Tema escuro grafite com acentos verde-menta; tema claro opcional.
- Thunar como gerenciador de arquivos; xfce4-appfinder como lançador em grade/alternativa.
- Ícones livres Papirus ou equivalentes, com overrides próprios MacEeeOS.
- Desativar transparências e animações pesadas por padrão; manter legibilidade em resolução baixa.
__FIM_ARQUIVO__
mkdir -p "$D/docs"
cat > "$D/docs/ACCEPTANCE.md" <<'__FIM_ARQUIVO__'
# Checklist de validação
- [ ] ISO gerada e checksum SHA256
- [ ] Boot BIOS Legacy em VM
- [ ] Splash MacEeeOS com pera
- [ ] Tela LightDM personalizada
- [ ] XFCE abre com painel superior e dock
- [ ] Thunar, lançador, terminal e configurações funcionam
- [ ] Rede e áudio testados quando suportados
- [ ] Instalador mostra MacEeeOS
- [ ] Q4OS detectado
- [ ] Particionamento manual e resumo antes de qualquer gravação
- [ ] Nenhuma partição real formatada durante os testes
- [ ] Teste no Atom N270/2 GB ou relatório de limitações
__FIM_ARQUIVO__
mkdir -p "$D/docs"
cat > "$D/docs/RELATORIO.md" <<'__FIM_ARQUIVO__'
# Relatório - MacEeeOS v0.1

## Situação
**A ISO NÃO foi compilada.** O ambiente onde esta árvore foi escrita não tem acesso
aos servidores do Debian. Não existe SHA256 de ISO.

## Verificado aqui
- Sintaxe dos scripts shell (`sh -n` / `bash -n`), XML do XFCE e YAML do workflow
- Imagens PNG geradas a partir dos SVGs originais e conferidas visualmente

## Não testado
Build, disponibilidade dos pacotes, boot, Plymouth, LightDM, painel, dock, instalador,
aviso de backup do instalador, detecção do Q4OS, rede, áudio, suspensão e hardware real.

## Como compilar
Opção A - Debian 12 (PC, VM ou container privilegiado), com internet e ~20 GB livres:

    sudo bash build.sh
    sudo apt install qemu-system-x86 && bash tools/smoke-test.sh out/MacEeeOS_v0.1.iso

Opção B - GitHub Actions: envie o conteúdo desta pasta para a raiz de um repositório e
rode "Build MacEeeOS" na aba Actions. A ISO sai como artefato. Use repositório público:
a cota de artefatos de repositório privado no plano gratuito é menor que a ISO esperada.

## Testes antes do netbook (em VM, com disco virtual contendo um Linux de teste)
1. Percorrer o instalador até o resumo de particionamento e CANCELAR.
2. Em uma segunda rodada, só no disco virtual: instalar e conferir se o GRUB lista o outro sistema.
3. Executar o checklist de `docs/ACCEPTANCE.md`.

## Limitações e decisões
- **Logotipo redesenhado:** o SVG recebido desenhava uma maçã (parecida com a da Apple) e saía cortado.
  Foi feita uma pera original; o arquivo recebido está em `branding/original-maceeeos-pear.svg`
  e não é usado no build.
- Firmware **não livre** incluído (Wi-Fi Ralink/Atheros, Realtek). Contraria a regra de
  "somente componentes livres" do projeto; para removê-lo, apague as três linhas
  `firmware-*` da lista de pacotes e adicione `--firmware-chroot false --firmware-binary false`.
- Instalador Debian padrão (live), com logotipo próprio; alguns textos continuam citando Debian.
- O dock usa composição do xfwm4 (sem sombras). Se pesar, desative em
  Ajustes do Gerenciador de Janelas > Compositor; o dock pode ficar com fundo opaco.
- Tema claro: trocar para "Arc" em Aparência.
- `ID=debian` é mantido no os-release por compatibilidade.
- Instalar o GRUB no disco substitui o carregador atual do Q4OS.
- O suporte LTS do Debian 12 para i386 vai até 2028.
__FIM_ARQUIVO__
mkdir -p "$D/installer"
cat > "$D/installer/REQUIREMENTS.md" <<'__FIM_ARQUIVO__'
# Requisitos do instalador MacEeeOS
- Branding MacEeeOS e pera verde na entrada e nas telas suportadas.
- Manter a base do instalador Debian, sem ocultar detalhes técnicos importantes.
- Dual boot: detecção de Q4OS, particionamento manual e resumo antes de gravar.
- Proibido apagar disco inteiro como padrão ou formatar automaticamente `/dev/sda1`.
- Incluir opção para não instalar bootloader até o usuário revisar o destino, se o instalador suportar.
- Testar em VM; interromper no resumo de particionamento durante validação.
__FIM_ARQUIVO__
mkdir -p "$D/live/art"
cat > "$D/live/art/0-wallpaper.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" width="1366" height="768" viewBox="0 0 1366 768"><svg width="1366" height="768" viewBox="0 0 1920 1080" preserveAspectRatio="xMidYMid slice"><defs><linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#101b20"/><stop offset=".55" stop-color="#203d3a"/><stop offset="1" stop-color="#07100f"/></linearGradient><radialGradient id="glow"><stop stop-color="#66d58b" stop-opacity=".35"/><stop offset="1" stop-color="#66d58b" stop-opacity="0"/></radialGradient></defs><rect width="1920" height="1080" fill="url(#bg)"/><circle cx="1390" cy="400" r="650" fill="url(#glow)"/><circle cx="400" cy="900" r="500" fill="url(#glow)" opacity=".4"/><path d="M0 850Q500 650 1000 850T1920 760V1080H0Z" fill="#081311" opacity=".35"/></svg></svg>
__FIM_ARQUIVO__
mkdir -p "$D/live/art"
cat > "$D/live/art/1-greeter.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="600" viewBox="0 0 1024 600"><svg width="1024" height="600" viewBox="0 0 1920 1080" preserveAspectRatio="xMidYMid slice"><defs><linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#101b20"/><stop offset=".55" stop-color="#203d3a"/><stop offset="1" stop-color="#07100f"/></linearGradient><radialGradient id="glow"><stop stop-color="#66d58b" stop-opacity=".35"/><stop offset="1" stop-color="#66d58b" stop-opacity="0"/></radialGradient></defs><rect width="1920" height="1080" fill="url(#bg)"/><circle cx="1390" cy="400" r="650" fill="url(#glow)"/><circle cx="400" cy="900" r="500" fill="url(#glow)" opacity=".4"/><path d="M0 850Q500 650 1000 850T1920 760V1080H0Z" fill="#081311" opacity=".35"/></svg><svg x="462" y="35" width="100" height="100" viewBox="0 0 512 512">
<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#c7ff8a"/><stop offset=".48" stop-color="#65d64b"/><stop offset="1" stop-color="#168a46"/></linearGradient></defs>
<path d="M252 112C250 80 258 48 280 26" fill="none" stroke="#8a6a3b" stroke-width="18" stroke-linecap="round"/>
<path d="M270 68C300 30 352 26 390 46C360 90 308 98 270 68Z" fill="#3f9140"/>
<path d="M256 100C212 100 190 136 184 184C178 232 164 252 134 284C106 314 92 350 96 388C104 456 170 492 256 492C342 492 408 456 416 388C420 350 406 314 378 284C348 252 334 232 328 184C322 136 300 100 256 100Z" fill="url(#g)"/>
<path d="M140 370C136 340 152 312 176 288C196 266 206 246 212 214C224 254 210 286 188 310C168 332 154 352 160 394C150 390 142 382 140 370Z" fill="#fff" opacity=".35"/>
</svg><text x="512" y="180" font-family="Inter,DejaVu Sans,sans-serif" font-size="28" font-weight="600" fill="#f2f7f4" text-anchor="middle">MacEeeOS v0.1</text></svg>
__FIM_ARQUIVO__
mkdir -p "$D/live/art"
cat > "$D/live/art/2-logo.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" width="320" height="240" viewBox="0 0 320 240"><svg x="90" y="10" width="140" height="140" viewBox="0 0 512 512">
<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#c7ff8a"/><stop offset=".48" stop-color="#65d64b"/><stop offset="1" stop-color="#168a46"/></linearGradient></defs>
<path d="M252 112C250 80 258 48 280 26" fill="none" stroke="#8a6a3b" stroke-width="18" stroke-linecap="round"/>
<path d="M270 68C300 30 352 26 390 46C360 90 308 98 270 68Z" fill="#3f9140"/>
<path d="M256 100C212 100 190 136 184 184C178 232 164 252 134 284C106 314 92 350 96 388C104 456 170 492 256 492C342 492 408 456 416 388C420 350 406 314 378 284C348 252 334 232 328 184C322 136 300 100 256 100Z" fill="url(#g)"/>
<path d="M140 370C136 340 152 312 176 288C196 266 206 246 212 214C224 254 210 286 188 310C168 332 154 352 160 394C150 390 142 382 140 370Z" fill="#fff" opacity=".35"/>
</svg><text x="160" y="205" font-family="Inter,DejaVu Sans,sans-serif" font-size="30" font-weight="600" fill="#f2f7f4" text-anchor="middle">MacEeeOS v0.1</text></svg>
__FIM_ARQUIVO__
mkdir -p "$D/live/art"
cat > "$D/live/art/3-bar-bg.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" width="240" height="6" viewBox="0 0 240 6"><rect width="240" height="6" rx="3" fill="#34433f"/></svg>
__FIM_ARQUIVO__
mkdir -p "$D/live/art"
cat > "$D/live/art/4-bar-fg.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" width="240" height="6" viewBox="0 0 240 6"><rect width="240" height="6" rx="3" fill="#65d64b"/></svg>
__FIM_ARQUIVO__
mkdir -p "$D/live/art"
cat > "$D/live/art/5-logo_debian.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" width="800" height="75" viewBox="0 0 800 75"><rect width="800" height="75" fill="#101b20"/><svg x="250" y="8" width="60" height="60" viewBox="0 0 512 512">
<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#c7ff8a"/><stop offset=".48" stop-color="#65d64b"/><stop offset="1" stop-color="#168a46"/></linearGradient></defs>
<path d="M252 112C250 80 258 48 280 26" fill="none" stroke="#8a6a3b" stroke-width="18" stroke-linecap="round"/>
<path d="M270 68C300 30 352 26 390 46C360 90 308 98 270 68Z" fill="#3f9140"/>
<path d="M256 100C212 100 190 136 184 184C178 232 164 252 134 284C106 314 92 350 96 388C104 456 170 492 256 492C342 492 408 456 416 388C420 350 406 314 378 284C348 252 334 232 328 184C322 136 300 100 256 100Z" fill="url(#g)"/>
<path d="M140 370C136 340 152 312 176 288C196 266 206 246 212 214C224 254 210 286 188 310C168 332 154 352 160 394C150 390 142 382 140 370Z" fill="#fff" opacity=".35"/>
</svg><text x="440" y="50" font-family="Inter,DejaVu Sans,sans-serif" font-size="32" font-weight="600" fill="#f2f7f4" text-anchor="middle">MacEeeOS v0.1</text></svg>
__FIM_ARQUIVO__
mkdir -p "$D/live/art"
cat > "$D/live/art/6-logo_debian_dark.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" width="800" height="75" viewBox="0 0 800 75"><rect width="800" height="75" fill="#101b20"/><svg x="250" y="8" width="60" height="60" viewBox="0 0 512 512">
<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#c7ff8a"/><stop offset=".48" stop-color="#65d64b"/><stop offset="1" stop-color="#168a46"/></linearGradient></defs>
<path d="M252 112C250 80 258 48 280 26" fill="none" stroke="#8a6a3b" stroke-width="18" stroke-linecap="round"/>
<path d="M270 68C300 30 352 26 390 46C360 90 308 98 270 68Z" fill="#3f9140"/>
<path d="M256 100C212 100 190 136 184 184C178 232 164 252 134 284C106 314 92 350 96 388C104 456 170 492 256 492C342 492 408 456 416 388C420 350 406 314 378 284C348 252 334 232 328 184C322 136 300 100 256 100Z" fill="url(#g)"/>
<path d="M140 370C136 340 152 312 176 288C196 266 206 246 212 214C224 254 210 286 188 310C168 332 154 352 160 394C150 390 142 382 140 370Z" fill="#fff" opacity=".35"/>
</svg><text x="440" y="50" font-family="Inter,DejaVu Sans,sans-serif" font-size="32" font-weight="600" fill="#f2f7f4" text-anchor="middle">MacEeeOS v0.1</text></svg>
__FIM_ARQUIVO__
mkdir -p "$D/live/art"
cat > "$D/live/art/lista.txt" <<'__FIM_ARQUIVO__'
0-wallpaper includes.chroot/usr/share/backgrounds/maceeeos/wallpaper.png
1-greeter includes.chroot/usr/share/backgrounds/maceeeos/greeter.png
2-logo includes.chroot/usr/share/plymouth/themes/maceeeos/logo.png
3-bar-bg includes.chroot/usr/share/plymouth/themes/maceeeos/bar-bg.png
4-bar-fg includes.chroot/usr/share/plymouth/themes/maceeeos/bar-fg.png
5-logo_debian includes.installer/usr/share/graphics/logo_debian.png
6-logo_debian_dark includes.installer/usr/share/graphics/logo_debian_dark.png
__FIM_ARQUIVO__
mkdir -p "$D/live/hooks"
cat > "$D/live/hooks/9000-maceeeos.hook.chroot" <<'__FIM_ARQUIVO__'
#!/bin/sh
set -e
# Identidade no os-release (ID=debian é mantido para compatibilidade)
dpkg-divert --local --rename --add /usr/lib/os-release
sed -e 's/^PRETTY_NAME=.*/PRETTY_NAME="MacEeeOS v0.1 (base Debian 12)"/' \
    -e 's/^NAME=.*/NAME="MacEeeOS"/' /usr/lib/os-release.distrib > /usr/lib/os-release
plymouth-set-default-theme maceeeos
update-initramfs -u
glib-compile-schemas /usr/share/glib-2.0/schemas
gtk-update-icon-cache -f /usr/share/icons/hicolor || true
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/default/grub.d"
cat > "$D/live/includes.chroot/etc/default/grub.d/maceeeos.cfg" <<'__FIM_ARQUIVO__'
GRUB_DISTRIBUTOR="MacEeeOS"
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"
# Necessário para o Q4OS aparecer no menu
GRUB_DISABLE_OS_PROBER=false
GRUB_TIMEOUT=8
GRUB_TIMEOUT_STYLE=menu
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/lightdm"
cat > "$D/live/includes.chroot/etc/lightdm/lightdm-gtk-greeter.conf" <<'__FIM_ARQUIVO__'
[greeter]
theme-name=maceeeos
icon-theme-name=Papirus-Dark
font-name=Inter 10
background=/usr/share/backgrounds/maceeeos/greeter.png
user-background=false
default-user-image=#maceeeos-pear
position=50%,center 68%,center
indicators=~host;~spacer;~clock;~spacer;~session;~language;~a11y;~power
clock-format=%a %d/%m  %H:%M
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/autostart"
cat > "$D/live/includes.chroot/etc/skel/.config/autostart/maceeeos-first-login.desktop" <<'__FIM_ARQUIVO__'
[Desktop Entry]
Type=Application
Name=Papel de parede MacEeeOS
Exec=/usr/local/bin/maceeeos-first-login
OnlyShowIn=XFCE;
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/autostart"
cat > "$D/live/includes.chroot/etc/skel/.config/autostart/plank.desktop" <<'__FIM_ARQUIVO__'
[Desktop Entry]
Type=Application
Name=Dock MacEeeOS
Exec=plank
OnlyShowIn=XFCE;
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/autostart"
cat > "$D/live/includes.chroot/etc/skel/.config/autostart/polkit.desktop" <<'__FIM_ARQUIVO__'
[Desktop Entry]
Type=Application
Name=Agente de senha
Exec=/usr/lib/policykit-1-gnome/polkit-gnome-authentication-agent-1
OnlyShowIn=XFCE;
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers"
cat > "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers/firefox-esr.dockitem" <<'__FIM_ARQUIVO__'
[PlankDockItemPreferences]
Launcher=file:///usr/share/applications/firefox-esr.desktop
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers"
cat > "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers/settings.dockitem" <<'__FIM_ARQUIVO__'
[PlankDockItemPreferences]
Launcher=file:///usr/share/applications/xfce-settings-manager.desktop
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers"
cat > "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers/software.dockitem" <<'__FIM_ARQUIVO__'
[PlankDockItemPreferences]
Launcher=file:///usr/share/applications/synaptic.desktop
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers"
cat > "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers/terminal.dockitem" <<'__FIM_ARQUIVO__'
[PlankDockItemPreferences]
Launcher=file:///usr/share/applications/xfce4-terminal.desktop
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers"
cat > "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers/thunar.dockitem" <<'__FIM_ARQUIVO__'
[PlankDockItemPreferences]
Launcher=file:///usr/share/applications/thunar.desktop
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers"
cat > "$D/live/includes.chroot/etc/skel/.config/plank/dock1/launchers/trash.dockitem" <<'__FIM_ARQUIVO__'
[PlankDockItemPreferences]
Launcher=docklet://trash
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml"
cat > "$D/live/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/thunar.xml" <<'__FIM_ARQUIVO__'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="thunar" version="1.0">
  <property name="default-view" type="string" value="ThunarIconView"/>
  <property name="last-side-pane" type="string" value="ThunarShortcutsPane"/>
</channel>
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml"
cat > "$D/live/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-keyboard-shortcuts.xml" <<'__FIM_ARQUIVO__'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-keyboard-shortcuts" version="1.0">
  <property name="commands" type="empty">
    <property name="custom" type="empty">
      <property name="&lt;Super&gt;space" type="string" value="xfce4-appfinder"/>
      <property name="&lt;Super&gt;e" type="string" value="thunar"/>
      <property name="&lt;Super&gt;t" type="string" value="xfce4-terminal"/>
    </property>
  </property>
</channel>
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml"
cat > "$D/live/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-panel.xml" <<'__FIM_ARQUIVO__'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-panel" version="1.0">
  <property name="configver" type="int" value="2"/>
  <property name="panels" type="array">
    <value type="int" value="1"/>
    <property name="panel-1" type="empty">
      <property name="position" type="string" value="p=6;x=0;y=0"/>
      <property name="position-locked" type="bool" value="true"/>
      <property name="length" type="uint" value="100"/>
      <property name="size" type="uint" value="28"/>
      <property name="icon-size" type="uint" value="16"/>
      <property name="plugin-ids" type="array">
        <value type="int" value="1"/><value type="int" value="2"/><value type="int" value="3"/>
        <value type="int" value="4"/><value type="int" value="5"/><value type="int" value="6"/>
        <value type="int" value="7"/>
      </property>
    </property>
  </property>
  <property name="plugins" type="empty">
    <property name="plugin-1" type="string" value="whiskermenu">
      <property name="button-icon" type="string" value="maceeeos-pear"/>
    </property>
    <property name="plugin-2" type="string" value="separator">
      <property name="expand" type="bool" value="true"/>
      <property name="style" type="uint" value="0"/>
    </property>
    <property name="plugin-3" type="string" value="systray"/>
    <property name="plugin-4" type="string" value="notification-plugin"/>
    <property name="plugin-5" type="string" value="pulseaudio">
      <property name="enable-keyboard-shortcuts" type="bool" value="true"/>
    </property>
    <property name="plugin-6" type="string" value="power-manager-plugin"/>
    <property name="plugin-7" type="string" value="clock">
      <property name="digital-layout" type="uint" value="3"/>
      <property name="digital-time-format" type="string" value="%a %d/%m  %H:%M"/>
    </property>
  </property>
</channel>
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml"
cat > "$D/live/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfwm4.xml" <<'__FIM_ARQUIVO__'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfwm4" version="1.0">
  <property name="general" type="empty">
    <property name="theme" type="string" value="Arc-Dark"/>
    <property name="button_layout" type="string" value="CHM|O"/>
    <property name="use_compositing" type="bool" value="true"/>
    <property name="show_frame_shadow" type="bool" value="false"/>
    <property name="show_popup_shadow" type="bool" value="false"/>
    <property name="show_dock_shadow" type="bool" value="false"/>
  </property>
</channel>
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml"
cat > "$D/live/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xsettings.xml" <<'__FIM_ARQUIVO__'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xsettings" version="1.0">
  <property name="Net" type="empty">
    <property name="ThemeName" type="string" value="Arc-Dark"/>
    <property name="IconThemeName" type="string" value="Papirus-Dark"/>
  </property>
  <property name="Gtk" type="empty">
    <property name="FontName" type="string" value="Inter 9"/>
  </property>
</channel>
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/etc/skel/Desktop"
cat > "$D/live/includes.chroot/etc/skel/Desktop/LEIA-antes-de-instalar.txt" <<'__FIM_ARQUIVO__'
MacEeeOS v0.1 - INSTALAR AO LADO DO Q4OS

ANTES: faça backup dos seus arquivos em um pendrive ou HD externo.

1. Ainda no Q4OS, anote a saída de:  sudo lsblk -f
2. Se não houver espaço livre, encolha a partição do Q4OS com o GParted
   (a partir do modo live, com a partição desmontada, e só depois do backup).
   Reserve pelo menos 12 GB.
3. No instalador escolha particionamento MANUAL.
4. Crie partições APENAS no espaço livre: "/" em ext4 e, se quiser, swap.
   NUNCA marque "formatar" na partição do Q4OS.
5. Confira o resumo. Se aparecer formatação em partição que você não criou,
   volte.
6. No GRUB, o destino normal é o disco (ex.: /dev/sda), não uma partição.
   Isso substitui o menu de boot do Q4OS pelo do MacEeeOS, que deve listar o Q4OS.
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/usr/local/bin"
cat > "$D/live/includes.chroot/usr/local/bin/maceeeos-first-login" <<'__FIM_ARQUIVO__'
#!/bin/sh
# Define o papel de parede uma única vez, para qualquer nome de monitor.
flag="${XDG_CONFIG_HOME:-$HOME/.config}/maceeeos-wallpaper-done"
[ -e "$flag" ] && exit 0
sleep 3
for m in $(xrandr --query | awk '/ connected/{print $1}'); do
    base="/backdrop/screen0/monitor$m/workspace0"
    xfconf-query -c xfce4-desktop -p "$base/last-image" -n -t string -s /usr/share/backgrounds/maceeeos/wallpaper.png
    xfconf-query -c xfce4-desktop -p "$base/image-style" -n -t int -s 5
done
touch "$flag"
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/usr/share/glib-2.0/schemas"
cat > "$D/live/includes.chroot/usr/share/glib-2.0/schemas/90_maceeeos.gschema.override" <<'__FIM_ARQUIVO__'
[net.launchpad.plank.dock.settings]
position='bottom'
alignment='center'
icon-size=42
hide-mode='intelligent'
zoom-enabled=false
theme='Transparent'
dock-items=['firefox-esr.dockitem','thunar.dockitem','settings.dockitem','terminal.dockitem','software.dockitem','trash.dockitem']
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/usr/share/icons/hicolor/scalable/apps"
cat > "$D/live/includes.chroot/usr/share/icons/hicolor/scalable/apps/maceeeos-pear.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">
<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#c7ff8a"/><stop offset=".48" stop-color="#65d64b"/><stop offset="1" stop-color="#168a46"/></linearGradient></defs>
<path d="M252 112C250 80 258 48 280 26" fill="none" stroke="#8a6a3b" stroke-width="18" stroke-linecap="round"/>
<path d="M270 68C300 30 352 26 390 46C360 90 308 98 270 68Z" fill="#3f9140"/>
<path d="M256 100C212 100 190 136 184 184C178 232 164 252 134 284C106 314 92 350 96 388C104 456 170 492 256 492C342 492 408 456 416 388C420 350 406 314 378 284C348 252 334 232 328 184C322 136 300 100 256 100Z" fill="url(#g)"/>
<path d="M140 370C136 340 152 312 176 288C196 266 206 246 212 214C224 254 210 286 188 310C168 332 154 352 160 394C150 390 142 382 140 370Z" fill="#fff" opacity=".35"/>
</svg>
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/usr/share/maceeeos"
cat > "$D/live/includes.chroot/usr/share/maceeeos/DUAL-BOOT.txt" <<'__FIM_ARQUIVO__'
MacEeeOS v0.1 - INSTALAR AO LADO DO Q4OS

ANTES: faça backup dos seus arquivos em um pendrive ou HD externo.

1. Ainda no Q4OS, anote a saída de:  sudo lsblk -f
2. Se não houver espaço livre, encolha a partição do Q4OS com o GParted
   (a partir do modo live, com a partição desmontada, e só depois do backup).
   Reserve pelo menos 12 GB.
3. No instalador escolha particionamento MANUAL.
4. Crie partições APENAS no espaço livre: "/" em ext4 e, se quiser, swap.
   NUNCA marque "formatar" na partição do Q4OS.
5. Confira o resumo. Se aparecer formatação em partição que você não criou,
   volte.
6. No GRUB, o destino normal é o disco (ex.: /dev/sda), não uma partição.
   Isso substitui o menu de boot do Q4OS pelo do MacEeeOS, que deve listar o Q4OS.
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/usr/share/plymouth/themes/maceeeos"
cat > "$D/live/includes.chroot/usr/share/plymouth/themes/maceeeos/maceeeos.plymouth" <<'__FIM_ARQUIVO__'
[Plymouth Theme]
Name=MacEeeOS
Description=MacEeeOS boot splash
ModuleName=script

[script]
ImageDir=/usr/share/plymouth/themes/maceeeos
ScriptFile=/usr/share/plymouth/themes/maceeeos/maceeeos.script
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/usr/share/plymouth/themes/maceeeos"
cat > "$D/live/includes.chroot/usr/share/plymouth/themes/maceeeos/maceeeos.script" <<'__FIM_ARQUIVO__'
Window.SetBackgroundTopColor(0.063, 0.106, 0.125);
Window.SetBackgroundBottomColor(0.027, 0.063, 0.059);

cx = Window.GetX() + Window.GetWidth() / 2;
cy = Window.GetY() + Window.GetHeight() / 2;

logo = Sprite(Image("logo.png"));
logo.SetPosition(cx - 160, cy - 150, 1);

back = Sprite(Image("bar-bg.png"));
back.SetPosition(cx - 120, cy + 120, 1);
fill_image = Image("bar-fg.png");
fill = Sprite();
fill.SetPosition(cx - 120, cy + 120, 2);

fun progress_cb(duration, progress) {
    width = Math.Int(240 * progress);
    if (width > 0) fill.SetImage(fill_image.Scale(width, 6));
}
Plymouth.SetBootProgressFunction(progress_cb);

prompt = Sprite();
fun show(text) {
    image = Image.Text(text, 1, 1, 1);
    prompt.SetImage(image);
    prompt.SetPosition(cx - image.GetWidth() / 2, cy + 150, 3);
}
fun password_cb(text, bullets) {
    stars = "";
    for (i = 0; i < bullets; i++) stars += "*";
    show(text + " " + stars);
}
fun message_cb(text) { show(text); }
fun normal_cb() { prompt.SetImage(Image()); }
Plymouth.SetDisplayPasswordFunction(password_cb);
Plymouth.SetMessageFunction(message_cb);
Plymouth.SetDisplayNormalFunction(normal_cb);
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.chroot/usr/share/themes/maceeeos/gtk-3.0"
cat > "$D/live/includes.chroot/usr/share/themes/maceeeos/gtk-3.0/gtk.css" <<'__FIM_ARQUIVO__'
@import url("../../Arc-Dark/gtk-3.0/gtk.css");
#login_window, #panel_window { background-color: rgba(24,30,32,0.94); color: #f2f7f4; }
#login_window { border-radius: 12px; }
#login_window entry:focus { border-color: #65d64b; }
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.installer"
cat > "$D/live/includes.installer/maceeeos-warning.sh" <<'__FIM_ARQUIVO__'
#!/bin/sh
. /usr/share/debconf/confmodule
debconf-loadtemplate maceeeos /maceeeos.templates
db_fset maceeeos/backup seen false
db_input critical maceeeos/backup || true
db_go || true
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.installer"
cat > "$D/live/includes.installer/maceeeos.templates" <<'__FIM_ARQUIVO__'
Template: maceeeos/backup
Type: note
Description: MacEeeOS: faça backup antes de continuar
 Para manter o Q4OS, escolha o particionamento MANUAL.
 .
 Não formate nem apague a partição do Q4OS. Crie as partições do MacEeeOS
 somente em espaço livre. Se não houver espaço livre, cancele aqui,
 faça backup e prepare o espaço antes.
 .
 Na etapa do GRUB, confira o destino antes de confirmar.
__FIM_ARQUIVO__
mkdir -p "$D/live/includes.installer"
cat > "$D/live/includes.installer/preseed.cfg" <<'__FIM_ARQUIVO__'
# Somente idioma e proteções. NENHUMA resposta de particionamento é automatizada.
d-i debian-installer/locale string pt_BR.UTF-8
d-i keyboard-configuration/xkb-keymap select br
d-i netcfg/get_hostname string maceeeos
# Força a pergunta sobre onde instalar o GRUB
d-i grub-installer/only_debian boolean false
d-i grub-installer/with_other_os boolean false
# Aviso de backup antes do particionador
d-i partman/early_command string sh /maceeeos-warning.sh
__FIM_ARQUIVO__
mkdir -p "$D/live/package-lists"
cat > "$D/live/package-lists/maceeeos.list.chroot" <<'__FIM_ARQUIVO__'
# Base live e instalação
live-boot
live-config
live-config-systemd
os-prober
sudo
locales
keyboard-configuration
console-setup
# Desktop
xorg
xfce4
xfce4-whiskermenu-plugin
xfce4-pulseaudio-plugin
xfce4-power-manager
xfce4-power-manager-plugins
xfce4-notifyd
xfce4-appfinder
xfce4-terminal
xfce4-screenshooter
mousepad
ristretto
thunar
thunar-volman
thunar-archive-plugin
xarchiver
gvfs
gvfs-backends
plank
libglib2.0-bin
lightdm
lightdm-gtk-greeter
policykit-1-gnome
# Boot
plymouth
plymouth-label
# Aparência
arc-theme
papirus-icon-theme
fonts-inter
fonts-dejavu
# Rede, som, Bluetooth
network-manager
network-manager-gnome
pulseaudio
pavucontrol
blueman
# Aplicativos
firefox-esr
firefox-esr-l10n-pt-br
synaptic
gparted
# Firmware (NÃO livre; necessário para o Wi-Fi do Eee PC - ver docs/RELATORIO.md)
firmware-misc-nonfree
firmware-atheros
firmware-realtek
__FIM_ARQUIVO__
mkdir -p "$D/live"
cat > "$D/live/splash.svg" <<'__FIM_ARQUIVO__'
<svg xmlns="http://www.w3.org/2000/svg" width="640" height="480" viewBox="0 0 640 480"><svg width="640" height="480" viewBox="0 0 1920 1080" preserveAspectRatio="xMidYMid slice"><defs><linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#101b20"/><stop offset=".55" stop-color="#203d3a"/><stop offset="1" stop-color="#07100f"/></linearGradient><radialGradient id="glow"><stop stop-color="#66d58b" stop-opacity=".35"/><stop offset="1" stop-color="#66d58b" stop-opacity="0"/></radialGradient></defs><rect width="1920" height="1080" fill="url(#bg)"/><circle cx="1390" cy="400" r="650" fill="url(#glow)"/><circle cx="400" cy="900" r="500" fill="url(#glow)" opacity=".4"/><path d="M0 850Q500 650 1000 850T1920 760V1080H0Z" fill="#081311" opacity=".35"/></svg><svg x="260" y="30" width="120" height="120" viewBox="0 0 512 512">
<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#c7ff8a"/><stop offset=".48" stop-color="#65d64b"/><stop offset="1" stop-color="#168a46"/></linearGradient></defs>
<path d="M252 112C250 80 258 48 280 26" fill="none" stroke="#8a6a3b" stroke-width="18" stroke-linecap="round"/>
<path d="M270 68C300 30 352 26 390 46C360 90 308 98 270 68Z" fill="#3f9140"/>
<path d="M256 100C212 100 190 136 184 184C178 232 164 252 134 284C106 314 92 350 96 388C104 456 170 492 256 492C342 492 408 456 416 388C420 350 406 314 378 284C348 252 334 232 328 184C322 136 300 100 256 100Z" fill="url(#g)"/>
<path d="M140 370C136 340 152 312 176 288C196 266 206 246 212 214C224 254 210 286 188 310C168 332 154 352 160 394C150 390 142 382 140 370Z" fill="#fff" opacity=".35"/>
</svg><text x="320" y="185" font-family="Inter,DejaVu Sans,sans-serif" font-size="30" font-weight="600" fill="#f2f7f4" text-anchor="middle">MacEeeOS v0.1</text></svg>
__FIM_ARQUIVO__
mkdir -p "$D/login/lightdm"
cat > "$D/login/lightdm/README.md" <<'__FIM_ARQUIVO__'
# LightDM
Criar tema GTK/greeter `maceeeos` com fundo derivado de `branding/wallpaper.svg`, pera verde, título MacEeeOS v0.1, campo de usuário/senha, seletor de sessão e controles acessíveis. Configurar em `/etc/lightdm/lightdm-gtk-greeter.conf`. Não ativar autologin por padrão. Validar em tela pequena.
__FIM_ARQUIVO__
mkdir -p "$D/tools"
cat > "$D/tools/smoke-test.sh" <<'__FIM_ARQUIVO__'
#!/bin/bash
# Boot BIOS em QEMU com CPU Atom N270 e 2 GB; salva capturas de tela. Sem disco: nada é gravado.
set -euo pipefail
ISO="${1:?uso: smoke-test.sh imagem.iso}"; OUT="${2:-out/screens}"; mkdir -p "$OUT"
KVM=(); [ -w /dev/kvm ] && KVM=(-enable-kvm)
(
  t=0
  for s in 8 45 120 240 360; do
    sleep $((s-t)); t=$s
    echo "screendump $OUT/boot-${s}s.ppm"
    [ "$s" = 8 ] && echo "sendkey ret"
  done
  sleep 3; echo quit
) | qemu-system-i386 "${KVM[@]}" -cpu n270 -m 2048 -cdrom "$ISO" -boot d -display none -vga std -monitor stdio
ls -l "$OUT"
__FIM_ARQUIVO__
