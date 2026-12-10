# QuickShots — Microsoft Store submission pack

**Listing locale:** English (United States), en-US  
**Release stage:** First public Store submission  
**Current package version:** 1.0.0.0  
**Package target:** Windows Desktop, x64

This is a Partner Center copy guide. Copy only the field values and certification notes, not the Markdown headings.

## 1. Package identity card

| Partner Center field | Verified value |
|---|---|
| Product name | QuickShots |
| Store product ID | 9NTQ4DWF0QM8 |
| Package identity name | MMCCC.QuickShots |
| Publisher subject | CN=15FCDDB2-D9F0-4A2B-A7CB-B259BE3B01A0 |
| Publisher display name | MMCCC |
| Current package version | 1.0.0.0 |
| Package language | en-US |
| Device family | Windows.Desktop |
| Architecture | x64 |
| Minimum OS | 10.0.19041.0 (Windows 10 version 2004) |
| Maximum tested OS in manifest | 10.0.26100.0 |

The identity values come from the current Store identity script and Package.appxmanifest. Verify that Partner Center's Product identity page matches before creating the submission.

## 2. Properties

### Category

- Main category: Photo + video
- Subcategory: None
- Optional secondary category: Productivity
- Game: No

### Privacy policy and contact details

A privacy policy is required for this Desktop Bridge package. Use the complete policy text in PRIVACY-POLICY.md. Because the repository is private, do not paste a private GitHub link into a public Store field. Partner Center allows the policy text to be entered directly; otherwise, publish it on a public website first.

For questions about personal information, describe the distinction accurately: QuickShots can access the screen region, window, main screen or image the user chooses, and that material may contain personal information. The app processes those images locally. It does not collect or transmit screenshots to a developer-operated service. Answer Yes if Partner Center asks whether the application can access/process user content that may include personal information; answer No if it asks whether the developer collects or receives that content.

**Website:** Leave blank until a public QuickShots product site exists.

**Support contact:** This field is optional for a non-Xbox Windows app but recommended. If available, enter a monitored support email address or public support URL. Do not submit a placeholder. Microsoft does not provide app-specific support to customers.

### Product declarations

| Partner Center declaration | Recommended response |
|---|---|
| Purchases outside Microsoft Store commerce | Yes / checked | QuickShots has no purchases and does not use Microsoft Store commerce; Microsoft instructs apps that do not use Microsoft Commerce to check this declaration. |
| Tested against accessibility guidelines | No for this release. Full screen-reader, high-contrast, Magnifier and assistive-technology validation has not been completed. |
| Pen and ink support | No. No dedicated Windows Ink workflow is advertised. |
| Generative AI | No. |
| Game declarations | Not applicable. |

Keep both default-on declarations checked: customers can install to alternate or removable drives, and Windows can include app data in automatic OneDrive backups. These are Partner Center defaults; uncheck them only if you deliberately want to restrict those behaviors.

### System requirements

- Windows Desktop, x64.
- Minimum OS version 10.0.19041.0.
- No special external hardware, camera, microphone, GPU or DirectX requirement is declared.
- Leave additional hardware requirements blank.

The project targets Windows 10 build 19041. The README notes manual testing on Windows 11; it does not claim complete manual verification of every supported Windows 10 and mixed-DPI setup.

## 3. Store listing — en-US

### Product name

> QuickShots

### Short description

Recommended copy, within the short-description display target:

> Set a 3, 5 or 10-second capture delay, frame the moment, and turn the result into a locally saved, annotated PNG.

### Description

Required plain text. Do not insert HTML, Markdown formatting or URLs.

QuickShots is made for screenshots that are hard to catch at the right moment. Set a short countdown, switch to the menu or window you need, and let QuickShots open the capture overlay when the delay ends.

Choose Off for an immediate capture or use a 3-, 5- or 10-second delay. Capture a selected region, a window or the full main screen. The finished image opens in an editor where you can add arrows, boxes and text, blur a detail, crop the frame, and undo or redo changes.

A successful capture is saved to your screenshot folder as a PNG. A small, non-intrusive preview lets you open the result without losing your place. Recent screenshots remain available from the home screen, and the system-tray workflow keeps the capture shortcut ready while the main window is out of the way.

QuickShots is a local Windows tool: it does not need an account or a remote capture service. The countdown is simply a way to prepare the screen before capture. Your screenshots and edits stay on your PC unless you decide to copy or share them with another application.

Use QuickShots for menus, tooltips, timed demonstrations, repeatable support steps and screen content that disappears before an immediate capture would be ready.

### Product features

Add each as a separate feature. Keep each below 200 characters.

1. Choose Off, 3, 5 or 10 seconds before capture.
2. Prepare transient menus and on-screen states during the countdown.
3. Capture a region, a window, or the entire main display.
4. Annotate the result with arrows, boxes and editable text.
5. Blur or crop an image, with Undo and Redo for revisions.
6. Save PNG captures locally and revisit them from Recent screenshots.

### What's new in this version

Leave blank for the initial submission. Use this field for customer-facing release notes on later updates.

### Keywords

Use up to seven unique relevant terms or phrases:

> timed screenshot, screenshot countdown, delayed screen capture, menu capture, screen recording alternative, image annotation, Windows screenshot

Do not use competitor titles or pricing claims.

### Supplemental fields

| Field | Value |
|---|---|
| Short title | Leave blank; this is not an Xbox listing. |
| Sort title | Leave blank unless you need an alternate spelling for search. |
| Voice title | Leave blank; no Xbox listing. |
| Additional system requirements | Leave blank. |
| Additional license terms | Leave blank; the package includes MIT and third-party notices. |

**Copyright and trademark text:**

> Copyright © 2026 SnipCanvas contributors. QuickShots source code and original artwork are licensed under the MIT License.

The publisher display name shown in the package identity is MMCCC.

### Desktop screenshots

Upload four current screenshots from the actual QuickShots release build. One desktop screenshot is required and four are recommended. Use PNG files at least 1366 × 768 pixels and below 50 MB each. Partner Center allows up to 10 desktop screenshots.

Suggested sequence:

1. **QuickShots delay control** — Show the Off, 3-second, 5-second and 10-second capture-delay choices.
2. **Countdown before capture** — Show the capture flow preparing to catch a menu or transient window state.
3. **Captured image in the editor** — Show the resulting screenshot with an arrow, box and text annotation.
4. **Tray workflow and recent captures** — Show how QuickShots remains available from the tray and keeps previous captures accessible.

Use synthetic menu and sample-window content rather than private desktop information. Screenshots must show the current app. Avoid promotional banners and keep essential controls in the upper two-thirds.

### Store logo images

Run assets/build-icons.ps1 on Windows before packaging. The script creates the MSIX image files in Packaging/Images:

- StoreLogo.png
- Square150x150Logo.png
- Square44x44Logo.png

If optional logo uploads are requested in the listing UI, use current QuickShots artwork at the portal's required dimensions. Do not relabel an image with a different pixel size.

A trailer is optional. Do not include stock footage or a mock-up in place of actual app footage.

## 4. Submission options

### Publishing behavior

For a first submission, recommended: **Don't publish this submission until I select Publish now**. This gives you control over the public release after certification. Once Microsoft returns a successful certification result and the listing preview is checked, use Publish now when ready.

Choose automatic publication only if the app should become available immediately after it passes certification and any scheduling settings are correct. To schedule publication, choose Start publishing this submission on and set a date and time at least 24 hours in the future; certification or publishing delays can push actual availability later.

### Notes for certification

Paste into the Notes for certification field:

Hello certification team,

Thank you for reviewing QuickShots. This is a Windows screenshot utility whose distinguishing workflow is a configurable capture countdown. No account, password, cloud service or network endpoint is needed to test the application.

Suggested test path:

1. Start QuickShots from the Start menu and open Settings.
2. Find the capture-delay setting. Select 3 seconds, return to Home, and start an area capture. The delay gives the tester time to prepare a menu or window before the selection overlay appears.
3. Repeat with 5 or 10 seconds if useful. Select Off to return to immediate capture.
4. Complete a capture and open the preview. The image is saved as a PNG in the configured local folder.
5. In the editor, add an Arrow, Box or Text annotation. Try Crop or Blur and use Undo/Redo.
6. Verify Copy or Save. These actions operate on the image locally; there is no automatic upload or message sending.

The app can also capture a window or the full main screen. If the Print Screen shortcut conflicts with a Windows or third-party utility on the test machine, use the capture controls in the app or change the shortcut in Settings.

Sharing options are optional and require the tester to choose a Windows or third-party destination. Please use only synthetic test content and do not send a message.

Package details: x64 Windows Desktop, minimum OS version 10.0.19041.0. No account, login, subscription or remote service is required.

Thank you.

### Restricted capability justification

Only runFullTrust is declared as a restricted capability in the current package manifest. If Partner Center asks for an explanation, paste:

QuickShots is a WPF desktop application packaged through the MSIX Desktop Bridge and launched with EntryPoint=Windows.FullTrustApplication. The package declares runFullTrust because the packaged application is a full-trust Win32 desktop process; this capability is required by that packaging model.

QuickShots uses the capability to run its ordinary desktop UI and the documented capture workflow under the signed-in user's standard account. Its functions include registering the user-configured global Print Screen shortcut, displaying a countdown and capture overlay, enumerating visible windows when the user selects Window capture, using Windows Graphics Capture for that selected window, showing a system-tray icon, accessing the clipboard when the user chooses Copy or the configured automatic-copy behavior places an image there, and saving PNG files to the chosen local folder.

The countdown does not observe or record keyboard input. QuickShots does not request administrator elevation, install drivers or services, monitor the desktop in the background, or transmit screenshots to a developer-operated server. The user explicitly starts each capture and controls any later sharing.

No other restricted capability appears in the current manifest.

### Who receives submission notifications

The Partner Center account owner is notified automatically. Add Developer or Manager members who need to receive certification and publishing updates for QuickShots.

## 5. Pre-submit verification

- [ ] Verify the QuickShots reserved name and package identity against Product identity in Partner Center.
- [ ] Run assets/build-icons.ps1 on Windows before building, so Packaging/Images contains the manifest logo files.
- [ ] Upload the latest successful QuickShots .msixupload artifact.
- [ ] Confirm x64 architecture, Windows.Desktop target and package version.
- [ ] Add four current desktop PNG screenshots with captions.
- [ ] Enter the privacy policy in PRIVACY-POLICY.md directly, or publish it at a public URL.
- [ ] Consider adding a real, monitored support email or public support URL (recommended, but optional for a non-Xbox Windows app).
- [ ] Complete the IARC questionnaire truthfully.
- [ ] Review the final Store listing preview.
- [ ] Keep publication on hold until you are ready for release.

The source repository is private. Do not use its GitHub URLs as public customer support or privacy-policy links.

## 6. Product-accuracy notes

QuickShots is a still-image capture utility with an optional preparation delay. Do not describe it as a video recorder. The delay determines when the capture overlay appears; it does not record the screen during the countdown. The application does not continuously listen to keyboard input or upload captured images.

## 7. Microsoft references

- Create an MSIX app submission: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/create-app-submission
- Enter app properties: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/enter-app-properties
- Product declarations: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/product-declarations
- Store listing fields and limits: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/add-and-edit-store-listing-info
- Screenshot requirements: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/screenshots-and-images
- Submission options and certification notes: https://learn.microsoft.com/en-us/windows/apps/publish/publish-your-app/msix/manage-submission-options
- Microsoft Store policies: https://learn.microsoft.com/en-us/windows/apps/publish/store-policies
