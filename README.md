# Depot

![Ruby](https://img.shields.io/badge/Ruby-3.4-CC342D?logo=ruby&logoColor=white)
![Rails](https://img.shields.io/badge/Rails-8.1-CC0000?logo=rubyonrails&logoColor=white)

Depot is a shopping cart application I'm building while working through [**Agile Web Development with Rails 8**](https://pragprog.com/titles/rails8/agile-web-development-with-rails-8/) by Sam Ruby. I'm using this project to develop hands-on fluency with modern Rails — going beyond the exercises to write my own tests, explore the framework, and understand *why* things work the way they do.

## What I'm Learning

Working through this project has given me practical experience with:

- **Rails 8 MVC** — resourceful routing, RESTful controllers, and view rendering
- **Hotwire (Turbo + Stimulus)** — delivering SPA-like UX without a heavy JavaScript framework
- **Active Record** — model validations, associations (`has_many`, `belongs_to`), and `dependent: :destroy`
- **Session management** — per-user shopping carts with access control (users can only access their own cart)
- **Active Storage** — image uploads with format and size validation
- **Rails 8 Solid stack** — Solid Cache, Solid Queue, and Solid Cable as modern defaults
- **Testing** — model and controller tests using fixtures and `assert_equal`
- **Security tooling** — Brakeman (static analysis), Bundler Audit (CVE scanning), and RuboCop for style
- **Containerized deployment** — Kamal for Docker-based deploys

## Features

- Product catalog with image uploads
- Session-based shopping cart (per-user, access-controlled)
- Add/remove line items with automatic quantity stacking
- Full product CRUD admin interface
- Input validation with user-friendly error messages
- Page visit counter using sessions

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Ruby 3.4 |
| Framework | Rails 8.1 |
| Database | SQLite3 |
| Frontend | Tailwind CSS, Turbo, Stimulus |
| Asset Pipeline | Propshaft + Importmap |
| Web Server | Puma + Thruster |
| Deployment | Kamal |

## Getting Started

```bash
git clone https://github.com/Quinesee/rails-depot
cd rails-depot
bundle install
bin/rails db:migrate db:seed
bin/dev
```

Then open [http://localhost:3000](http://localhost:3000).

## Running Tests

```bash
bin/rails test
```

## What's Next

Features coming up as I continue through the book and beyond:

- [ ] Order checkout flow and order management
- [ ] Admin authentication and authorization
- [ ] Email notifications on order placement
- [ ] Internationalization
- [ ] Deploy to a live server via Kamal
