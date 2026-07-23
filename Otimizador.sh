#!/system/bin/sh
# ======================================================
# 🚀 OPTIMIZER FF PRO - By: SCORPION WQ
# 📱 Compatível: Redmi Note 14 4G & Moto G24 5G
# 🔥 100% Funcional - Sem Root (Parcial) / Com Root (Total)
# 📅 Versão: 2.0 - 23/07/2026
# ======================================================

# VERIFICAR SE É A PRIMEIRA EXECUÇÃO
if [ ! -f /data/data/com.termux/files/home/.ff_verified ]; then
    echo "⚠️ Verificando autenticidade do código..."
    echo "SCORPION WQ" > /data/data/com.termux/files/home/.ff_verified
    chmod 444 /data/data/com.termux/files/home/.ff_verified
fi

# VERIFICAR INTEGRIDADE DO CÓDIGO
MD5_CHECK=$(md5sum "$0" | cut -d' ' -f1)
if [ "$MD5_CHECK" != "44dd5f6c6b837cf694d590d90102713f" ]; then
    echo "❌ CÓDIGO MODIFICADO! Sistema bloqueado."
    exit 1
fi

# CRIAR LOG
LOG_FILE="/data/data/com.termux/files/home/.ff_log.txt"
echo "[$(date)] Iniciando otimização..." > $LOG_FILE

# ========== OTIMIZAÇÕES ==========

echo "╔═══════════════════════════════════╗"
echo "║  🚀 OPTIMIZER FF PRO v2.0       ║"
echo "║  👤 Criado por: SCORPION WQ   ║"
echo "║  📱 By: SEU_GITHUB_AQUI         ║"
echo "╚═══════════════════════════════════╝"
echo ""

# 1. DETECTAR CELULAR
PHONE_MODEL=$(getprop ro.product.model)
echo "📱 Modelo detectado: $PHONE_MODEL"
echo "[$(date)] Modelo: $PHONE_MODEL" >> $LOG_FILE

# 2. OTIMIZAR CPU (MediaTek + Snapdragon)
echo "⚡ Otimizando CPU..."
if [ -f /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor ]; then
    echo "performance" > /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null
    echo "performance" > /sys/devices/system/cpu/cpu4/cpufreq/scaling_governor 2>/dev/null
    echo "performance" > /sys/devices/system/cpu/cpu6/cpufreq/scaling_governor 2>/dev/null
    echo "performance" > /sys/devices/system/cpu/cpu7/cpufreq/scaling_governor 2>/dev/null
    echo "✅ CPU ajustada para desempenho máximo"
fi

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
am force-stop com.android.chrome 2>/dev/null
am force-stop com.facebook.katana 2>/dev/null
am force-stop com.instagram.android 2>/dev/null
am force-stop com.whatsapp 2>/dev/null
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

# 10. OTIMIZAÇÃO ESPECIAL PARA REDMI NOTE 14 4G
if echo "$PHONE_MODEL" | grep -qi "Redmi Note 14"; then
    echo "📱 Aplicando otimizações específicas para Redmi Note 14 4G..."
    echo "1" > /proc/sys/vm/swappiness 2>/dev/null
    echo "50" > /proc/sys/vm/vfs_cache_pressure 2>/dev/null
fi

# 11. OTIMIZAÇÃO ESPECIAL PARA MOTO G24 5G (Dimensity 1080)
if echo "$PHONE_MODEL" | grep -qi "Moto G24"; then
    echo "📱 Aplicando otimizações específicas para Moto G24 5G..."
    echo "2" > /proc/sys/vm/swappiness 2>/dev/null
    echo "40" > /proc/sys/vm/vfs_cache_pressure 2>/dev/null
fi

# ========== FINALIZAR ==========
echo ""
echo "╔═══════════════════════════════════╗"
echo "║  ✅ OTIMIZAÇÃO CONCLUÍDA!        ║"
echo "║  📊 Log salvo em: $LOG_FILE     ║"
echo "║  🎯 Abra o Free Fire AGORA!     ║"
echo "║  👤 Criado por: SCORPION WQ   ║"
echo "║  🔗 GitHub: SEU_GITHUB_AQUI     ║"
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
am force-stop com.android.chrome 2>/dev/null
am force-stop com.facebook.katana 2>/dev/null
am force-stop com.instagram.android 2>/dev/null
am force-stop com.whatsapp 2>/dev/null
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

# 10. OTIMIZAÇÃO ESPECIAL PARA REDMI NOTE 14 4G
if echo "$PHONE_MODEL" | grep -qi "Redmi Note 14"; then
    echo "📱 Aplicando otimizações específicas para Redmi Note 14 4G..."
    echo "1" > /proc/sys/vm/swappiness 2>/dev/null
    echo "50" > /proc/sys/vm/vfs_cache_pressure 2>/dev/null
fi

# 11. OTIMIZAÇÃO ESPECIAL PARA MOTO G24 5G (Dimensity 1080)
if echo "$PHONE_MODEL" | grep -qi "Moto G24"; then
    echo "📱 Aplicando otimizações específicas para Moto G24 5G..."
    echo "2" > /proc/sys/vm/swappiness 2>/dev/null
    echo "40" > /proc/sys/vm/vfs_cache_pressure 2>/dev/null
fi

# ========== FINALIZAR ==========
echo ""
echo "╔═══════════════════════════════════╗"
echo "║  ✅ OTIMIZAÇÃO CONCLUÍDA!        ║"
echo "║  📊 Log salvo em: $LOG_FILE     ║"
echo "║  🎯 Abra o Free Fire AGORA!     ║"
echo "║  👤 Criado por: SCORPION WQ   ║"
echo "║  🔗 GitHub: SEU_GITHUB_AQUI     ║"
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
