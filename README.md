# Simulação Brute Force SMB — Laboratório (Simplificado)

**Curso:** Cibersegurança 2025 — Santander Brasil + DIO  
**Autor:** Gabriel Lima 
**Data:** 2025

## Aviso rápido
Apenas para fins educativos em ambiente controlado. Não ataque sistemas sem permissão.

## Estrutura do pacote
- `README.md` (este arquivo)
- `wordlists/common-passwords.txt` (wordlist simples)
- `wordlists/users.txt` (lista de usuários)
- `scripts/run_enum.sh` (script para enumeração)
- `scripts/run_medusa.sh` (script para brute-force com medusa)
- `configs/snort-smb.rule` (exemplo simples de regra)
- `configs/smb-restrictive.conf.example` (exemplo de configuração)
- `notes.md` (anotações rápidas)

## Como usar (rápido)
1. Tenha Kali (ou outra distro similar) e o Metasploitable na mesma rede isolada.
2. Copie a pasta para o Kali ou rode os comandos localmente.
3. Exemplo de execução:
   ```bash
   chmod +x scripts/*.sh
   ./scripts/run_enum.sh TARGET_IP
   ./scripts/run_medusa.sh TARGET_IP
   ```
4. Substitua `TARGET_IP` pelo IP da VM alvo.

## Recomendações básicas
- Use MFA em contas privilegiadas.
- Não exponha SMB à internet.
- Aplique políticas de bloqueio após várias tentativas falhas.
- Faça auditorias regulares com listas maiores (ex.: SecLists).

