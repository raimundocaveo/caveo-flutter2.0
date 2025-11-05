#!/bin/bash

# Script para migrar Navigator para GoRouter em todo o projeto
# Este script faz substituições automatizadas em todos os arquivos .dart

echo "🚀 Iniciando migração de Navigator para GoRouter..."
echo ""

# Contador de arquivos modificados
count=0

# Encontrar todos os arquivos com Navigator.pushNamed
files=$(grep -rl "Navigator\." lib/features --include="*.dart" 2>/dev/null)

for file in $files; do
  # Pular arquivos já migrados ou que não precisam
  if grep -q "import 'package:go_router/go_router.dart';" "$file" 2>/dev/null; then
    echo "⏭️  Pulando $file (já tem go_router)"
    continue
  fi
  
  echo "📝 Processando: $file"
  
  # Backup do arquivo
  cp "$file" "$file.bak"
  
  # 1. Adicionar import do go_router se tiver Navigator
  if grep -q "Navigator\." "$file"; then
    # Adicionar go_router após flutter/material.dart
    sed -i '' "/import 'package:flutter\/material.dart';/a\\
import 'package:go_router\/go_router.dart';
" "$file"
  fi
  
  # 2. Substituir Navigator.pushNamed por context.push
  sed -i '' 's/Navigator\.pushNamed(context, \([^,)]*\))/context.push(\1)/g' "$file"
  
  # 3. Substituir Navigator.pushNamed com arguments por context.push com extra
  sed -i '' 's/Navigator\.pushNamed(context, \([^,]*\), arguments: \([^)]*\))/context.push(\1, extra: \2)/g' "$file"
  
  # 4. Substituir Navigator.pushReplacementNamed por context.pushReplacement
  sed -i '' 's/Navigator\.pushReplacementNamed(context, \([^)]*\))/context.pushReplacement(\1)/g' "$file"
  
  # 5. Substituir Navigator.pushNamedAndRemoveUntil por context.go
  sed -i '' 's/Navigator\.pushNamedAndRemoveUntil(context, \([^,]*\), ([^)]*) => false)/context.go(\1)/g' "$file"
  
  # 6. Substituir Navigator.pop por context.pop
  sed -i '' 's/Navigator\.pop(context)/context.pop()/g' "$file"
  sed -i '' 's/Navigator\.pop(context, \([^)]*\))/context.pop(\1)/g' "$file"
  
  # 7. Substituir await Navigator.push por await context.push
  sed -i '' 's/await Navigator\.push/await context.push/g' "$file"
  
  ((count++))
  echo "✅ Migrado: $file"
done

echo ""
echo "🎉 Migração concluída!"
echo "📊 Total de arquivos processados: $count"
echo ""
echo "⚠️  IMPORTANTE:"
echo "1. Revise os arquivos migrados manualmente"
echo "2. Verifique se há erros de compilação"
echo "3. Teste a navegação"
echo "4. Arquivos de backup foram criados com extensão .bak"
echo ""
echo "Para restaurar backups:"
echo "  find lib/features -name '*.bak' -exec bash -c 'mv \"\$0\" \"\${0%.bak}\"' {} \;"

