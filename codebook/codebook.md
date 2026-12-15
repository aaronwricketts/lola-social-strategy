# Codebook v0.1: LOLA social media benchmark

**Status:** DRAFT, 15 Dec 2026. Drafted with AI assistance (Claude) from the project brief. To be reviewed, tested on real posts and revised by Aaron Ricketts before coding starts. Every change is logged in `../LOG.md`.

Allowed codes for every coded variable are listed in `allowed_values.csv`; `scripts/check_codes.ps1` validates a data file against it.

## Units of analysis

| Layer | Unit | Planned size |
|---|---|---|
| 1. Profile audit | account x platform | ~20 accounts in 5 categories, Instagram and TikTok |
| 2. Content analysis | post | ~150 posts: 2 accounts per category x ~15 eligible posts |

## Rules that apply to every variable

1. Code only what is publicly visible on the profile or post. Never infer private information about people.
2. One code per variable, unless the variable is marked **multi** (codes separated by `;`).
3. If no code fits, use `unclear` and write a note. If a variable collects three or more `unclear` codes, revise its definition.
4. Record the observation date with every metric, because metrics keep changing after publication.
5. Numbers are copied as shown (e.g. "12.4K" becomes 12400) and never estimated.

## Benchmark categories

| Code | Category | Planned accounts | What it teaches LOLA |
|---|---|---|---|
| `direct_adjacent` | Direct and adjacent brands | 5 | What rental and sharing players already do (category baseline) |
| `viral_first` | Viral-first brands (e.g. Wants&Needs) | 4 | Hooks and formats that travel beyond existing followers |
| `product_led` | Product-led content brands | 4 | How the product itself becomes the content |
| `founder_led` | Founder-led brands | 3 | How a visible person builds trust in a young brand |
| `local_utility` | Local utility and discovery accounts | 4 | Search-driven, city-specific content |

## Layer 1: profile audit (unit: account x platform)

| Variable | Audit area (brief) | Type | Definition | Codes / format |
|---|---|---|---|---|
| `account_id` | - | id | Benchmark ID | A01-A20 |
| `category` | - | code | Benchmark category | see table above |
| `platform` | Platform presence | code | Platform audited | `instagram`, `tiktok` |
| `present` | Platform presence | yes/no | Account exists and is public | `yes`, `no` |
| `username` | Username | text | Handle as shown | e.g. `@brand` |
| `username_style` | Username | code | How the handle is built | `brand_name`, `brand_plus_descriptor`, `person_name`, `other` |
| `profile_picture` | Profile picture / visual identity | code | What the profile picture shows | `logo`, `wordmark`, `face`, `product`, `other` |
| `bio_value_prop` | Bio | code | Does the bio say what the brand does, for whom? | `explicit`, `partial`, `none` |
| `bio_cta` | Links / CTAs | yes/no | Bio contains an instruction (download, book, follow, DM) | `yes`, `no` |
| `link_type` | Links / CTAs | code | Where the profile link goes | `none`, `website`, `link_hub`, `app_store`, `shop` |
| `pinned_posts` | Pinned posts | count | Number of pinned posts | 0-3 |
| `pinned_role` | Pinned posts | code, multi | Job the pinned posts do | `intro`, `best_performer`, `offer`, `social_proof`, `how_it_works`, `none` |
| `highlights` | Highlights | count | Number of story highlights (Instagram) | integer |
| `highlight_themes` | Highlights | text | Highlight titles as shown | free text |
| `followers` | Followers | integer | As shown on the observation date | integer |
| `posts_30d` | Posting frequency | integer | Posts in the 30 days before observation | integer |
| `median_views_15` | Typical performance | number | Median views of the 15 most recent eligible posts | number |
| `content_pillars` | Content pillars | text, multi | Recurring themes, 2-5 | free text |
| `tone` | Positioning / tone | code | Dominant voice | `playful`, `expert`, `community`, `aspirational`, `utilitarian` |
| `funnel_steps` | Conversion funnel | code, multi | Steps visible from post to action | `hook_post`, `profile`, `link`, `landing_page`, `app_store`, `dm` |
| `community_signals` | Community building | code, multi | Visible community practices | `replies_to_comments`, `ugc_reposts`, `collabs`, `giveaways`, `none` |
| `observed_on` | - | date | Observation date | YYYY-MM-DD |

## Layer 2: content analysis (unit: post)

**Sampling.** Two accounts per category. For each account and platform: the 15 most recent eligible posts, consecutive, not only the hits.
**Eligible post:** at least 14 days old on the observation date (sensitivity check with other cut-offs), not pinned, metrics publicly visible.
**Paid promotion:** posts with a visible paid-partnership or ad label are flagged, kept in the main analysis and excluded in a robustness check.

### Identification and metrics (observed, not coded)

| Variable | Type | Definition |
|---|---|---|
| `post_id` | id | Unique post ID (`account_id` + running number) |
| `data_status` | code | `observed` (real) or `simulated` (pipeline test only) |
| `account_id`, `category`, `platform` | code | From Layer 1 |
| `url` | text | Public post URL |
| `date_posted` | date | Publication date as shown |
| `observed_on` | date | Date the metrics were copied |
| `post_age_days` | derived | `observed_on` minus `date_posted` |
| `views` | integer | Views/plays as shown publicly; blank if not shown |
| `likes`, `comments` | integer | As shown; blank if hidden |
| `duration_s` | integer | Video length in seconds; blank for images |
| `media_type` | code | `video`, `carousel`, `image` |

### Content codes (first pass by AI, 20% verified by hand)

| Variable | Definition | Codes |
|---|---|---|
| `pillar` | Main theme of the post | `product`, `education`, `entertainment`, `community`, `founder`, `local`, `promotion` |
| `format` | Dominant production format | `talking_head`, `skit`, `tutorial_demo`, `pov`, `listicle`, `street_interview`, `trend_montage`, `ugc_review`, `other` |
| `hook_type` | What happens in the first 3 seconds (or on the first slide) | `question`, `bold_claim`, `surprising_object`, `price_reveal`, `problem_statement`, `visual_interrupt`, `story_opener`, `none` |
| `emotional_appeal` | Dominant emotion or benefit the post aims at | `awe`, `amusement`, `surprise`, `curiosity`, `anxiety`, `anger`, `sadness`, `practical_utility`, `none` |
| `arousal` | Activation the post aims for (Berger & Milkman 2012): high = activating (e.g. awe, anger, anxiety, excitement); low = deactivating (e.g. sadness, calm) | `high`, `low`, `none` |
| `storytelling` | Narrative structure | `none`, `problem_solution`, `before_after`, `reveal`, `narrative_arc`, `list` |
| `brand_integration` | How visible the product or brand is | `none`, `incidental`, `featured`, `central` |
| `person_on_camera` | Who carries the post | `none`, `founder`, `employee`, `creator`, `customer` |
| `creator_collab` | Collab post or external creator tagged | `yes`, `no` |
| `interactivity` | Invitation to interact (De Vries et al. 2012) | `none`, `question`, `prompt_to_comment`, `poll`, `contest` |
| `local_reference` | Names a city, district, venue or local event | `yes`, `no` |
| `cta` | Explicit call to action | `none`, `follow`, `comment`, `save_share`, `link_in_bio`, `download`, `dm` |

### Derived and administrative variables

| Variable | Definition |
|---|---|
| `vividness` | De Vries et al. (2012): `high` = video, `medium` = carousel, `low` = single image. Derived from `media_type` |
| `paid_flag` | `yes` if a paid-partnership or ad label is visible, else `no` |
| `relative_performance` | Views of the post divided by the median views of the same account on the same platform (eligible posts only). 1.0 = a typical post for that account. Where views are not public, (likes + comments) divided by the account's median (likes + comments). The two bases are never mixed in one ratio |
| `outcome_basis` | `views` or `engagement`: which basis the ratio uses |
| `coded_by` | `ai`, `human`, `both` (verification sample), `simulated` |
| `notes` | Free text, e.g. reason for `unclear` |

## Hypotheses and the variables that test them

| Hypothesis | Main variables | Pattern that would support it |
|---|---|---|
| H1 Product as content | `pillar` = product, `brand_integration` | Product-led posts beat their account median more often than other pillars |
| H2 Founder-led storytelling | `person_on_camera` = founder | Founder-on-camera posts beat the same accounts' other posts |
| H3 Viral-first content | `arousal`, `hook_type`, `format` = trend_montage | High-arousal posts show a higher median and a wider spread of relative performance |
| H4 Local utility and search | `local_reference`, `pillar` = local | Local posts reach relative performance of 1 or more with lower spread than viral-first posts |
| H5 Micro-creators and communities | `creator_collab`, `person_on_camera` = creator | Creator posts beat their account median |

These are hypotheses. The benchmark can support or contradict them; it cannot establish causes.

## Verification of AI codes

1. **Sample:** stratified random 20% of posts (about 30), stratified by category and platform.
2. **Blind:** hand-coded by Aaron before looking at the AI codes.
3. **Agreement:** percentage agreement and Cohen's kappa per content variable.
4. **Target:** kappa of at least 0.6 per variable. Below target, the variable is recoded by hand, its definition is revised and the change is logged.
5. **Reporting:** the agreement table is reported in the final presentation, including variables that missed the target.
