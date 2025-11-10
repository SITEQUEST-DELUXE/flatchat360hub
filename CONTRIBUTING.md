# Contribution Guidelines for FlatChat360

Welcome to the FlatChat360 monorepo! To ensure the quality, consistency, and security of our platform, we ask all contributors to adhere to the following guidelines. These protocols are not suggestions; they are mandatory rules enforced by our CI/CD pipeline.

## 1. Styling Protocol: Semantic CSS Only

**Core Principle:** We maintain a strict separation between structure (HTML/JSX) and presentation (CSS). The use of utility-first CSS frameworks like Tailwind CSS is **explicitly forbidden** in this project.

### 1.1. No Utility Classes in Markup
Do not add utility classes for styling directly into your HTML or JSX files. This includes classes for margins, padding, flexbox, colors, or typography.

**Incorrect (Forbidden):**
```html
<div class="p-4 bg-white rounded-lg shadow-md flex items-center">
  <h2 class="text-xl font-bold text-gray-800">Card Title</h2>
</div>
```

### 1.2. Use the Central Styling Template
All styling must originate from the shared `@flatchat360/styling-template` package. This SASS-based package provides two core elements:
1.  **Design Tokens (`_tokens.scss`):** CSS variables for all colors, fonts, spacing, etc. Always use these variables instead of hard-coded values.
2.  **Semantic Classes (`_semantics.scss`):** Pre-defined, empty, semantic class names (e.g., `.card`, `.button-accent`, `.kanban-board`).

**Correct (Mandatory):**
1.  **HTML/JSX:** Apply the semantic class to your component.
    ```html
    <div class="card">
      <h2>Card Title</h2>
    </div>
    ```
2.  **Component-specific SCSS:** Create a new `.scss` file for your component and use the semantic class to apply styles using the design tokens.
    ```scss
    // In your-component.scss
    @use '@flatchat360/styling-template' as ft;

    .card {
      padding: var(--ft-spacing-4);
      background-color: var(--ft-color-background-default);
      border-radius: var(--ft-border-radius-medium);
      box-shadow: var(--ft-shadow-medium);
      // ... other styles
    }
    ```

Our CI/CD pipeline includes a script that will automatically fail any build attempting to merge code containing utility-class syntax.

## 2. Dependency Management: Zero-Trust Protocol

To protect our platform from security vulnerabilities and performance degradation, no new `npm` dependency can be added without following a strict 4-step validation process.

### The 4-Step Validation Process:

1.  **Step 1: Justify the Need**
    -   Before proposing a new dependency, confirm that the required functionality is not already available within our existing codebase or native browser/framework APIs.
    -   Open an issue detailing the problem and why this specific package is the best solution.

2.  **Step 2: Perform Due Diligence**
    -   **Security:** Check the package for known vulnerabilities (`npm audit`).
    -   **Maintenance:** Is the package actively maintained? Check its last publish date, open issues, and GitHub activity.
    -   **Performance & Size:** Analyze the bundle size impact (e.g., via `bundlephobia.com`) and any potential performance costs.

3.  **Step 3: Obtain Approval**
    -   Create a Pull Request to add the new dependency.
    -   In the PR description, link to the issue from Step 1 and provide a summary of your due diligence from Step 2.
    -   A designated 'lead developer' or a `CODEOWNER` for the relevant package must review and approve the PR.

4.  **Step 4: Register for Auditing**
    -   Once approved and merged, the package is automatically added to our dependency list for periodic, automated security and maintenance audits.

## 3. AVG/GDPR Compliance by Design

Privacy and data protection are not afterthoughts; they are core architectural principles of FlatChat360. Every feature must be built with compliance in mind from day one.

### Core Principles:

1.  **Data Minimization:**
    -   Only collect and store data that is **strictly necessary** for the functioning of a specific feature. If you don't need it, don't ask for it, and don't store it.

2.  **Purpose Limitation:**
    -   Data collected for one purpose (e.g., a repair request) cannot be used for another purpose (e.g., marketing) without explicit user consent.

3.  **Mandatory Security Reviews for PII:**
    -   Any Pull Request that modifies code handling Personally Identifiable Information (PII) requires a mandatory review from the `@security-lead` team.
    -   The `.github/CODEOWNERS` file automatically enforces this for critical areas, including:
        -   `packages/shared-types/`: The data structure definitions.
        -   `apps/firebase-backend/src/api/`: The API endpoints.
        -   `firestore.rules`: The database security rules.

By adhering to these guidelines, we build a platform that is not only functional and maintainable but also secure and trustworthy for our users.

## 4. Tone of Voice (Ref: 0.4.4)

To maintain brand consistency across our different applications, we adhere to specific "Tones of Voice" for all user-facing text. All content must be written in the appropriate tone for its target audience. The i18n keys are structured to reflect this.

### 4.1. Marketing Site (`marketing` keys)
- **Tone:** Wervend, Energiek, en Professioneel.
- **Goal:** To attract and convert new customers (property managers). The language should be confident, highlight benefits, and build trust.
- **Example:** "The Future of Property Management is Here."

### 4.2. Bewoners-app (`residentApp` keys)
- **Tone:** Vriendelijk, Behulpzaam, en Laagdrempelig.
- **Goal:** To provide a smooth and pleasant experience for residents. The language should be simple, clear, and welcoming.
- **Example:** "Welcome, Jan! Have an issue? Let us know, and we'll get right on it."

### 4.3. Beheerdersdashboard (`managerDashboard` keys)
- **Tone:** Functioneel, Direct, en Duidelijk.
- **Goal:** To enable efficient management. The language should be unambiguous, concise, and action-oriented. Avoid jargon where possible, but prioritize clarity and precision.
- **Example:** "Request Management", "Financial Overview".

## 5. Testbeleid (Ref: 0.5.2)

Om de stabiliteit en betrouwbaarheid van het platform te garanderen, is het verplicht om adequate tests te schrijven voor nieuwe features en bugfixes. De CI/CD-pijplijn bevat een `pnpm test` stap die alle tests in de monorepo uitvoert. Een pull request zal automatisch geblokkeerd worden als een of meerdere tests falen. Dit zorgt ervoor dat ongeteste of falende code de `main` branch nooit kan bereiken.
