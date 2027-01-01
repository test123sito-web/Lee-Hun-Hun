# Proposition ideas
  
**1\. Self-serve AI career transition for individuals**
  
-   **Buyer and user:** the individual, paying directly or through a severance top-up.
-   **AI leads:** guided plan, CV and LinkedIn rewrite, role discovery (building on Career Canvas), interview practice (building on Yoodli).
-   **Human role:** optional paid coach sessions.
-   **Key risk:** willingness to pay, since generic AI assistants are free.
  
**2\. AI-led outplacement for small employers**
  
-   **Buyer and user:** an SME HR lead or owner, with the departing employee as user.
-   **AI leads:** the whole programme, with coaches on call for escalation.
-   **Human role:** exception handling and check-ins.
-   **Key risk:** LHH already sells to small teams, so the price must be well below today's packages.info.lhh (https://info.lhh.com/us/en/sme)
  
**3\. Bulk or tiered outplacement for large-scale restructurings**
  
-   **Buyer and user:** a large employer making many redundancies.
-   **AI leads:** the bulk of the support, with coaches for senior or at-risk groups.
-   **Human role:** priority cases, such as senior staff and people in distress.
-   **Key risk:** cannibalising the premium programme, and the employer's duty-of-care concerns.
  
# An actual case german cars
Why this problem
https://www.perplexity.ai/session/b46d1b43-467d-4398-9175-7e6da5087d84#bk-why-this-problem-1798390758582
  
## 1\. Why this problem
  
-   **Fact:** the ifo Institute says German manufacturers, especially automotive, are planning with fewer staff, and job cuts are likely to continue into early 2027.ifo (https://www.ifo.de/en/press-release/2026-12-21/companies-germany-plan-more-job-cuts-december-2026)
-   **Fact:** the JD asks for outplacement that is more affordable and at scale, at a price that opens new markets .
-   **Inference:** large employers can fund premium programmes. Smaller suppliers probably can't, so their leavers may get little or no support.
  
## 2\. Who it's for
  
-   **Buyer:** HR or owners at small and mid-sized German manufacturing and supplier firms.
-   **User:** the employee leaving a technical or trades role.
-   **Unverified:** how these employers buy support today, and whether works councils negotiate it.
  
## 3\. The offer (hypothesis)
  
A German-language, AI-led career transition programme: skills mapping, CV and job-search support, interview practice (the Interview Center precedent ), and reskilling suggestions. A small coach layer handles escalation and distressed cases.
  
## 4\. Sample market sizing
  
**Real figures (tracker, unrated source):**
  
-   138,427 people affected by layoffs in Germany in 2026.golayoff (https://golayoff.com/en/layoffs/country/germany)
-   The eight largest named cases total 71,950 (VW 40,000, Audi 12,500, DB Cargo 6,200, BMW 4,000, IAV 2,500, Ford 2,300, Vodafone 2,300, Evonik 2,150).golayoff (https://golayoff.com/en/layoffs/country/germany)
-   Remainder: 138,427 − 71,950 = **66,477** people in other cases. This is a lower bound, because the tracker only lists reported cases.
  
**Illustrative assumptions (not sourced):** a price of €400 per person, versus a third-party report of $2,400 for LHH's online package, which is low confidence .
  
- Table: [tables/Proposition ideas-table-01.csv](tables/Proposition ideas-table-01.csv) (edit it in the table page)

<!-- table: tables/Proposition ideas-table-01.csv -->
| Scenario | Take-up of the 66,477 | People | Revenue at €400 |
| --- | --- | --- | --- |
| Low | 1% | about 665 | about €266k |
| Mid | 3% | about 1,994 | about €798k |
| High | 5% | about 3,324 | about €1.33m |
<!-- /table -->
  
For context, the JD says LHH supports more than half a million individuals a year . Even the high case is a small fraction of that.
  
## 5\. How to start
  
-   **Weeks 1–4:** interviews with HR leads, owners, works council members, affected employees and coaches. Confirm who buys and at what price.
-   **Weeks 5–8:** a clickable prototype and German-language quality tests with native reviewers.
-   **Weeks 9–20 (illustrative):** a paid pilot with one or two suppliers, with two arms: AI-led and AI plus coach.
  
## 6\. Metrics and gates (illustrative thresholds)
  
-   **Demand:** number of employers willing to pay at the pilot price.
-   **Outcomes:** time to new role and share placed, compared with the coach-led baseline.
-   **Economics:** cost to serve per person against price.
-   **Trust:** user satisfaction and escalation rate.
-   **Gate rule:** continue, adapt or stop at agreed thresholds. Set them with Elena.
  
## 7\. Risks
  
German-language quality, works council rules, channel conflict with LHH's premium offer, and uncertainty over whether smaller employers will pay.
  
## 8\. How to present it
  
Name the data's limits, show the logic, and invite Elena to challenge the assumptions. The sizing is a lower-bound illustration, not a forecast.

## 2026-12-28 14:36:47
- App: brave.exe
- Window: Send remaining material (1) - Brave
- URL: https://chatgpt.com/c/6b3259eb-3d04-83eb-a19f-ee2e6fc720a5#bk-pos-1798468323625
- Table: [tables/Proposition ideas-table-02.csv](tables/Proposition ideas-table-02.csv) (edit it in the table page)

You are assuming Career Studio is technically and commercially suitable for the proposition. We don't yet know that.

I would assess:
A standalone product might be necessary even if the market is relatively small, for example if the existing platform cannot support the required proposition.

<!-- table: tables/Proposition ideas-table-02.csv -->
| Decision criterion | What to establish |
| --- | --- |
| Strategic fit | Does Career Studio serve the same target customers and needs? |
| Technical fit | Can it support the required AI-native experience? |
| Customer experience | Would an extension deliver a coherent, affordable service? |
| Commercial fit | Can it support a different price point and business model? |
| Speed and cost | Which option gets us to validated demand fastest? |
<!-- /table -->

## 2026-12-28 14:39:49
- App: brave.exe
- Window: Send remaining material (1) - Brave
- URL: https://chatgpt.com/c/6b3259eb-3d04-83eb-a19f-ee2e6fc720a5#bk-pos-1798468323625

What I meant by architectural constraints
Imagine Career Studio was originally designed for a premium service involving substantial human coaching.

Its architecture might make it difficult to:
- Automate the customer journey.
- Support a much larger number of users.
- Integrate AI capabilities into the core workflow.
- Offer a substantially different, self-service experience.
- Reduce the operational cost per candidate.
Adapting it might require extensive redevelopment, creating technical complexity and ongoing maintenance costs.

A standalone product could potentially be designed around the new operating model from the beginning.
Option A — Extend Career Studio
Potential advantage
Reuse existing infrastructure, customer data and functionality.
Potential disadvantage
Legacy constraints, integration work and compromises in the user experience.

Option B — Build standalone
Potential advantage
Design the architecture and experience around the new proposition.
Potential disadvantage
New development, infrastructure, integrations, security, maintenance and support costs.

## 2026-12-28 14:42:42
- App: brave.exe
- Window: Send remaining material (1) - Brave
- URL: https://chatgpt.com/c/6b3259eb-3d04-83eb-a19f-ee2e6fc720a5#bk-pos-1798468323625

Elena asks:
"How would you avoid spending six months building a standalone product only to discover that extending Career Studio would have been sufficient?"

What would you do before committing to either option?

This tests whether you can validate the decision before committing engineering resources.

I would compare the total cost and time to deliver and operate both options. And the impact of welcoming a cheaper new user audience at scale on the current operation costs of Career studio
Good. You've added an important consideration that many candidates might overlook: the effect of a lower-cost, higher-volume customer segment on the existing business.

For example, bringing many more candidates into Career Studio could increase:
- Infrastructure and AI usage costs.
- Customer support requirements.
- Platform capacity requirements.
- Operational complexity.
- Potential pressure on the premium customer experience.
This is particularly important if the new proposition has a different service model and price point.

## 2026-12-28 15:55:11
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993
- Table: [tables/Proposition ideas-table-03.csv](tables/Proposition ideas-table-03.csv) (edit it in the table page)

Compare segments using:
3. Framework for delivery
Use Segment → Need → Willingness to pay → Feasibility → Prioritisation.

Your starting point could be:

" I would analyse our existing profitable customer segments to identify common characteristics, then look for underserved adjacent segments with similar needs but different price and service requirements."

<!-- table: tables/Proposition ideas-table-03.csv -->
| Criterion | What to establish |
| --- | --- |
| Need | How frequently and urgently do they need outplacement? |
| Willingness to pay | Do they have budget and purchasing authority? |
| Accessibility | Can LHH reach and recruit them for pilots? |
| Economics | Can LHH serve them profitably? |
| Strategic fit | Does the proposition solve a meaningful problem for them? |
<!-- /table -->

## 2026-12-28 16:05:21
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993

before any mvp i would
1) Design the buyer experience: make assumptions on what could this be and define how to test my assumptions during discovery
2) Define the candidate experience first and test it with real candidate.   The initial assumption is that the candidates have the same journey of those in F500 companies but i would like to validate this first
3) Once i have the buyer and candidate experience journey i can make assumption about the why of drop points and make experiments on them
4) Once i will have these i can start designing the expectations and risk at each drop points assgingin the minimum amount of features to decreasae the drop off points to the minimum

I will use AI to make more efficient the cost to serve and the value we can provide. AT the beginning I would not go beyond a few coaches to provide feedback on the product from their perspective.

## 2026-12-28 16:05:31
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993

Your answer follows this sequence:
1. Discover
   
   Understand employer, candidate and coach needs.
2. Map
   
   Define buyer and candidate journeys.
3. Validate
   
   Test assumptions and investigate friction.
4. Prioritise
   
   Identify the minimum capabilities needed to deliver value.
5. Build and test
   
   Develop the MVP, using AI where it improves the economics and experience.

## 2026-12-28 16:06:06
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993

if your discovery reveals that SME candidates actually need a different experience?

For example, an SME employee might have less access to internal career mobility, fewer internal HR resources and a greater need for practical, immediate job-search support.

## 2026-12-28 16:09:20
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993

to explore is whether some candidates prioritise immediate employment over broader career development.

## 2026-12-28 16:09:40
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993

Imagine two employees who have just been made redundant.


Candidate A — Large corporation
- Has access to a structured outplacement programme.
- May have several months of support.
- Can explore career changes, reskilling and alternative career paths.
- May receive extensive coaching and personalised career planning.




Candidate B — Small business
- Has just lost their job in a company with limited HR resources.
- Wants to understand how quickly they can find another job.
- Needs help identifying relevant vacancies, adapting their CV and preparing for interviews.
- May have less time or financial flexibility to explore a long-term career change.



This is an illustrative scenario, not an established difference between SME and F500 employees.

The distinction I wanted to explore is whether some candidates prioritise immediate employment over broader career development.

## 2026-12-28 16:11:22
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993
- Table: [tables/Proposition ideas-table-04.csv](tables/Proposition ideas-table-04.csv) (edit it in the table page)

1. An illustrative scenario
Imagine two employees who have just been made redundant.


Candidate A — Large corporation
- Has access to a structured outplacement programme.
- May have several months of support.
- Can explore career changes, reskilling and alternative career paths.
- May receive extensive coaching and personalised career planning.




Candidate B — Small business
- Has just lost their job in a company with limited HR resources.
- Wants to understand how quickly they can find another job.
- Needs help identifying relevant vacancies, adapting their CV and preparing for interviews.
- May have less time or financial flexibility to explore a long-term career change.



This is an illustrative scenario, not an established difference between SME and F500 employees.

The distinction I wanted to explore is whether some candidates prioritise immediate employment over broader career development.
2. How this could affect the LHH proposition
There are three possible outcomes from discovery.
Scenario A — Same needs, different affordability

SME candidates need essentially the same support as candidates in large corporations.

Implication: Keep the same fundamental candidate journey, but redesign the delivery model to make it more affordable through AI and selective human intervention.
Potentially simpler proposition
Scenario B — Different priorities

SME candidates place greater importance on finding another job quickly than on extensive career exploration.

Implication: Consider a proposition that prioritises:
- Skills and experience assessment.
- Relevant vacancy identification.
- CV tailoring.
- Application support.
- Interview preparation.
Human coaches would support more complex situations.
Potentially different service design
Scenario C — Different needs across candidate segments

Some candidates need immediate job-search assistance; others need career changes, reskilling or more intensive coaching.

Implication: Consider a modular proposition, where candidates receive a common AI-supported foundation and additional human support according to their circumstances.
Potentially modular proposition

3. What I would actually investigate
I would not start by asking whether SME candidates need a different product.

I would investigate:
I would interview candidates from different employer sizes rather than assuming company size determines candidate needs.
4. The product decision
Here is the important distinction for your interview:

The target market does not automatically determine the product experience. Discovery determines the experience.

You might discover that:
- SME and F500 candidates have essentially identical needs, but SMEs cannot afford the existing delivery model.
- Their needs differ, requiring a different service proposition.
- Both situations exist, requiring different service tiers or modules.

<!-- table: tables/Proposition ideas-table-04.csv -->
| Discovery question | What it helps establish |
| --- | --- |
| How urgently do you need to find another job? | Time pressure |
| What support would make the biggest difference? | Priority needs |
| Are you looking for a similar role or considering a career change? | Type of transition |
| What have you found most difficult about your job search? | Unmet needs |
| Which activities would you feel comfortable doing with AI? | AI acceptance |
| When would you want to speak to a human coach? | Human intervention requirements |
<!-- /table -->

## 2026-12-28 16:12:12
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993

original MVP question
Before deciding which features to include, you need to establish:
1. Who is the buyer?
2. Who is the candidate?
3. What problem are we solving for each?
4. What outcomes matter?
5. Which activities genuinely require human expertise?
6. Which activities can AI deliver effectively?
7. What is the minimum service that delivers meaningful outcomes at an economically viable cost?

## 2026-12-28 16:26:40
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993

What would your first 90 days look like?

Interview question

"If you joined LHH as AI-Native Product Innovation Lead, what would your first 90 days look like?"

Proposed answer

I would structure my first 90 days around three phases: understanding the business and its critical risks, discovering the buyer and candidate needs, and validating the strongest opportunities through experiments.

Days 1–30 — Understand the business and identify critical risks

My first priority would be to develop a thorough understanding of what the initiative needs to achieve and prioritise my learning accordingly.

This would include understanding:

LHH's business model and existing services.

Career Studio and its current capabilities.

Key stakeholders, their expectations and responsibilities.

Existing customer and candidate evidence.

The assumptions underlying the proposed initiative.

I would particularly focus on identifying the most important reasons why the initiative could fail.

Expected output: A clear understanding of the opportunity, its constraints and a prioritised map of critical risks and assumptions.

Days 31–60 — Discover and validate buyer and candidate needs

I would design a discovery programme covering both the buyer and candidate journeys.

I would investigate the different customer segments, their needs, purchasing behaviour and expectations, while also understanding the candidate experience and the support they require.

I would map both journeys, identify potential friction and drop-off points, and prioritise the assumptions that could have the greatest impact on the success of the proposition.

Expected output: A clearer understanding of the target audience, the strongest opportunities and the most important hypotheses to test.

Days 61–90 — Experiment and recommend the next investment decision

I would work closely with stakeholders, designers and engineering colleagues to design and run experiments addressing the highest-priority assumptions.

The objective would be to gather sufficient evidence to guide the next investment decision, rather than committing to a predetermined solution.

Depending on the findings, I would recommend whether to proceed with a particular proposition, refine the target segment or service model, conduct further validation or stop the initiative.

Expected output: Evidence from initial experiments, an agreed recommendation and a clear plan for the next stage of development.

Closing statement

My priority during those first 90 days would be to reduce uncertainty as quickly as possible, ensuring that we invest in a proposition that customers are willing to pay for, candidates genuinely benefit from and LHH can deliver sustainably.

## 2026-12-28 16:30:20
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993

What evidence would convince you that a pilot is ready to scale?

Interview question

"What evidence would convince you that an AI-native outplacement pilot is ready to scale?"

Proposed answer

I would assess four dimensions, starting with commercial viability, but I would need evidence across all four before recommending scaling.

1. Employer willingness to pay

This is my first commercial validation priority. I would look at the number and proportion of employers willing to commit to paid pilots, the price they are prepared to pay and, importantly, whether they renew or expand their engagement after the pilot.

Paid pilots demonstrate initial willingness to pay, while repeat purchases and expansion provide stronger evidence of sustainable demand.

2. Cost-to-serve and unit economics

I would establish whether we can deliver the proposition at a sustainable cost.

This means understanding the cost of AI infrastructure and usage, human coaching, operational support and other delivery expenses, compared with the revenue generated.

Ultimately, I need evidence that the proposition can deliver acceptable contribution margins as volumes increase.

3. Candidate outcomes

Commercial viability cannot come at the expense of candidate outcomes.

I would assess whether candidates are making meaningful progress towards employment, including the quality and relevance of their applications, interview progression and, where measurable, successful employment outcomes.

The objective is to demonstrate that we can maintain meaningful candidate outcomes at a lower cost-to-serve.

4. Operational reliability and scalability

Finally, working with engineering and other relevant stakeholders, I would establish whether the solution can operate reliably and safely at higher volumes.

This includes AI reliability, data protection, human escalation, infrastructure capacity and the ability to maintain service quality as we enter additional customer segments.

Conclusion

I would recommend scaling only when we have sufficient evidence that employers are willing to pay, the unit economics are sustainable, candidates achieve meaningful outcomes and the operating model can support growth.

I would also favour a controlled expansion, continuing to monitor these indicators as we increase volumes.

Key framework to remember

Commercial demand → Unit economics → Candidate outcomes → Operational scalability.

## 2026-12-28 16:39:21
- App: brave.exe
- Window: Product teardown (2) - Brave
- URL: https://chatgpt.com/c/6b3284fd-3bc0-83eb-a778-81fddc427993

Customers like the proposition but won't pay. What would you do?

Answer

I would investigate why customers are unwilling to pay before changing the proposition.

First, I would distinguish between a pricing problem and a more fundamental purchasing barrier. Customers might believe the price is too high, lack an allocated budget, have no immediate purchasing authority, or simply fail to see enough measurable value to justify the investment.

I would then test the most likely explanations:

Pricing and packaging: Explore alternative pricing models, a lower-cost tier or a limited paid pilot. I would avoid simply discounting the existing offer without understanding the economics.

Target segment: If customers recognise the value but lack the budget, urgency or purchasing authority, I would investigate whether another segment has a stronger need and greater willingness to pay.

Proposition: If the underlying value is insufficient, I would revisit the problem being addressed, the target users and the outcomes being delivered.

I would use customer interviews and commercial experiments to validate these options rather than making assumptions.

Conclusion: I would diagnose the purchasing barrier first, then adjust pricing, segment or proposition according to the evidence. The objective is not simply to generate interest, but to establish a proposition that customers value enough to purchase and that LHH can deliver sustainably.

Framework: Diagnose → Test → Decide.

## 2027-01-01 09:06:18
- App: brave.exe
- Window: Explain Technical Answers - Brave
- URL: https://chatgpt.com/c/6b376b1d-cf74-83eb-9e5c-93edd32ad593

Possible product structure

AI-led basic package
- CV formatting
- Job-search planning
- Interview practice
- Skills-gap identification
- AI career recommendations
Premium package

Everything in the basic package, plus:
- Personal coach
- Complex career decisions
- Redundancy support
- Personalised human guidance
