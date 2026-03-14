# EVV Visit Guard
## Product Feasibility Brief

---

## 1. Problem Statement

Home health agencies in New York State are already operating under mandatory Electronic Visit Verification (EVV) requirements (effective January 1, 2023 for Home Health Care Services, January 1, 2021 for Personal Care Services). Despite widespread implementation, agencies continue to struggle with documentation errors that create compliance risk, payment delays, and administrative overhead.

### Common Operational Issues:
- Clinicians forgetting to end visits after leaving a patient home
- Visits remaining open after the clinician begins traveling to the next patient
- Geofence mismatches due to movement outside the visit location
- Delayed documentation causing billing or compliance risk

### Real-World Impact:
- **Payment denials** for services lacking proper EVV documentation
- **Administrative rework** for compliance and billing teams
- **Increased audit risk** — NYS Comptroller audit (November 2024) identified control deficiencies in EVV compliance oversight
- **State enforcement pressure** — states face 1% FMAP reductions if they fail to enforce EVV compliance, driving stricter oversight

Despite EVV being required by NYS Medicaid and implemented within home care EMRs, current systems rely heavily on manual user actions rather than behavioral detection or predictive intervention.

---

## 2. Proposed Solution

EVV Visit Guard is a mobile companion application that detects clinician movement patterns during active visits and prompts clinicians to start or end visits when potential documentation errors occur.

### The Platform Monitors:
- Location radius relative to visit location
- Movement speed patterns (stationary, walking, driving)
- Active visit status

### Example Intervention:
If a clinician begins traveling at driving speed outside a 0.25 mile radius of the patient location while a visit remains open, the system triggers a prompt asking whether the visit should be ended.

This creates a real-time behavioral safeguard layer on top of existing EVV workflows — preventing errors before they become compliance issues.

---

## 3. Core Value Proposition

### For Home Health Agencies:
- Reduce EVV documentation errors before they trigger compliance flags
- Reduce manual compliance corrections and administrative overhead
- Improve billing timeliness and reduce payment denials
- Lower audit risk in an environment of increasing state enforcement

### For Clinicians:
- Prevent documentation mistakes in real-time
- Reduce administrative callbacks from compliance staff
- Receive contextual guidance during visits without workflow disruption

### For EMR Vendors (Potential Integration Partners):
- Enhance EVV compliance without rebuilding core workflows
- Add behavioral intelligence capabilities to existing systems
- Differentiate from competitors who only record visits, not prevent errors

---

## 4. Target Users

### Primary Users:
Home health clinicians including:
- Registered nurses
- Physical therapists
- Occupational therapists
- Speech therapists
- Home health aides

### Secondary Stakeholders:
- Agency compliance teams
- Billing departments
- Operations leadership
- EMR vendors and product teams

---

## 5. Key Product Features (Initial Concept)

### 1. Visit Dashboard
Displays scheduled visits and visit status (Not Started, Active, Completed).

### 2. Active Visit Monitoring
Tracks:
- Visit duration
- Location verification
- Motion status (stationary/walking/driving)

### 3. Smart Alert Prompts
Detects movement patterns suggesting a visit has ended and prompts clinician action before errors compound.

### 4. Compliance Insights
Dashboard showing reductions in EVV documentation errors, time-to-close metrics, and audit-ready reporting.

---

## 6. Market Context

### Regulatory Environment:
- **Federal mandate:** 21st Century Cures Act requires EVV for Medicaid-funded home care services nationwide
- **NYS implementation:** Choice Model — providers select their own EVV system (not state-mandated)
- **Current status:** Full compliance required since January 2023 for HHCS, January 2021 for PCS
- **Enforcement trend:** Increasing — NYS Comptroller audit identified gaps, states face financial penalties for non-enforcement

### Existing Market:
Most home health agencies rely on EVV features embedded in their electronic medical record systems, including:
- Homecare Homebase
- WellSky
- MatrixCare
- Epic Systems
- HHAeXchange (NYS data aggregator)
- Axxess, Alora, Ankota, AxisCare, Timeero

**Critical gap:** These systems record visits but do not use behavioral intelligence to prevent documentation errors.

---

## 7. Differentiation Hypothesis

### Current State of EVV:
All major platforms focus on **recording** visits, not **preventing** errors.

### EVV Visit Guard Differentiation:
- **Real-time motion detection** — identifies when clinician behavior suggests visit status mismatch
- **Predictive prompts** — intervenes before errors become compliance issues
- **Visit integrity analytics** — provides agencies with actionable compliance insights

**Key insight:** While existing EVV systems passively record data, EVV Visit Guard actively prevents the documentation errors that create audit risk and payment delays.

---

## 8. Market Size & Opportunity

### New York State (Immediate Market):
- **1,300+ home care agencies**
- **193,507 home health workers** — largest concentration in the US
- Estimated average: ~150 field staff per agency
- **TAM at $10-15/clinician/month: $23M-35M annually in NYS alone**

### Expansion Potential:
- Other "Choice Model" states with similar EVV structures
- National market as EVV enforcement tightens across all states
- EMR vendor licensing for built-in behavioral intelligence

---

## 9. Technical Feasibility Questions

Before development, several questions need to be answered:

1. Can location and motion detection be reliably implemented using standard smartphone sensors?
2. How accurate is movement detection when clinicians are inside buildings?
3. Can alerts be triggered without excessive battery usage?
4. How easily can EVV events be synchronized with major EMR systems via API?
5. What privacy and compliance requirements apply to continuous location monitoring?
6. **Can we operate without deep EMR integration initially?** (Manual workflows, compliance dashboards for supervisors as MVP)

---

## 10. Business Model Options

### Option A: SaaS Per-Clinician Subscription
- **$10-15 per clinician per month**
- Target: 150 clinicians average per agency = $1,500-2,250/month per agency
- NYS TAM: 1,300 agencies = $23M-35M annually

### Option B: Agency Licensing Fee
- Tiered pricing based on census size
- Simplified procurement for larger organizations

### Option C: EMR Vendor Integration Licensing
- White-label behavioral intelligence layer
- Revenue share or per-seat licensing

---

## 11. Strategic Risks

### Key Risks:
- **EMR vendors building similar capabilities internally**
- Integration complexity with legacy platforms
- Clinician resistance to additional alerts
- Agencies unwilling to pay for incremental EVV improvements (margins are thin)

### Mitigation Factors:
- **First-mover advantage in behavioral EVV** — no current competitor offers predictive prompts
- **Companion model** — doesn't require agencies to replace existing systems
- **Compliance urgency** — increasing enforcement creates immediate need

---

## 12. Potential Strategic Exit

If successful, EVV Visit Guard could become attractive to EMR vendors seeking to enhance EVV compliance capabilities without internal R&D investment.

### Potential Acquirers:
- WellSky
- MatrixCare
- Homecare Homebase
- Axxess
- HHAeXchange

---

## 13. Next Steps

### Immediate (This Conversation):
- Validate technical feasibility of movement detection using smartphone sensors
- Assess integration pathways with existing EVV systems
- Evaluate market willingness to adopt a companion compliance tool

### If Feasibility Confirmed:
- Design functional prototype
- Pilot with 2-3 NYS home health agencies
- Iterate based on clinician feedback and compliance outcome data

---

## 14. Why Now?

1. **EVV is mandatory** — NYS agencies are already required to comply
2. **Enforcement is increasing** — state audits and financial penalties are driving urgency
3. **Current solutions are incomplete** — no competitor offers behavioral intelligence
4. **Market concentration** — NYS represents 193K+ workers, the largest home health workforce in the US
5. **Proven co-founder fit** — healthcare operations expertise + technical execution capability

---

*Prepared for discussion with technical co-founder candidate*
*Market data current as of March 2026*
