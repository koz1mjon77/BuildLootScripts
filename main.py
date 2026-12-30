
import json
import shutil
import tkinter as tk
from tkinter import ttk, filedialog, messagebox
from pathlib import Path
import webbrowser
import os

APP_DIR = Path.home() / "RobloxAddonsManager"
ADDONS_DIR = APP_DIR / "addons"
SETTINGS_FILE = APP_DIR / "settings.json"

APP_DIR.mkdir(exist_ok=True)
ADDONS_DIR.mkdir(exist_ok=True)

class App:
    def __init__(self, root):
        self.root = root
        self.root.title("Roblox Addons Manager")
        self.root.geometry("850x550")
        self.root.configure(bg="#10131d")

        self.items = self.load()
        self.build()
        self.refresh()

    def load(self):
        try:
            return json.loads(SETTINGS_FILE.read_text())["addons"]
        except:
            return []

    def save(self):
        SETTINGS_FILE.write_text(
            json.dumps({"addons": self.items}, indent=2)
        )

    def build(self):
        tk.Label(
            self.root,
            text="ROBLOX ADDONS MANAGER",
            bg="#171c2b",
            fg="white",
            font=("Arial", 20, "bold"),
            pady=20
        ).pack(fill="x")

        menu = tk.Frame(self.root, bg="#10131d")
        menu.pack(fill="x", padx=15, pady=15)

        self.btn(menu, "Add Script", self.add)
        self.btn(menu, "ON / OFF", self.toggle)
        self.btn(menu, "Remove", self.remove)
        self.btn(menu, "GitHub", lambda: webbrowser.open(
            "https://github.com/"
        ))
        self.btn(menu, "Roblox", lambda: webbrowser.open(
            "https://www.roblox.com/"
        ))

        self.tree = ttk.Treeview(
            self.root,
            columns=("name", "status"),
            show="headings"
        )
        self.tree.heading("name", text="SCRIPT")
        self.tree.heading("status", text="STATUS")
        self.tree.pack(fill="both", expand=True, padx=15, pady=10)

        tk.Label(
            self.root,
            text="Local script manager | Roblox Studio",
            bg="#10131d",
            fg="#999999"
        ).pack(pady=10)

    def btn(self, parent, text, command):
        tk.Button(
            parent,
            text=text,
            command=command,
            bg="#5865d8",
            fg="white",
            padx=12,
            pady=9,
            relief="flat"
        ).pack(side="left", padx=5)

    def refresh(self):
        for row in self.tree.get_children():
            self.tree.delete(row)

        for item in self.items:
            status = "ON" if item["enabled"] else "OFF"
            self.tree.insert(
                "",
                "end",
                iid=item["name"],
                values=(item["name"], status)
            )

    def add(self):
        path = filedialog.askopenfilename(
            filetypes=[("Lua scripts", "*.lua *.luau")]
        )

        if not path:
            return

        source = Path(path)
        if source.suffix.lower() not in (".lua", ".luau"):
            messagebox.showerror("Error", "Select a Lua or Luau file")
            return

        target = ADDONS_DIR / source.name

        if target.exists() and not messagebox.askyesno(
            "Replace", "Replace existing file?"
        ):
            return

        shutil.copy2(source, target)

        self.items = [
            x for x in self.items if x["name"] != source.name
        ]

        self.items.append({
            "name": source.name,
            "enabled": True
        })

        self.save()
        self.refresh()

    def toggle(self):
        selected = self.tree.selection()
        if not selected:
            return

        name = selected[0]

        for item in self.items:
            if item["name"] == name:
                item["enabled"] = not item["enabled"]

        self.save()
        self.refresh()

    def remove(self):
        selected = self.tree.selection()
        if not selected:
            return

        name = selected[0]

        if not messagebox.askyesno("Remove", "Remove this script?"):
            return

        file = ADDONS_DIR / name
        if file.exists():
            file.unlink()

        self.items = [
            x for x in self.items if x["name"] != name
        ]

        self.save()
        self.refresh()


if __name__ == "__main__":
    root = tk.Tk()
    app = App(root)
    root.mainloop()
