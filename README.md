# StockChecker – Beginner’s Toolkit for Elixir API Integration

## Overview

**StockChecker** is a beginner-friendly Elixir project that fetches real-time stock prices from the [Alpha Vantage API](https://www.alphavantage.co/documentation/). This project demonstrates how to work with HTTP requests, JSON parsing, caching, and rate-limiting in Elixir.  

**Objective:**  
- Learn Elixir basics, HTTP requests, and concurrency.  
- Build a minimal API-based CLI tool to fetch stock prices.  
- Document the process to guide beginners.  

**End Goal:**  
Display the current stock prices for user-specified symbols in the command line interface (CLI).

---

## Quick Summary of the Technology

- **Elixir:** Functional, concurrent programming language running on Erlang VM, great for real-time applications and APIs.  
- **HTTPoison:** HTTP client library for Elixir to send requests.  
- **Jason:** JSON parsing library to decode API responses.  
- **ETS (Erlang Term Storage):** In-memory caching system to prevent hitting API rate limits.  

**Example Use Case:**  
- Fetch live stock prices for multiple companies (AAPL, MSFT, GOOGL) in the terminal.  

---

## System Requirements

- **Operating System:** Linux (Ubuntu tested), MacOS, or Windows (via WSL)  
- **Editor/IDE:** VS Code, Nano, or any terminal editor  
- **Packages/Dependencies:**  
  - Erlang/OTP 24  
  - Elixir 1.12.2  
  - Hex package manager  
  - HTTPoison  
  - Jason  

---

## Installation & Setup Instructions

1. **Install Erlang and Elixir (Ubuntu example)**

```bash
sudo apt update
sudo apt install -y erlang elixir

elixir -v
erl -version

mix new stock_checker
cd stock_checker

mix new stock_checker
cd stock_checker

defp deps do
  [
    {:httpoison, "~> 2.0"},
    {:jason, "~> 1.4"}
  ]
end

 mix deps.get

mix compile

AAPL price: 264.35
MSFT price: 399.60
GOOGL price: 303.33
%{"AAPL" => "264.35", "MSFT" => "399.60", "GOOGL" => "303.33"}
