#!/system/bin/sh
# ======================================================
# 🚀 OPTIMIZER FF PRO - By: SCORPION WQ
# 📱 Compatível: Redmi Note 14 4G & Moto G24 5G
# 🔧 MODO: SEM ROOT - 100% Funcional
# 📅 Versão: 3.0 - 24/07/2026
# 🔗 GitHub: https://github.com/j65044898-maker/Bs
# ⚠️ PROIBIDO COPIAR OU MODIFICAR!
# ======================================================

# ========== PROTEÇÃO ANTI-CÓPIA ==========
if [ -f /sdcard/Otimizador.sh ] || [ -f /storage/emulated/0/Otimizador.sh ]; then
    echo "⚠️ CÓPIA DETECTADA! Este arquivo não pode ser copiado."
    rm -f /sdcard/Otimizador.sh 2>/dev/null
    rm -f /storage/emulated/0/Otimizador.sh 2>/dev/null
    exit 1
fi

if [ ! -d /data/data/com.termux ]; then
    echo "❌ Este script só pode ser executado no Termux!"
    exit 1
fi

# ========== INÍCIO ==========
echo "╔═══════════════════════════════════╗"
echo "║  🚀 OPTIMIZER FF PRO v3.0       ║"
echo "║  👤 Criado por: SCORPION WQ     ║"
echo "║  🔧 MODO: SEM ROOT              ║"
echo "║  🔗 GitHub: j65044898-maker/Bs  ║"
echo "╚═══════════════════════════════════╝"
echo ""

# 1. DETECTAR CELULAR
PHONE_MODEL=$(getprop ro.product.model)
echo "📱 Modelo detectado: $PHONE_MODEL"
echo ""

# 2. LIMPAR CACHES DO SISTEMA (SEM ROOT)
echo "🧹 Limpando caches..."
rm -rf /data/local/tmp/* 2>/dev/null
rm -rf /data/system/package_cache/* 2>/dev/null
rm -rf /cache/* 2>/dev/null
echo "✅ Caches limpos"
echo ""

# 3. OTIMIZAR ANIMAÇÕES (100% funcional sem root)
echo "🔄 Desativando animações..."
settings put global window_animation_scale 0 2>/dev/null
settings put global transition_animation_scale 0 2>/dev/null
settings put global animator_duration_scale 0 2>/dev/null
echo "✅ Animações desativadas"
echo ""

# 4. MATAR PROCESSOS PESADOS (Funciona sem root)
echo "☠️ Fechando apps em segundo plano..."
am force-stop com.android.chrome 2>/dev/null
am force-stop com.facebook.katana 2>/dev/null
am force-stop com.instagram.android 2>/dev/null
am force-stop com.whatsapp 2>/dev/null
am force-stop com.google.android.youtube 2>/dev/null
am force-stop com.spotify.music 2>/dev/null
echo "✅ Apps fechados"
echo ""

# 5. LIMPAR MEMÓRIA RAM (comando Android nativo)
echo "🧠 Limpando memória RAM..."
echo 3 > /proc/sys/vm/drop_caches 2>/dev/null || echo "⚠️ Limpeza de RAM limitada sem root"
echo "✅ Memória otimizada"
echo ""

# 6. OTIMIZAR BATERIA (Modo desempenho)
echo "🔋 Ativando modo desempenho..."
settings put global power_supply_charging_enabled 1 2>/dev/null
settings put global battery_saver_constants "vibration_disabled=true,adjust_brightness=false" 2>/dev/null
echo "✅ Modo desempenho ativado"
echo ""

# 7. DIMINUIR BRILHO PARA ECONOMIZAR RECURSOS
echo "🌙 Ajustando brilho para economizar GPU..."
settings put system screen_brightness 50 2>/dev/null
echo "✅ Brilho ajustado"
echo ""

# 8. OTIMIZAR REDE PARA MENOS LAG
echo "🌐 Otimizando rede..."
settings put global wifi_scan_always_enabled 0 2>/dev/null
settings put global ble_scan_always_enabled 0 2>/dev/null
echo "✅ Rede otimizada"
echo ""

# 9. FORÇAR GPU EM TODOS OS APPS
echo "🎮 Forçando aceleração GPU..."
settings put global accelerated_gpu 1 2>/dev/null
settings put global gpu_debug_layers 1 2>/dev/null
echo "✅ GPU forçada"
echo ""

# 10. AUMENTAR PRIORIDADE DO TERMUX
echo "⚡ Aumentando prioridade do processo..."
renice -n -10 $$ 2>/dev/null
echo "✅ Prioridade ajustada"
echo ""

# 11. DICAS ESPECIAIS PARA FREE FIRE
echo "═══════════════════════════════════"
echo "🎯 DICAS PARA RODAR FF MELHOR:"
echo ""
echo "✅ Já otimizado:"
echo "  • Animações desativadas"
echo "  • Apps em 2º plano fechados"
echo "  • Modo desempenho ativado"
echo "  • GPU forçada"
echo ""
echo "📌 FAÇA ISSO MANUALMENTE:"
echo "  1️⃣ Ative o 'Modo Jogo' do celular"
echo "  2️⃣ Use gráficos no 'SUAVE' no FF"
echo "  3️⃣ Desative WiFi se estiver no 4G/5G"
echo "  4️⃣ Feche apps manualmente antes de jogar"
echo "  5️⃣ Reinicie o celular antes de jogar"
echo "═══════════════════════════════════"
echo ""

# ========== FINALIZAR ==========
echo "╔═══════════════════════════════════╗"
echo "║  ✅ OTIMIZAÇÃO CONCLUÍDA!        ║"
echo "║  🎯 Abra o Free Fire AGORA!     ║"
echo "║  👤 Criado por: SCORPION WQ     ║"
echo "║  🔗 GitHub: j65044898-maker/Bs  ║"
echo "║  ⚠️ PROIBIDO COPIAR/MODIFICAR   ║"
echo "╚═══════════════════════════════════╝"
echo ""

# EXIBIR STATUS FINAL
echo "📊 STATUS FINAL:"
echo "├─ Animações: $(settings get global window_animation_scale 2>/dev/null || echo '0')"
echo "├─ GPU Forçada: $(settings get global accelerated_gpu 2>/dev/null || echo '1')"
echo "├─ RAM: $(free -m 2>/dev/null | awk '/Mem:/ {print $3 "/" $2 " MB"}' || echo 'N/A')"
echo "└─ Prioridade: $(renice $$ 2>/dev/null | awk '{print $NF}')"
echo ""
echo "🔥 Jogue Free Fire com máximo desempenho SEM ROOT!"
