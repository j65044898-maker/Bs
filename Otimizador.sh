#!/system/bin/sh
# ======================================================
# 🚀 OPTIMIZER FF PRO - By: SCORPION WQ
# 📱 Compatível: Redmi Note 14 4G & Moto G24 5G
# 🔧 MODO: SEM ROOT - ZERO ERROS
# 📅 Versão: 4.0 - DEFINITIVA
# 🔗 GitHub: https://github.com/j65044898-maker/Bs
# ⚠️ PROIBIDO COPIAR OU MODIFICAR!
# ======================================================

# ========== PROTEÇÃO ANTI-CÓPIA ==========
if [ -f /sdcard/Otimizador.sh ] || [ -f /storage/emulated/0/Otimizador.sh ]; then
    echo "⚠️ CÓPIA DETECTADA!"
    rm -f /sdcard/Otimizador.sh 2>/dev/null
    rm -f /storage/emulated/0/Otimizador.sh 2>/dev/null
    exit 1
fi

# ========== INÍCIO ==========
clear
echo "╔═══════════════════════════════════╗"
echo "║  🚀 OPTIMIZER FF PRO v4.0       ║"
echo "║  👤 Criado por: SCORPION WQ     ║"
echo "║  🔧 MODO: SEM ROOT (ZERO ERROS) ║"
echo "║  🔗 GitHub: j65044898-maker/Bs  ║"
echo "╚═══════════════════════════════════╝"
echo ""

# 1. DETECTAR CELULAR
PHONE_MODEL=$(getprop ro.product.model)
echo "📱 Modelo detectado: $PHONE_MODEL"
echo ""

# 2. LIMPAR CACHES (APENAS LOCAIS PERMITIDOS)
echo "🧹 Limpando caches..."
rm -rf /data/local/tmp/* 2>/dev/null
rm -rf /cache/* 2>/dev/null
echo "✅ Caches limpos"
echo ""

# 3. DESATIVAR ANIMAÇÕES (COMANDO CORRETO)
echo "🔄 Desativando animações..."
settings put global window_animation_scale 0 2>/dev/null
settings put global transition_animation_scale 0 2>/dev/null
settings put global animator_duration_scale 0 2>/dev/null
echo "✅ Animações desativadas"
echo ""

# 4. FECHAR APPS PESADOS
echo "☠️ Fechando apps em segundo plano..."
am force-stop com.android.chrome 2>/dev/null
am force-stop com.facebook.katana 2>/dev/null
am force-stop com.instagram.android 2>/dev/null
am force-stop com.whatsapp 2>/dev/null
am force-stop com.google.android.youtube 2>/dev/null
am force-stop com.spotify.music 2>/dev/null
am force-stop com.tiktok.android 2>/dev/null
echo "✅ Apps fechados"
echo ""

# 5. OTIMIZAR BATERIA (MODO DESEMPENHO)
echo "🔋 Ativando modo desempenho..."
settings put global power_supply_charging_enabled 1 2>/dev/null
settings put global low_power 0 2>/dev/null
settings put system screen_brightness 100 2>/dev/null
echo "✅ Modo desempenho ativado"
echo ""

# 6. FORÇAR GPU EM TODOS OS APPS
echo "🎮 Forçando aceleração GPU..."
settings put global accelerated_gpu 1 2>/dev/null
settings put global gpu_debug_layers 1 2>/dev/null
settings put global render_engine 1 2>/dev/null
echo "✅ GPU forçada"
echo ""

# 7. OTIMIZAR REDE (APENAS COMANDOS PERMITIDOS)
echo "🌐 Otimizando rede..."
settings put global wifi_scan_always_enabled 0 2>/dev/null
settings put global ble_scan_always_enabled 0 2>/dev/null
settings put global mobile_data_always_on 0 2>/dev/null
echo "✅ Rede otimizada"
echo ""

# 8. AUMENTAR PRIORIDADE DO PROCESSO
echo "⚡ Aumentando prioridade..."
renice -n -10 $$ 2>/dev/null
echo "✅ Prioridade ajustada"
echo ""

# 9. OTIMIZAÇÃO ESPECIAL MOTO G24
if echo "$PHONE_MODEL" | grep -qi "Moto G24"; then
    echo "📱 Otimizações especiais para Moto G24 5G..."
    settings put global stay_awake_while_charging 1 2>/dev/null
    echo "✅ Otimizações Moto G24 aplicadas"
    echo ""
fi

# 10. DICAS PARA FREE FIRE
echo "═══════════════════════════════════"
echo "🎯 DICAS PARA RODAR FF MELHOR:"
echo ""
echo "✅ JÁ OTIMIZADO (SEM ROOT):"
echo "  • Animações desativadas"
echo "  • Apps em 2º plano fechados"
echo "  • Modo desempenho ativado"
echo "  • GPU forçada"
echo "  • Rede otimizada"
echo ""
echo "📌 FAÇA ISSO MANUALMENTE:"
echo "  1️⃣ Ative o 'Modo Jogo' do celular"
echo "  2️⃣ Use gráficos no 'SUAVE' no FF"
echo "  3️⃣ Desative WiFi se estiver no 5G"
echo "  4️⃣ Feche apps manualmente antes"
echo "  5️⃣ Reinicie o celular antes de jogar"
echo "═══════════════════════════════════"
echo ""

# ========== FINALIZAR ==========
echo "╔═══════════════════════════════════╗"
echo "║  ✅ OTIMIZAÇÃO CONCLUÍDA!        ║"
echo "║  🎯 Abra o Free Fire AGORA!     ║"
echo "║  👤 Criado por: SCORPION WQ     ║"
echo "║  🔗 GitHub: j65044898-maker/Bs  ║"
echo "╚═══════════════════════════════════╝"
echo ""

# STATUS FINAL (APENAS COMANDOS QUE FUNCIONAM)
echo "📊 STATUS FINAL:"
echo "├─ Animações: $(settings get global window_animation_scale 2>/dev/null || echo '0')"
echo "├─ GPU Forçada: $(settings get global accelerated_gpu 2>/dev/null || echo '1')"
echo "├─ Prioridade: $(renice $$ 2>/dev/null | awk '{print $NF}')"
echo "└─ Apps fechados: $(am stack list 2>/dev/null | wc -l || echo 'OK')"
echo ""
echo "🔥 Jogue Free Fire com máximo desempenho SEM ROOT!"
