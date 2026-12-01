# Terraform Installation on Windows 10 (with VS Code)

This guide walks you through installing Terraform on a local Windows 10 machine and running your first configuration from VS Code.

## Objective

- Install Terraform on Windows 10
- Set up VS Code for Terraform
- Run your first Terraform configuration
- (Optional) Install the AWS CLI so you can use Terraform with AWS later

## Prerequisites

| Requirement | Details |
| --- | --- |
| Operating system | Windows 10, 64-bit |
| Access | Administrator rights on your PC |
| Internet | Needed to download tools and providers |
| Terminal | PowerShell (comes with Windows 10) |

---

## Step 1: Install Terraform

Choose **one** method. Method A is the most beginner-friendly to understand; Method B is faster.

### Method A: Manual install (recommended for learning)

1. Go to the official download page: https://developer.hashicorp.com/terraform/install
2. Under **Windows**, download the **AMD64** (64-bit) ZIP file.
3. Create a folder for Terraform, for example:

   ```
   C:\terraform
   ```

4. Extract the ZIP and copy `terraform.exe` into `C:\terraform`.
5. Add that folder to your system PATH:
   1. Press the **Windows key**, type **Environment Variables**, and open **Edit the system environment variables**.
   2. Click **Environment Variables**.
   3. Under **System variables**, select **Path** and click **Edit**.
   4. Click **New**, type `C:\terraform`, then click **OK** on all windows.

### Method B: Install using a package manager

If you have **winget** (built into recent Windows 10 versions), open PowerShell and run:

```powershell
winget install Hashicorp.Terraform
```

Or, if you use **Chocolatey** (run PowerShell as Administrator):

```powershell
choco install terraform
```

---

## Step 2: Verify the Installation

**Close all open terminals and open a new PowerShell window** (this is required so the new PATH is loaded). Then run:

```powershell
terraform -version
```

Expected output (your version number will differ):

```
Terraform v1.x.x
on windows_amd64
```

> 📸 *Add a screenshot of this output in the `screenshots` folder and link it here:*
> `![Terraform version](../screenshots/terraform-version.png)`

---

## Step 3: Install VS Code and the Terraform Extension

1. Download and install VS Code: https://code.visualstudio.com/
2. Open VS Code.
3. Click the **Extensions** icon in the left sidebar (or press `Ctrl + Shift + X`).
4. Search for **HashiCorp Terraform** (publisher: HashiCorp) and click **Install**.

This gives you syntax highlighting, auto-completion, and formatting for `.tf` files.

---

## Step 4: Set Up Your Project Folder in VS Code

1. Create a folder for your practical, for example:

   ```powershell
   mkdir C:\terraform-projects\first-practical
   ```

2. In VS Code, go to **File → Open Folder** and select that folder.
3. Open the built-in terminal: **Terminal → New Terminal** (or press `` Ctrl + ` ``).
4. Make sure the terminal is **PowerShell**. You can switch using the dropdown arrow next to the **+** icon in the terminal panel.

---

## Step 5: Run Your First Terraform Configuration

This example does **not** need an AWS account. It creates a simple text file on your computer to prove that Terraform works.

1. In VS Code, create a new file named `main.tf` and paste this:

   ```hcl
   terraform {
     required_providers {
       local = {
         source = "hashicorp/local"
       }
     }
   }

   resource "local_file" "hello" {
     content  = "Hello from Terraform on Windows 10!"
     filename = "${path.module}/hello.txt"
   }
   ```

2. Run the following commands one by one in the VS Code terminal.

### Initialize

Downloads the provider plugins and prepares the folder.

```powershell
terraform init
```

### Format and validate

Cleans up formatting and checks for syntax errors.

```powershell
terraform fmt
terraform validate
```

Expected: `Success! The configuration is valid.`

### Plan

Shows what Terraform *will* create without changing anything.

```powershell
terraform plan
```

### Apply

Creates the resource. Type `yes` when asked.

```powershell
terraform apply
```

After it finishes, you should see a new file `hello.txt` in your project folder.

### Destroy

Removes everything Terraform created. Type `yes` when asked.

```powershell
terraform destroy
```

> 📸 *Add screenshots of `init`, `plan`, and `apply` output to the `screenshots` folder.*

---

## Step 6 (Optional): Install AWS CLI for Later Practicals

You will need this when you start provisioning AWS resources.

1. Download the Windows installer (MSI) from: https://aws.amazon.com/cli/
2. Run the installer and follow the prompts.
3. Open a **new** PowerShell window and verify:

   ```powershell
   aws --version
   ```

4. Configure your credentials:

   ```powershell
   aws configure
   ```

   Enter your **Access Key ID**, **Secret Access Key**, default region (e.g. `ap-south-1`), and output format (`json`).

5. Confirm it works:

   ```powershell
   aws sts get-caller-identity
   ```

> ⚠️ **Security warning:** Never commit AWS keys, `.pem` files, `terraform.tfstate`, or the `.terraform/` folder to GitHub. Make sure your `.gitignore` includes:
>
> ```
> .terraform/
> *.tfstate
> *.tfstate.*
> *.pem
> terraform.tfvars
> ```

---

## Troubleshooting

| Problem | Fix |
| --- | --- |
| `terraform : The term 'terraform' is not recognized` | The PATH is not set or the terminal is old. Re-check Step 1, then **close and reopen** PowerShell or VS Code. |
| `terraform -version` works in PowerShell but not in VS Code | Fully close and reopen VS Code so it reloads the PATH. |
| `terraform.exe` opens and closes instantly | Don't double-click it. Run it from a terminal. |
| `Error: Failed to query available provider packages` | Check your internet connection or any proxy/VPN, then run `terraform init` again. |
| VS Code shows no syntax highlighting for `.tf` files | Install the **HashiCorp Terraform** extension and make sure the file ends with `.tf`. |
| `winget` is not recognized | Update **App Installer** from the Microsoft Store, or use Method A. |
| PowerShell blocks scripts (execution policy error) | Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` in PowerShell, then retry. |
| `aws` is not recognized | Reopen the terminal after installing the AWS CLI. |
| `Error: No valid credential sources found` | Run `aws configure` again and check your keys. |

---

## Key Learnings

- Terraform is a single executable (`terraform.exe`) that must be on your PATH.
- The core workflow is **init → plan → apply → destroy**.
- `terraform plan` is a safe preview; always read it before applying.
- Terraform tracks what it created in a **state file**, which should never be pushed to GitHub.
- Always reopen your terminal after changing environment variables.

---

## Next Step

Move on to the next practical: [Terraform fundamentals](../02-terraform-fundamentals/)