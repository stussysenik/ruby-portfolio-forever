import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tab", "frame", "workSelect"]

  connect() {
    this.activateTab(this.tabTargets[0])
  }

  switch(event) {
    const button = event.currentTarget
    this.activateTab(button)
    this.frameTarget.src = button.dataset.path
    this.workSelectTarget.value = ""
  }

  selectWork(event) {
    const path = event.currentTarget.value
    if (path) {
      this.frameTarget.src = path
      this.tabTargets.forEach((tab) => tab.classList.remove("is-active"))
    }
  }

  activateTab(button) {
    this.tabTargets.forEach((tab) => tab.classList.remove("is-active"))
    button.classList.add("is-active")
  }
}
