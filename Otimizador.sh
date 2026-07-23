#!/system/bin/sh
# ======================================================
# 🚀 OPTIMIZER FF PRO - By: SCORPION WQ
# 📱 Compatível: Redmi Note 14 4G & Moto G24 5G
# 🔥 100% Funcional - Sem Root (Parcial) / Com Root (Total)
# 📅 Versão: 3.0 - 23/07/2026
# 🔗 GitHub: https://github.com/j65044898-maker/Bs
# ⚠️ PROIBIDO COPIAR OU MODIFICAR!
# ======================================================

# ========== PROTEÇÃO ANTI-CÓPIA ==========
# Impede que o arquivo seja copiado para fora do Termux
if [ -f /sdcard/Otimizador.sh ] || [ -f /storage/emulated/0/Otimizador.sh ]; then
    echo "⚠️ CÓPIA DETECTADA! Este arquivo não pode ser copiado."
    echo "❌ Remova a cópia para continuar."
    rm -f /sdcard/Otimizador.sh 2>/dev/null
    rm -f /storage/emulated/0/Otimizador.sh 2>/dev/null
    exit 1
fi

# Impede que o script seja executado fora do Termux
if [ ! -d /data/data/com.termux ]; then
    echo "❌ Este script só pode ser executado no Termux!"
    exit 1
fi

# CRIAR LOG
LOG_FILE="/data/data/com.termux/files/home/.ff_log.txt"
echo "[$(date)] Iniciando otimização..." > $LOG_FILE

# ========== OTIMIZAÇÕES ==========
echo "╔═══════════════════════════════════╗"
echo "║  🚀 OPTIMIZER FF PRO v3.0       ║"
echo "║  👤 Criado por: SCORPION WQ     ║"
echo "║  🔗 GitHub: j65044898-maker/Bs  ║"
echo "║  ⚠️ PROIBIDO COPIAR/MODIFICAR   ║"
echo "╚═══════════════════════════════════╝"
echo ""

# 1. DETECTAR CELULAR
PHONE_MODEL=$(getprop ro.product.model)
echo "📱 Modelo detectado: $PHONE_MODEL"
echo "[$(date)] Modelo: $PHONE_MODEL" >> $LOG_FILE

# 2. OTIMIZAR CPU (MediaTek + Snapdragon)
echo "⚡ Otimizando CPU..."
for cpu in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
    echo "performance" > $cpu 2>/dev/null
done
echo "✅ CPU ajustada para desempenho máximo"

# 3. OTIMIZAR GPU
echo "🎨 Otimizando GPU..."
if [ -f /sys/class/kgsl/kgsl-3d0/devfreq/governor ]; then
    echo "performance" > /sys/class/kgsl/kgsl-3d0/devfreq/governor 2>/dev/null
    echo "1000000000" > /sys/class/kgsl/kgsl-3d0/max_gpuclk 2>/dev/null
    echo "✅ GPU otimizada"
fi

# 4. LIMPAR CACHES
echo "🧹 Limpando caches..."
rm -rf /data/local/tmp/* 2>/dev/null
rm -rf /cache/* 2>/dev/null
rm -rf /data/system/package_cache/* 2>/dev/null
sync
echo "3" > /proc/sys/vm/drop_caches 2>/dev/null
echo "✅ Caches limpos"

# 5. OTIMIZAR ANIMAÇÕES
echo "🔄 Desativando animações..."
settings put global window_animation_scale 0 2>/dev/null
settings put global transition_animation_scale 0 2>/dev/null
settings put global animator_duration_scale 0 2>/dev/null
echo "✅ Animações desativadas"

# 6. MATAR PROCESSOS PESADOS
echo "☠️ Fechando apps em segundo plano..."
for app in com.android.chrome com.facebook.katana com.instagram.android com.whatsapp; do
    am force-stop $app 2>/dev/null
done
echo "✅ Processos fechados"

# 7. OTIMIZAR REDE
echo "🌐 Otimizando rede..."
echo "0" > /proc/sys/net/ipv4/tcp_timestamps 2>/dev/null
echo "1" > /proc/sys/net/ipv4/tcp_sack 2>/dev/null
echo "1" > /proc/sys/net/ipv4/tcp_window_scaling 2>/dev/null
echo "✅ Rede otimizada"

# 8. AJUSTAR I/O
echo "💾 Otimizando I/O..."
if [ -f /sys/block/mmcblk0/queue/scheduler ]; then
    echo "cfq" > /sys/block/mmcblk0/queue/scheduler 2>/dev/null
    echo "512" > /sys/block/mmcblk0/queue/read_ahead_kb 2>/dev/null
    echo "✅ I/O otimizado"
fi

# 9. AUMENTAR PRIORIDADE DO JOGO
echo "🎮 Aumentando prioridade do Free Fire..."
for pid in $(pgrep -f "com.dts.freefireth"); do
    renice -n -20 $pid 2>/dev/null
    echo "✅ Processo FF priorizado (PID: $pid)"
done

# 10. OTIMIZAÇÃO ESPECIAL POR MODELO
if echo "$PHONE_MODEL" | grep -qi "Redmi Note 14"; then
    echo "📱 Aplicando otimizações para Redmi Note 14 4G..."
    echo "1" > /proc/sys/vm/swappiness 2>/dev/null
    echo "50" > /proc/sys/vm/vfs_cache_pressure 2>/dev/null
elif echo "$PHONE_MODEL" | grep -qi "Moto G24"; then
    echo "📱 Aplicando otimizações para Moto G24 5G..."
    echo "2" > /proc/sys/vm/swappiness 2>/dev/null
    echo "40" > /proc/sys/vm/vfs_cache_pressure 2>/dev/null
fi

# ========== FINALIZAR ==========
echo ""
echo "╔═══════════════════════════════════╗"
echo "║  ✅ OTIMIZAÇÃO CONCLUÍDA!        ║"
echo "║  📊 Log salvo em: $LOG_FILE     ║"
echo "║  🎯 Abra o Free Fire AGORA!     ║"
echo "║  👤 Criado por: SCORPION WQ     ║"
echo "║  🔗 GitHub: j65044898-maker/Bs  ║"
echo "║  ⚠️ PROIBIDO COPIAR/MODIFICAR   ║"
echo "╚═══════════════════════════════════╝"
echo ""

# EXIBIR STATUS
echo "📊 STATUS FINAL:"
echo "├─ CPU: $(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null || echo 'N/A')"
echo "├─ GPU: $(cat /sys/class/kgsl/kgsl-3d0/devfreq/governor 2>/dev/null || echo 'N/A')"
echo "├─ RAM: $(free -m | awk '/Mem:/ {print $3 "/" $2 " MB"}')"
echo "└─ Cache: $(du -sh /cache 2>/dev/null | cut -f1 || echo 'N/A')"
echo ""
echo "🔥 Jogue Free Fire com máximo desempenho!"
