# 🧱 LLD with Ruby & Rails — Docker Dev Environment

A ready-to-use Docker setup for learning **Low-Level Design (LLD)** patterns using Ruby and Rails.

---

## 📁 Folder Structure

```
lld-ruby/
├── Dockerfile
├── docker-compose.yml
├── Gemfile
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

- [Docker Desktop for Windows](https://docs.docker.com/desktop/install/windows-install/) installed and running

### Step 1 — Place your Rails app (or start fresh)

Option A — **Create a new Rails app inside the container:**

```bash
# From this folder, start the container
docker compose run --rm app bash

# Inside the container, create a new Rails app (use . to scaffold in /app)
rails new . --database=postgresql --skip-test --api
exit
```

Option B — **Clone/copy an existing Rails project** into this folder.

---

### Step 2 — Build & start

```bash
# Build the image (first time only, or after Dockerfile changes)
docker compose build

# Start everything (app + postgres)
docker compose up -d

# Open a shell into the app container
docker compose exec app bash
```

---

### Step 3 — First-time Rails setup (inside the container)

```bash
# Install gems
bundle install

# Set up the database
rails db:create db:migrate

# Start the Rails server
rails server -b 0.0.0.0
```

Visit → http://localhost:3000

---

## 🛠 Daily Workflow

| Task              | Command (from your Windows terminal)        |
| ----------------- | ------------------------------------------- |
| Start containers  | `docker compose up -d`                      |
| Open shell        | `docker compose exec app bash`              |
| Stop containers   | `docker compose down`                       |
| Rebuild image     | `docker compose build`                      |
| Run Rails console | `docker compose exec app rails console`     |
| Run RSpec tests   | `docker compose exec app bundle exec rspec` |
| View logs         | `docker compose logs -f app`                |

---

## 🧠 LLD Concepts to Practice in Ruby/Rails

### 1. SOLID Principles

```ruby
# Single Responsibility — one class, one job
class InvoiceCalculator
  def call(order) = order.items.sum(&:price)
end

# Open/Closed — extend via inheritance, not modification
class Discount
  def apply(price) = price
end
class SeasonalDiscount < Discount
  def apply(price) = price * 0.9
end
```

### 2. Design Patterns

| Pattern            | Where to practice in Rails                         |
| ------------------ | -------------------------------------------------- |
| **Strategy**       | Swap payment gateways, discount strategies         |
| **Observer**       | `after_create` hooks → use `wisper` gem            |
| **Decorator**      | Draper / plain Ruby `SimpleDelegator`              |
| **Repository**     | Abstract ActiveRecord behind a query object        |
| **Service Object** | `app/services/` — use `interactor` gem             |
| **Factory**        | `FactoryBot` for tests; Abstract Factory in domain |
| **Command**        | Encapsulate user actions as objects                |
| **Null Object**    | Replace nil checks with a NullUser class           |

### 3. Recommended Folder Structure for LLD Practice

```
app/
├── services/          # Service objects (one action per class)
├── interactors/       # Multi-step business flows
├── value_objects/     # dry-struct immutable value objects
├── decorators/        # Presentation logic wrappers
├── queries/           # Encapsulated ActiveRecord queries
├── policies/          # Authorization rules
└── observers/         # Event-based side effects (wisper)
```

### 4. Sample LLD Problem to Start With

**Design a Parking Lot system:**

- `ParkingLot`, `ParkingSpot`, `Vehicle`, `Ticket`, `ParkingStrategy`
- Try: different spot sizes, pricing strategies, entry/exit flows
- Implement as plain Ruby classes first, then wire into Rails

---

## 📦 Installed Gems for LLD

| Gem              | Use Case                                      |
| ---------------- | --------------------------------------------- |
| `dry-struct`     | Immutable value objects with typed attributes |
| `dry-validation` | Domain rule validation / contracts            |
| `dry-monads`     | Result/Maybe types for error handling         |
| `interactor`     | Service object / command pattern              |
| `wisper`         | Pub-sub / observer pattern                    |
| `rspec-rails`    | BDD-style testing                             |
| `pry-byebug`     | Debugging in IRB/Rails console                |

---

## 💡 Tips

- **Edit files on Windows** using VS Code (files sync into the container via the volume mount)
- Install the **Dev Containers** VS Code extension to code directly inside the container
- Use `rails console` to quickly prototype classes without a full request cycle
- Write RSpec tests for every design pattern — it forces clean interfaces
