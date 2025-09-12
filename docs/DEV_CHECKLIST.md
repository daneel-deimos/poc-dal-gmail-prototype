### **DAL MVP Development Checklist**

Here is the development checklist for the DAL MVP, formatted as a markdown file for your repository. It follows the structure of your previous project plan and includes a **"Google Code Assist Integration"** section tailored to your request.

---

## 🚀 Phase 1: Project Setup and Environment Configuration

**Goal**: Establish the local and cloud infrastructure for the add-on.

### **Cloud Setup**
- [ ] **CP.1** Create a new **GCP Project** for the add-on.
  - [ ] Enable the Google Workspace API.
  - [ ] Enable the Gmail API.
  - [ ] Enable the Gemini API.
- [ ] **CP.2** Configure OAuth consent screen and credentials.

### **Local Environment**
- [ ] **CP.3** Install Node.js and **npm** (`v18.0.0+`).
- [ ] **CP.4** Install **clasp** globally (`npm install -g @google/clasp`).
- [ ] **CP.5** Authenticate **clasp** with your Google account (`clasp login`).
- [ ] **CP.6** Install the **Google Cloud Code extension** in VSCode.
- [ ] **CP.7** Authenticate the **Cloud Code extension** with your Google account.

### **Code Quality & Tooling**
- [ ] **QT.1** Initialize the project with a `package.json` file (`npm init -y`).
- [ ] **QT.2** Set up `commitlint` and `husky` to enforce conventional commit messages.
  - This can be automated by running a setup script.
- [ ] **QT.3** (Optional) Configure a code formatter like **Prettier** to maintain consistent code style.
- [ ] **QT.4** (Optional) Set up **ESLint** for static code analysis.

---

## 🚀 Phase 2: Add-on Development and Integration

**Goal**: Implement the core functionality and integrate the Gemini and Gmail APIs.

### **Google Apps Script & VSCode Integration**
- [ ] **D.1** Create a new Apps Script project for the add-on from VSCode.
  - `clasp create --title "DAL Gmail Add-on" --type GMAIL`
- [ ] **D.2** Clone the project to your local directory.
  - `clasp clone <your-script-id>`

### **Google Code Assist Integration**
- [ ] **D.3** Use Code Assist to generate the boilerplate `onHomepage` function for the add-on's UI.
- [ ] **D.4** Use Code Assist to write functions for making API calls to the **GmailApp service**.
- [ ] **D.5** Use Code Assist to generate the code for handling different card actions and UI elements (buttons, text inputs).

### **Core Functionality**
- [ ] **D.6** Define **OAuth scopes** in `appsscript.json` to include **Gmail** and **external request** access.
  - `https://www.googleapis.com/auth/gmail.labels`
  - `https://www.googleapis.com/auth/gmail.settings.filters`
  - `https://www.googleapis.com/auth/gmail.modify`
  - `https://www.googleapis.com/auth/script.external_request`
- [ ] **D.7** Implement the `onHomepage` function to display the initial chat UI using the **Card Service**.
- [ ] **D.8** Implement the **Gemini API integration** for **Planning Mode** (`/p` command).
  - [ ] Use `UrlFetchApp` to send requests to the Gemini API.
  - [ ] Store conversation history for the current session.
- [ ] **D.9** Implement **Gmail API integration** for **Execution Mode** (`/e` command).
  - [ ] Create and delete labels.
  - [ ] Create and delete filters.
  - [ ] Apply and remove labels from threads.
  - [ ] Archive and delete threads.
- [ ] **D.10** Implement logic for handling the dual-mode functionality and the default state.

---

## 🚀 Phase 3: Testing and Deployment

**Goal**: Test the add-on and prepare for deployment.

### **Testing**
- [ ] **T.1** Manually test the **Planning Mode** to verify the Gemini API is generating accurate plans based on user input.
- [ ] **T.2** Manually test the **Execution Mode** to ensure all **Gmail API** actions (labeling, filtering, etc.) are working as expected.
- [ ] **T.3** Use the Apps Script editor's debugger to troubleshoot any issues.

### **Deployment**
- [ ] **T.4** Push local changes to the Apps Script project using `clasp push`.
- [ ] **T.5** Create a test deployment to get an installable link for testing the add-on.
- [ ] **T.6** Configure the add-on for a formal review and publish it to the Google Workspace Marketplace.