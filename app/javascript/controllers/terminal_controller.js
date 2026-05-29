import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["history", "input"]
  static values = { config: Object }

  connect() {
    this.commandHistory = []
    this.commandIndex = -1
    this.renderWelcome()
    this.inputTarget.focus()
  }

  submit(event) {
    event.preventDefault()

    const command = this.inputTarget.value.trim()
    if (!command) return

    this.appendLine(`${this.prompt()} ${command}`, "input")
    this.commandHistory.push(command)
    this.commandIndex = this.commandHistory.length
    this.execute(command)
    this.inputTarget.value = ""
  }

  onKeydown(event) {
    if (event.key === "ArrowUp") {
      event.preventDefault()
      if (!this.commandHistory.length) return
      this.commandIndex = Math.max(0, this.commandIndex - 1)
      this.inputTarget.value = this.commandHistory[this.commandIndex] || ""
    }

    if (event.key === "ArrowDown") {
      event.preventDefault()
      if (!this.commandHistory.length) return
      this.commandIndex = Math.min(this.commandHistory.length, this.commandIndex + 1)
      this.inputTarget.value = this.commandHistory[this.commandIndex] || ""
    }

    if (event.key.toLowerCase() === "l" && event.ctrlKey) {
      event.preventDefault()
      this.clear()
    }
  }

  renderWelcome() {
    this.configValue.introLines.forEach((line) => this.appendLine(line))
    this.appendLine("Type `help` to continue.", "muted")
  }

  execute(rawCommand) {
    const [commandName, ...args] = rawCommand.split(/\s+/)
    const command = commandName.toLowerCase()

    if (this.routeShortcut(command)) return

    switch (command) {
      case "help":
        this.configValue.commands.forEach((item) => {
          this.appendLine(`${item.usage}  ${item.description}`)
        })
        break
      case "ls":
        this.configValue.quickLinks.forEach((item) => {
          this.appendLine(`${item.label.padEnd(10, " ")} ${item.path}  ${item.description}`)
        })
        break
      case "open":
        this.openRoute(args.join(" "))
        break
      case "whoami":
        this.configValue.whoami.forEach((line) => this.appendLine(line))
        this.configValue.neofetchFields.forEach((field) => {
          this.appendLine(`${field.label}: ${field.value}`, "muted")
        })
        break
      case "pwd":
        this.appendLine(this.currentPath())
        break
      case "clear":
        this.clear()
        break
      default:
        this.appendLine(`Command not found: ${rawCommand}`, "error")
        this.appendLine("Try `help` or `ls`.", "muted")
    }
  }

  routeShortcut(command) {
    const route = this.findRoute(command)
    if (!route) return false

    this.navigate(route.path)
    return true
  }

  openRoute(token) {
    const route = this.findRoute(token)
    if (!route) {
      this.appendLine(`Unknown route: ${token}`, "error")
      return
    }

    this.navigate(route.path)
  }

  findRoute(token) {
    if (!token) return null

    return this.configValue.quickLinks.find((item) => item.label === token || item.path === token) || null
  }

  navigate(path) {
    this.appendLine(`Navigating to ${path}...`, "muted")

    if (window.Turbo?.visit) {
      window.Turbo.visit(path)
      return
    }

    window.location.assign(path)
  }

  clear() {
    this.historyTarget.innerHTML = ""
  }

  appendLine(text, variant = "output") {
    const line = document.createElement("div")
    line.className = `terminal-shell__line terminal-shell__line--${variant}`
    line.textContent = text
    this.historyTarget.append(line)
    this.historyTarget.scrollTop = this.historyTarget.scrollHeight
  }

  currentPath() {
    const path = window.location.pathname === "/" ? "" : window.location.pathname
    return `${this.configValue.promptPath}${path}`
  }

  prompt() {
    return `${this.currentPath()} $`
  }
}
