#!/system/bin/sh
# ======================================================
# 📦 INSTALADOR OPTIMIZER FF PRO - SEM ROOT
# 👤 Criado por: SCORPION WQ
# 🔗 GitHub: https://github.com/j65044898-maker/Bs
# ======================================================

clear
echo "╔═══════════════════════════════════╗"
echo "║  📦 INSTALANDO OPTIMIZER FF PRO  ║"
echo "║  👤 SCORPION WQ - SEM ROOT      ║"
echo "╚═══════════════════════════════════╝"
echo ""

# VERIFICAR TERMUX
if [ ! -d /data/data/com.termux ]; then
    echo "❌ Termux não encontrado!"
    exit 1
fi

# BAIXAR SCRIPT
echo "📥 Baixando script do GitHub..."
curl -L -o /data/data/com.termux/files/home/Otimizador.sh https://raw.githubusercontent.com/j65044898-maker/Bs/main/Otimizador.sh

if [ $? -ne 0 ]; then
    echo "❌ Falha no download. Verifique sua internet."
    echo "📌 Baixe manualmente e coloque na pasta do Termux"
    exit 1
fi

# PERMISSÕES
chmod 755 /data/data/com.termux/files/home/Otimizador.sh

# CRIAR ALIAS
echo "📝 Criando atalhos..."
grep -q "alias ff=" /data/data/com.termux/files/home/.bashrc || echo "alias ff='bash /data/data/com.termux/files/home/Otimizador.sh'" >> /data/data/com.termux/files/home/.bashrc
grep -q "alias otimizar=" /data/data/com.termux/files/home/.bashrc || echo "alias otimizar='bash /data/data/com.termux/files/home/Otimizador.sh'" >> /data/data/com.termux/files/home/.bashrc

echo "✅ Instalação concluída!"
echo ""
echo "📌 Como usar:"
echo "  1️⃣ Digite: ff"
echo "  2️⃣ Ou: otimizar"
echo "  3️⃣ Ou: bash Otimizador.sh"
echo ""
echo "⚠️ NÃO PRECISA DE ROOT!"
echo "👤 Criado por: SCORPION WQ"
echo "🔗 GitHub: https://github.com/j65044898-maker/Bs"
