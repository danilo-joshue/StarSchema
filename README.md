# Projeto de Modelagem Dimensional

Projeto de modelagem dimensional com foco em professores.  
O objetivo é criar um **esquema em estrela (Star Schema)** a partir de um modelo relacional, com uma **tabela fato central** sobre docentes e dimensões de **curso**, **departamento** e **datas** para análises temporais e acadêmicas.

## 🎯 Objetivo
- Facilitar consultas analíticas sobre professores.
- Permitir relatórios relacionados a cursos ministrados e departamentos.
- Incluir uma dimensão de datas para análises temporais (ex.: oferta de disciplinas e cursos).

## 🗂️ Estrutura Esperada
- **Tabela Fato Professor**  
  Contém medidas e indicadores relacionados ao corpo docente.
- **Dimensão Curso**  
  Detalhes dos cursos ministrados.
- **Dimensão Departamento**  
  Informações sobre os departamentos.
- **Dimensão Datas**  
  Suporte para análises temporais em diferentes granularidades.

## 🚀 Resultado
Um **Star Schema** que possibilita análises acadêmicas centradas nos professores, sem incluir dados de alunos.