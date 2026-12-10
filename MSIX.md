# QuickShots MSIX / Microsoft Store

The application is a WPF desktop app. The `Packaging/QuickShots.Package.wapproj` project wraps the existing .NET 8 executable in an MSIX package; the normal EXE, ZIP and Inno Setup release path remains separate.

## Automated build

The **MSIX** GitHub Actions workflow runs on pushes, pull requests, and manual dispatch. It restores the self-contained `win-x64` app, produces an `.msixupload` package, verifies the output, and keeps it as a 14-day Actions artifact.

Push and pull-request builds use a deliberately temporary CI identity (`org.zajacluka1.QuickShots.CI`, publisher `CN=GitHub Actions CI`). That artifact is for packaging validation only. It is not a distributable package and must not be submitted to Partner Center.

## Create a Store-submission candidate

1. Create a Windows developer account in Partner Center and reserve the product name.
2. Open the app's package identity page in Partner Center and copy the exact **Package/Identity Name**, **Publisher**, and **Publisher display name**. Do not infer or invent these values.
3. In GitHub, open **Actions → MSIX → Run workflow** and enter all three values in the workflow inputs. Leave all three empty only when you want the CI-only validation identity.
4. Download the `quickshots-store-candidate-...` artifact and upload its `.msixupload` file to the matching Partner Center app submission.

The workflow intentionally sets `AppxPackageSigningEnabled=false` and uses the packaging project's CI upload mode. Microsoft signs MSIX packages during Store certification; a private sideloading certificate is not needed for this Store-upload path. The CI identity is not interchangeable with the Partner Center identity.

## Local build

On Windows with Visual Studio's **MSIX Packaging Tools** component and the .NET 8 SDK installed:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\check.ps1 -Checks self-test
msbuild Packaging\QuickShots.Package.wapproj /m /restore /p:Platform=x64 /p:Configuration=Release /p:UapAppxPackageBuildMode=CI /p:AppxBundle=Never /p:AppxPackageSigningEnabled=false /p:GenerateAppInstallerFile=false
```

The generated package files are written to `Packaging/AppPackages`. The app's package manifest and product-specific logos are generated/configured by the packaging workflow and icon builder. For direct sideload distribution, use a separate signing certificate and a separately configured sideload workflow; this Store workflow does not sign packages for direct distribution.
