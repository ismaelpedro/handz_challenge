# Handz Design System (HDS)

Este projeto apresenta a fundação do **Handz Design System (HDS)**, uma biblioteca de componentes e tokens desenvolvida em Flutter com foco em escalabilidade multimarcas e acessibilidade nativa. A estrutura foi pensada para servir múltiplos produtos de forma independente, seguindo princípios de governança e desacoplamento de código.

## 🏛️ Decisões de Arquitetura

### Micro Frontend (Package Isolado)
O Design System foi extraído para um pacote independente (`packages/handz_ds`). Isso permite que a biblioteca seja versionada e distribuída separadamente, garantindo que mudanças globais de UI não quebrem a lógica de negócio dos aplicativos que a consomem.

### MVC no Host App
A aplicação de exemplo segue o padrão **MVC (Model-View-Controller)** utilizando `ChangeNotifier` e `ValueNotifier`. Essa escolha visa manter a stack leve e nativa, facilitando a manutenção por diferentes squads sem a obrigatoriedade de geradores de código complexos ou bibliotecas de terceiros pesadas.

### Acessibilidade como DNA
Diferente de abordagens tradicionais, aqui a acessibilidade não é responsabilidade da View. O **HDS** incorpora `Semantics` diretamente nos componentes. O `DSButton` gerencia seus anúncios de estado (loading/disabled) e o `DSTextField` (que herda de `FormField`) agrupa rótulos e erros de validação automaticamente para leitores de tela.

## 🎨 Gerenciamento de Marcas e Temas

Utilizamos o `ThemeExtension` do Flutter para centralizar as decisões visuais. Isso permite que o sistema suporte N marcas sem a necessidade de condicionais (`if/else`) dentro dos componentes.

- **Tokens Concretos**: Definições brutas de cores e escalas em `src/tokens/`.
- **Tokens Semânticos**: Mapeamento de decisões de design (ex: `primary`, `onSurface`) que mudam conforme a marca ativa.

## 🚀 Como Executar

O projeto está configurado para facilitar a alternância entre contextos via VS Code.

### VS Code (Launch Configs)
No menu **Run and Debug**, selecione:
1.  **DS - Playground**: Catálogo interativo de componentes em `packages/handz_ds/example`.
2.  **Theme A**: App de login com a identidade visual da **Brand A**.
3.  **Theme B**: App de login com a identidade visual da **Brand B**.

### Terminal
```bash
# Rodar Playground
flutter run packages/handz_ds/example/lib/main.dart

# Rodar Testes (DS + App)
flutter test && cd packages/handz_ds && flutter test
```

## 📝 Pergunta Obrigatória: "Se tivesse mais tempo?"

Se este Design System fosse evoluir para um cenário de produção em larga escala, as seguintes frentes seriam priorizadas:

### 1. Snapshot Testing (Golden Tests) Automatizado
Em sistemas multimarcas, uma alteração em um token de cor ou raio de borda pode causar efeitos colaterais inesperados em dezenas de componentes. Implementar Golden Tests com suporte a diferentes resoluções e densidades de pixels seria o primeiro passo para garantir que o "core" do sistema seja resiliente a mudanças.

### 2. Automação de Tokens (Style Dictionary)
Para garantir que o Design System seja a **única fonte de verdade**, eu implementaria um pipeline de CI/CD que consome um JSON exportado pelo Figma (via Figma Tokens ou Style Dictionary). Isso eliminaria o erro humano na transição do design para o código, transformando tokens diretamente em classes Dart.

### 3. Modularização por Complexidade (Atomic Design)
Atualmente, o projeto foca em átomos (botões, inputs). Com mais tempo, estruturaria a biblioteca em moléculas e organismos, permitindo que squads montassem fluxos inteiros (como um stepper de checkout ou um card de produto complexo) apenas combinando peças pré-validadas do HDS.

### 4. Haptic Feedback e Sound Design
Para elevar a experiência mobile, adicionaria camadas sensoriais. Sucesso em uma ação, erros de validação ou o fim de um carregamento teriam respostas táteis (vibrações) e sonoras específicas, todas configuradas via tokens de interação no tema.
