[README.md](https://github.com/user-attachments/files/36550944/README.md)
# SauceDemo Robot Framework Automation | Task 20

Keyword-driven UI testing of [SauceDemo](https://www.saucedemo.com/) using **Robot Framework**, **SeleniumLibrary**, and Robot Framework's built-in keywords. Suitable for **PyCharm** or **VS Code**.

## Test coverage

| ID | Scenario | Assertions |
| --- | --- | --- |
| TC01 | Valid login (`standard_user` / `secret_sauce`) | Inventory URL, visible product list, `Products` heading |
| TC02 | Invalid login | Visible invalid-credentials message; login remains available |
| TC03 | Add one product | Cart badge `1`, exactly one cart row, requested product with quantity `1` |
| TC04 | Add two different products and proceed to checkout | Badge `2`, exact two cart rows, checkout overview lists both names and quantity `1` each |

> Scope: TC04 verifies the **checkout overview**, not purchase completion. No order is submitted.

## Project structure

```text
SauceDemo_Robot_Framework/
├── data/
│   └── config.py                  # URL, browser, users, checkout data, items
├── resources/
│   ├── common.resource           # Browser setup and cleanup
│   ├── login.resource            # Login workflows and checks
│   ├── inventory.resource        # Product and badge actions
│   ├── cart.resource             # Cart validations, checkout navigation
│   └── checkout.resource         # Checkout form and overview assertions
├── tests/
│   └── saucedemo_tests.robot     # Four independent test cases
├── .gitignore
├── requirements.txt
└── README.md
```

## Prerequisites

- A supported Python installation (recommended **Python 3.11 to 3.13** for the SeleniumLibrary release line in this project).
- Google Chrome installed, or a suitable browser selected with `BROWSER`.
- Internet access to open SauceDemo and for initial browser-driver setup.
- PyCharm or VS Code (optional).

SeleniumLibrary uses Selenium 4, which can manage compatible browser drivers through Selenium Manager. You usually do not need to download ChromeDriver manually.

## Windows setup (PowerShell)

From the folder containing this README:

```powershell
py -3.13 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python -m robot --version
```

If Python 3.13 is unavailable, use `py -3.12` or `py -3.11` instead. If activation is restricted, skip activation and call `.\.venv\Scripts\python.exe` instead of `python` in the remaining commands.

### Run the full suite

```powershell
python -m robot --outputdir results tests/
```

### Run a single test by tag

```powershell
python -m robot --outputdir results --include tc01 tests/
python -m robot --outputdir results --include tc02 tests/
python -m robot --outputdir results --include tc03 tests/
python -m robot --outputdir results --include tc04 tests/
```

### Change browser (optional)

```powershell
python -m robot --variable BROWSER:firefox --outputdir results tests/
```

Browser names are interpreted by SeleniumLibrary, and that browser must be installed.

### macOS / Linux

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python -m robot --outputdir results tests/
```

## Test reports

After execution, view:

- `results/report.html`: summary and pass/fail results.
- `results/log.html`: detailed keyword execution and screenshots on failure.
- `results/output.xml`: machine-readable output.

`results/` is intentionally excluded from Git.

## How it works

1. `Test Setup` opens a fresh browser and login page for each test.
2. Test cases call business-level reusable keywords from `.resource` files.
3. `data/config.py` stores shared configuration and test data; all credentials are **public SauceDemo demo credentials**, not private secrets.
4. SeleniumLibrary locates interactive elements by `id`, CSS, or XPath, with explicit waits.
5. `Test Teardown` closes browsers even when test assertions fail.

To edit the selected products, change the name and matching suffix (`PRODUCT_1`/`PRODUCT_1_ID`, etc.) in `data/config.py`. For example `sauce-labs-backpack` corresponds to the `data-test` attribute `add-to-cart-sauce-labs-backpack`.

## IDE guidance

- **PyCharm:** Open this project folder, configure `.venv` as the Python interpreter, open the built-in terminal, and run the commands above.
- **VS Code:** Open the folder, choose the `.venv` interpreter through `Python: Select Interpreter`, then use the integrated terminal. A Robot Framework language extension is optional.

## Push to a public GitHub repository

Create a new **public**, empty repository on GitHub (for example, `saucedemo-robot-framework`). From this project's root run:

```powershell
git init
git add .
git commit -m "Add SauceDemo Robot Framework task 20 tests"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/saucedemo-robot-framework.git
git push -u origin main
```

Replace `YOUR_USERNAME` with your GitHub username. If GitHub prompts for login, authenticate using your configured Git credential flow. Open the GitHub repository in a private/incognito browser window to verify it is publicly accessible. **Do not commit private credentials or `.venv` files.**

## Troubleshooting

- **`No module named robot` or SeleniumLibrary missing:** activate `.venv` and run `python -m pip install -r requirements.txt` with the same interpreter used to run tests.
- **Browser/driver fails:** install or update your chosen browser, confirm internet access for initial Selenium Manager download, and make sure your Python version is supported.
- **Element timeout:** confirm SauceDemo is reachable and its HTML structure has not changed; check `results/log.html` screenshots. Adjust selectors only after inspecting the live DOM.
- **PowerShell execution policy prevents activation:** use `.\.venv\Scripts\python.exe -m robot --outputdir results tests/` directly.

## References

- [Robot Framework documentation](https://robotframework.org/robotframework/)
- [SeleniumLibrary](https://robotframework.org/SeleniumLibrary/)
- [Robot Framework project structure guidance](https://docs.robotframework.org/docs/examples/project_structure)
