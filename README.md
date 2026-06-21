# Conversion Funnel Analysis

**Where do you lose the most people on the way from "visitor" to "paying subscriber," and which traffic sources are actually worth chasing?**

Every subscription business runs on a funnel. A lot of people show up, some stick around, and a small slice of them end up paying. What I find interesting isn't the funnel itself, it's the two questions hiding inside it: where does the thing leak, and are you even acquiring the right people to begin with? This project digs into both for a digital media subscription model, the kind of pipeline an audience or growth team is staring at every Monday morning.

## The question

I wanted to nail down two things. First, which stage of the funnel loses the most people, so you'd know where to actually put your effort. Second, whether the channels sending the most traffic are the same ones sending the most subscribers. If they're not, a lot of acquisition spend is aimed at the wrong place, and that's worth catching.

## The data

I worked with a simulated dataset of 50,000 visitors, each tagged with the channel they came from and tracked across five stages: Visited, Engaged, Registered, Trial, Paid. The conversion rates between stages and the differences between channels are modeled on realistic media-industry numbers.

I'll be upfront that this is simulated data, not something scraped from a real publisher. Companies don't hand out their subscriber pipelines, so genuinely clean funnel data isn't sitting around in public. Building it myself let me keep the analysis controlled and the dynamics realistic. Everything below comes straight out of analyzing that dataset. None of the numbers are hand-placed.

## How I approached it

Two lenses. The funnel first: how many users make it through each stage, and where the floor falls out. Then the channel cut: how conversion changes depending on where someone came from.

## What I found

### Most visitors never make it, and the leak is in one specific spot

![The subscription funnel](funnel_chart.png)

Out of 50,000 visitors, 1,837 became paying subscribers. That's 3.7%, which sounds brutal but is pretty normal for media subscriptions. The more useful detail is where the funnel leaks hardest: the jump from Engaged to Registered, where only 31% make it through. People will happily read and engage. Asking them to create an account is where they bail. So if you're trying to move the overall number, that's the stage to obsess over, not the trial or payment steps, which already convert at a healthy 43% and 49%.

### The biggest traffic source brings in the fewest subscribers

![Conversion by channel](channel_chart.png)

This is the one that would actually change a budget. Social is the second-largest source of traffic at 28% of all visitors, but it converts at a miserable 0.79% and accounts for just 6% of subscribers. Newsletter/Referral is the mirror image: only 7% of traffic, but it converts at 11.55% and produces 22% of all subscribers. Direct punches above its weight too. Rank the channels by how much traffic they bring in and you get almost the exact opposite of ranking them by how many subscribers they produce.

## So what

If this landed on an audience or growth team's desk, I'd point at two moves. Fix the registration wall, because the Engaged-to-Registered step is where the funnel is bleeding and that's where product and UX work earns its keep. And stop buying traffic by the pound. Social and Paid Ads bring big crowds that mostly don't convert, while the smaller-looking channels, Newsletter/Referral and Direct, are quietly doing the real work. The cheap, high-volume source is the trap, and this data is basically a map of where it is.

## How it was built

- Python (Pandas) for the analysis and building out the funnel
- Matplotlib for the funnel and channel charts
- SQLite (via `sqlite3`) for the stage and channel queries, saved in `queries.sql`
- Excel for the summary workbook
- A 50,000-visitor simulated media subscription dataset, modeled on realistic conversion benchmarks

## What's in this repo

| File | What it is |
|---|---|
| `funnel-analysis.ipynb` | The full analysis notebook |
| `media_funnel_data.csv` | The simulated dataset |
| `funnel_chart.png` / `channel_chart.png` | The two charts |
| `funnel.db` | SQLite database |
| `queries.sql` | The SQL queries |
| `funnel_summary.xlsx` | Three-sheet Excel summary |
