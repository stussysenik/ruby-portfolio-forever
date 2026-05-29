import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tab", "panel"]

  connect() {
    this.show("donut")
  }

  switch(event) {
    this.show(event.currentTarget.dataset.panel)
  }

  show(name) {
    this.tabTargets.forEach((tab) => {
      tab.classList.toggle("is-active", tab.dataset.panel === name)
    })

    this.panelTargets.forEach((panel) => {
      panel.hidden = panel.dataset.panel !== name
    })
  }
}
