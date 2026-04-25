class ProcessController < ApplicationController
  def index
    @steps = [
      {
        number: "01",
        title: "Research & Discovery",
        description: "Deep dive into the problem space. Understand constraints, audit existing solutions, identify opportunities.",
        ascii: "┌─────────┐\n│ OBSERVE │\n│  & MAP  │\n└────┬────┘\n     ↓"
      },
      {
        number: "02",
        title: "Prototype & Explore",
        description: "Rapid iteration through code sketches, visual experiments, and technical proof-of-concepts.",
        ascii: "┌─────────┐\n│  BUILD  │\n│  BREAK  │\n│ REBUILD │\n└────┬────┘\n     ↓"
      },
      {
        number: "03",
        title: "Refine & Polish",
        description: "Transform rough prototypes into production-ready artifacts. Details matter.",
        ascii: "┌─────────┐\n│ ITERATE │\n│ ITERATE │\n│ ITERATE │\n└────┬────┘\n     ↓"
      },
      {
        number: "04",
        title: "Ship & Document",
        description: "Deploy to the world. Write about the journey. Share the source.",
        ascii: "┌─────────┐\n│ RELEASE │\n│ & SHARE │\n└─────────┘"
      }
    ]
  end
end
