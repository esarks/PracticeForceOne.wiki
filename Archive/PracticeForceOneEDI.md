# PracticeForceOne EDI Implementation Guide

Review date: 2026-06-23
Last updated: 2026-06-23

## Overview

PracticeForceOne implements HIPAA-compliant EDI X12 5010 transactions for electronic healthcare claim submission and payment processing.

### Supported Transactions

| Transaction | Name | Direction | Purpose |
| --- | --- | --- | --- |
| **837P** | Professional Claim | Outbound | Submit professional (CMS-1500) claims |
| **837I** | Institutional Claim | Outbound | Submit institutional (UB-04) claims |
| **835** | ERA/Remittance | Inbound | Receive payment/adjustment details |
| **270** | Eligibility Request | Outbound | Request patient eligibility |
| **271** | Eligibility Response | Inbound | Receive eligibility information |
| **276** | Claim Status Request | Outbound | Request claim status |
| **277** | Claim Status Response | Inbound | Receive claim status |
| **999** | Acknowledgment | Inbound | Transaction acceptance/rejection |


## X12 5010 Fundamentals

### Transaction Structure

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " X12 TRANSACTION STRUCTURE "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " ISA " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Interchange Control Header " "
 " " " "
 " " GS " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " Functional Group Header " " "
 " " " " " "
 " " " ST " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " " Transaction Set Header " " " "
 " " " " " " " "
 " " " " [Transaction-Specific Segments] " " " "
 " " " " (BHT, NM1, REF, DTP, CLM, SV1, etc.) " " " "
 " " " " " " " "
 " " " SE " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " Transaction Set Trailer " " "
 " " " " " "
 " " GE " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " Functional Group Trailer " "
 " " " "
 " IEA " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " Interchange Control Trailer "
 " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

### Delimiters

| Delimiter | Character | Position | Purpose |
| --- | --- | --- | --- |
| Element | `*` | ISA[3] | Separates data elements |
| Sub-element | `:` | ISA[104] | Separates composite elements |
| Segment | `~` | ISA[105] | Terminates segments |
| Repetition | `^` | ISA[82] | Separates repeated elements |

### ISA Segment (Interchange Control Header)

ISA*00* *00* *ZZ*SENDER_ID *ZZ*RECEIVER_ID *230101*1200*^*00501*000000001*0*P*:~

| Element | Position | Length | Description | Example |
| --- | --- | --- | --- | --- |
| ISA01 | 1 | 2 | Authorization Qualifier | 00 (No Auth) |
| ISA02 | 2 | 10 | Authorization Info | (blank) |
| ISA03 | 3 | 2 | Security Qualifier | 00 (No Security) |
| ISA04 | 4 | 10 | Security Info | (blank) |
| ISA05 | 5 | 2 | Sender ID Qualifier | ZZ (Mutually Defined) |
| ISA06 | 6 | 15 | Sender ID | CLAIMSPROCESS |
| ISA07 | 7 | 2 | Receiver ID Qualifier | ZZ |
| ISA08 | 8 | 15 | Receiver ID | CLEARINGHOUS |
| ISA09 | 9 | 6 | Date (YYMMDD) | 230101 |
| ISA10 | 10 | 4 | Time (HHMM) | 1200 |
| ISA11 | 11 | 1 | Repetition Separator | ^ |
| ISA12 | 12 | 5 | Version | 00501 |
| ISA13 | 13 | 9 | Control Number | 000000001 |
| ISA14 | 14 | 1 | Ack Requested | 0 or 1 |
| ISA15 | 15 | 1 | Usage Indicator | P (Prod) or T (Test) |
| ISA16 | 16 | 1 | Component Separator | : |


## 837P - Professional Claim (5010X222A1)

### Purpose
Submit professional healthcare claims (equivalent to paper CMS-1500 form).

### Loop Structure

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " 837P LOOP STRUCTURE "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " ISA/GS/ST - Envelope "
 " " "
 " " " " BHT - Beginning of Hierarchical Transaction "
 " " "
 " " " " Loop 1000A - Submitter Name (NM1*41) "
 " " "" " " PER - Submitter Contact "
 " " "
 " " " " Loop 1000B - Receiver Name (NM1*40) "
 " " "
 " " " " Loop 2000A - Billing Provider Hierarchical Level (HL*1) "
 " " "" " " Loop 2010AA - Billing Provider Name (NM1*85) "
 " " " " " N3/N4 - Address "
 " " "" " " REF - Tax ID, NPI "
 " " "
 " " " " Loop 2000B - Subscriber Hierarchical Level (HL*2) "
 " " " " " SBR - Subscriber Information "
 " " " " " Loop 2010BA - Subscriber Name (NM1*IL) "
 " " " "" " " N3/N4/DMG - Demographics "
 " " "" " " Loop 2010BB - Payer Name (NM1*PR) "
 " " "" " " N3/N4/REF - Payer Address, IDs "
 " " "
 " " " " Loop 2000C - Patient Hierarchical Level (HL*3) [if different] "
 " " "" " " Loop 2010CA - Patient Name (NM1*QC) "
 " " "
 " "" " " Loop 2300 - Claim Information "
 " " " " CLM - Claim Header "
 " " " " DTP - Service Dates "
 " " " " REF - Prior Auth, Referral Numbers "
 " " " " HI - Diagnosis Codes "
 " " " " Loop 2310A-G - Referring/Rendering Provider "
 " " "
 " "" " " Loop 2400 - Service Line (repeating) "
 " " " " LX - Line Number "
 " " " " SV1 - Professional Service "
 " " " " DTP - Service Date "
 " "" " " REF - Line Item References "
 " "
 " SE/GE/IEA - Envelope Trailer "
 " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

### Key Segments

#### BHT - Beginning of Hierarchical Transaction
BHT*0019*00*CLAIM123*20230615*1230*CH~
| Element | Description | Values |
| --- | --- | --- |
| BHT01 | Hierarchical Structure Code | 0019 |
| BHT02 | Transaction Set Purpose | 00=Original, 18=Reissue |
| BHT03 | Reference ID | Unique claim batch ID |
| BHT04 | Date | CCYYMMDD |
| BHT05 | Time | HHMM |
| BHT06 | Transaction Type | CH=Chargeable, RP=Reporting |

#### CLM - Claim Information
CLM*PATIENT123*500***11:B:1*Y*A*Y*Y~
| Element | Description | Example |
| --- | --- | --- |
| CLM01 | Patient Control Number | PATIENT123 |
| CLM02 | Total Claim Charge | 500.00 |
| CLM05-1 | Place of Service | 11 (Office) |
| CLM05-2 | Facility Code Qualifier | B |
| CLM05-3 | Claim Frequency | 1=Original, 7=Replace, 8=Void |
| CLM06 | Provider Signature | Y/N |
| CLM07 | Accept Assignment | A=Assigned, B=Not Assigned, C=Patient |
| CLM08 | Benefits Assignment | Y/N |
| CLM09 | Release of Info | Y/N |

#### HI - Health Care Diagnosis Codes
HI*ABK:J0690*ABF:R05.9*ABF:Z87.09~
| Element | Description |
| --- | --- |
| HI01-1 | Qualifier (ABK=Principal ICD-10, ABF=Other) |
| HI01-2 | ICD-10 Code |

#### SV1 - Professional Service
SV1*HC:99213:25*125*UN*1***1:2:3~
| Element | Description | Example |
| --- | --- | --- |
| SV101-1 | Product/Service Qualifier | HC (HCPCS) |
| SV101-2 | CPT/HCPCS Code | 99213 |
| SV101-3-6 | Modifiers | 25, etc. |
| SV102 | Line Item Charge | 125.00 |
| SV103 | Unit Basis | UN=Units, MJ=Minutes |
| SV104 | Units | 1 |
| SV107 | Diagnosis Code Pointers | 1:2:3 |

### Sample 837P Transaction

ISA*00* *00* *ZZ*CLAIMSPROC *ZZ*CLEARINGHOUSE *230615*1230*^*00501*000000001*0*P*:~
GS*HC*CLAIMSPROC*CLEARINGHOUSE*20230615*1230*1*X*005010X222A1~
ST*837*0001*005010X222A1~
BHT*0019*00*BATCH001*20230615*1230*CH~
NM1*41*2*CLAIMS PROCESSING LLC*****46*1234567890~
PER*IC*BILLING DEPT*TE*5551234567~
NM1*40*2*AVAILITY*****46*AVAILITY01~
HL*1**20*1~
NM1*85*2*EXAMPLE MEDICAL GROUP*****XX*1234567893~
N3*123 MAIN STREET~
N4*ANYTOWN*CA*90210~
REF*EI*123456789~
HL*2*1*22*1~
SBR*P*18*******CI~
NM1*IL*1*DOE*JOHN****MI*ABC123456789~
N3*456 OAK AVENUE~
N4*SOMEWHERE*CA*90211~
DMG*D8*19800115*M~
NM1*PR*2*AETNA*****PI*12345~
N3*PO BOX 1234~
N4*HARTFORD*CT*06101~
HL*3*2*23*0~
PAT*19~
NM1*QC*1*DOE*JANE~
N3*456 OAK AVENUE~
N4*SOMEWHERE*CA*90211~
DMG*D8*20100520*F~
CLM*PAT001*250***11:B:1*Y*A*Y*Y~
DTP*431*D8*20230610~
HI*ABK:J0690*ABF:R05.9~
NM1*82*1*SMITH*ROBERT****XX*1234567894~
PRV*PE*PXC*207Q00000X~
LX*1~
SV1*HC:99213:25*125*UN*1***1~
DTP*472*D8*20230610~
LX*2~
SV1*HC:94060*125*UN*1***1:2~
DTP*472*D8*20230610~
SE*35*0001~
GE*1*1~
IEA*1*000000001~


## 835 - Electronic Remittance Advice (5010X221A1)

### Purpose
Receive payment information from payers (equivalent to paper EOB/ERA).

### Loop Structure

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " 835 LOOP STRUCTURE "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " ISA/GS/ST - Envelope "
 " " "
 " " " " BPR - Financial Information (Payment Amount, Method) "
 " " " " TRN - Reassociation Trace Number "
 " " " " DTM - Production Date "
 " " "
 " " " " Loop 1000A - Payer Identification (N1*PR) "
 " " "" " " N3/N4/REF - Payer Address, IDs "
 " " "
 " " " " Loop 1000B - Payee Identification (N1*PE) "
 " " "" " " N3/N4/REF - Payee Address, IDs "
 " " "
 " "" " " Loop 2000 - Header Number (LX) - Repeating "
 " " "
 " "" " " Loop 2100 - Claim Payment Info (CLP) - Repeating "
 " " " " CLP - Claim Payment Information "
 " " " " CAS - Claim Level Adjustments "
 " " " " NM1 - Patient/Subscriber Name "
 " " " " MIA/MOA - Inpatient/Outpatient Adjudication "
 " " " " DTM - Claim Dates "
 " " "
 " "" " " Loop 2110 - Service Payment Info (SVC) - Repeating "
 " " " " SVC - Service Payment Information "
 " " " " DTM - Service Date "
 " " " " CAS - Service Level Adjustments "
 " " " " REF - Service References "
 " "" " " AMT - Service Amounts "
 " "
 " PLB - Provider Level Adjustments (Optional) "
 " SE/GE/IEA - Envelope Trailer "
 " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

### Key Segments

#### BPR - Financial Information
BPR*I*1500.00*C*ACH*CTX*01*999999999*DA*123456789*1234567890**01*999999999*DA*987654321*20230620~
| Element | Description | Values |
| --- | --- | --- |
| BPR01 | Transaction Handling | I=Remittance, H=Notification, P=Prenotification |
| BPR02 | Total Payment Amount | 1500.00 |
| BPR03 | Credit/Debit | C=Credit, D=Debit |
| BPR04 | Payment Method | ACH, CHK, FWT, NON |
| BPR16 | Check/EFT Date | CCYYMMDD |

#### CLP - Claim Payment Information
CLP*PAT001*1*500.00*400.00*50.00*12*PAYER123*11*1~
| Element | Description | Example |
| --- | --- | --- |
| CLP01 | Patient Control Number | PAT001 |
| CLP02 | Claim Status Code | 1=Processed Primary, 2=Processed Secondary, 3=Processed Tertiary, 4=Denied, 19=Processed Primary, Forwarded, 22=Reversal |
| CLP03 | Total Claim Charge | 500.00 |
| CLP04 | Total Claim Payment | 400.00 |
| CLP05 | Patient Responsibility | 50.00 |
| CLP06 | Claim Filing Indicator | 12=PPO, MA=Medicare A |
| CLP07 | Payer Claim Control Number | PAYER123 (ICN) |
| CLP08 | Facility Type Code | 11=Office |
| CLP09 | Claim Frequency | 1=Original |

#### CAS - Claim Adjustment Segment
CAS*CO*45*50.00*1~
CAS*PR*2*25.00*1*3*25.00*1~
| Element | Description | Values |
| --- | --- | --- |
| CAS01 | Adjustment Group | CO=Contractual, PR=Patient Resp, OA=Other, PI=Payer Initiated, CR=Correction |
| CAS02 | Reason Code (CARC) | See CARC codes |
| CAS03 | Adjustment Amount | 50.00 |
| CAS04 | Quantity | 1 |

#### SVC - Service Payment Information
SVC*HC:99213:25*125.00*100.00**1~
| Element | Description |
| --- | --- |
| SVC01 | Procedure Code (Composite) |
| SVC02 | Line Item Charge |
| SVC03 | Line Item Payment |
| SVC05 | Units Paid |

### Common CARC (Claim Adjustment Reason Codes)

| Code | Description | Group |
| --- | --- | --- |
| 1 | Deductible | PR |
| 2 | Coinsurance | PR |
| 3 | Copayment | PR |
| 4 | Procedure not covered | CO |
| 16 | Missing info | CO |
| 18 | Duplicate claim | CO |
| 22 | Coordination of benefits | OA |
| 23 | Payment adjusted - prior payer | OA |
| 29 | Time limit expired | CO |
| 45 | Charge exceeds fee schedule | CO |
| 50 | Non-covered service | CO |
| 96 | Non-covered charge | PR |
| 97 | Payment included in primary | CO |
| 109 | Not covered by this payer | CO |
| 197 | Precertification/auth denied | CO |

### Common RARC (Remittance Advice Remark Codes)

| Code | Description |
| --- | --- |
| M1 | X-ray not taken within required timeframe |
| M15 | Separately billed service/test |
| M20 | Missing/incomplete diagnosis |
| M51 | Missing/incomplete procedure code |
| MA04 | Secondary payment - COB |
| MA18 | Not covered - excluded service |
| N30 | Missing/incomplete information |
| N362 | Missing/invalid NPI |


## 270/271 - Eligibility Inquiry/Response (5010X279A1)

### 270 - Eligibility Request

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " 270 STRUCTURE "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " ISA/GS/ST - Envelope "
 " " " " BHT - Beginning of Hierarchical Transaction "
 " " " " Loop 2000A - Information Source (HL*1) - Payer "
 " " "" " " Loop 2100A - Payer Name (NM1*PR) "
 " " " " Loop 2000B - Information Receiver (HL*2) - Provider "
 " " "" " " Loop 2100B - Provider Name (NM1*1P) "
 " "" " " Loop 2000C - Subscriber (HL*3) "
 " " " " TRN - Trace Number "
 " " " " Loop 2100C - Subscriber Name (NM1*IL) "
 " " "" " " DMG - Demographics "
 " "" " " Loop 2110C - Eligibility Inquiry (EQ) "
 " " " " EQ - Service Type Code "
 " "" " " DTP - Date Range "
 " SE/GE/IEA - Envelope Trailer "
 " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

#### EQ - Eligibility Inquiry
EQ*30~
| Code | Service Type |
| --- | --- |
| 30 | Health Benefit Plan Coverage |
| 1 | Medical Care |
| 33 | Chiropractic |
| 35 | Dental Care |
| 47 | Hospital |
| 48 | Hospital - Inpatient |
| 50 | Hospital - Outpatient |
| 86 | Emergency Services |
| 88 | Pharmacy |
| UC | Urgent Care |

### 271 - Eligibility Response

Key response segments:

#### EB - Eligibility/Benefit Information
EB*1*IND*30*HM*PLAN NAME~
EB*C*IND*30**25.00~
EB*D*IND*30**500.00~
| Element | Description |
| --- | --- |
| EB01 | Eligibility Code (1=Active, 6=Inactive, 8=Pending) |
| EB02 | Coverage Level (IND=Individual, FAM=Family) |
| EB03 | Service Type Code |
| EB04 | Insurance Type Code |
| EB05 | Plan Coverage Description |


## 276/277 - Claim Status Request/Response (5010X212)

### 276 - Claim Status Request

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " 276 STRUCTURE "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " ISA/GS/ST - Envelope "
 " " " " BHT - Beginning of Hierarchical Transaction "
 " " " " Loop 2000A - Information Source (Payer) "
 " " " " Loop 2000B - Information Receiver (Provider) "
 " " " " Loop 2000C - Billing Provider "
 " "" " " Loop 2000D - Patient "
 " "" " " Loop 2200D - Claim Submitter Trace "
 " " " " TRN - Trace Number "
 " " " " REF - Claim References "
 " " " " AMT - Claim Amount "
 " "" " " DTP - Service Date "
 " SE/GE/IEA - Envelope Trailer "
 " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

### 277 - Claim Status Response

#### STC - Status Information
STC*A1:20:PR*20230620*WQ*500.00~
| Element | Description |
| --- | --- |
| STC01-1 | Claim Status Category (A1=Pending, F1=Finalized) |
| STC01-2 | Claim Status Code |
| STC01-3 | Entity Identifier |
| STC02 | Effective Date |
| STC03 | Action Code |
| STC04 | Total Claim Charge |

**Status Categories:**
| Code | Category |
| --- | --- |
| A0 | Acknowledgment - Receipt |
| A1 | Acknowledgment - Pending |
| A2 | Acknowledgment - In Process |
| A3 | Acknowledgment - Forwarded |
| A4 | Acknowledgment - Returned |
| F1 | Finalized - Payment |
| F2 | Finalized - Denial |
| F3 | Finalized - Reversal |


## PracticeForceOne EDI Implementation

### File Locations

app/com/claimsprocessing/edi/
    parsers/
        EDI835Parser.script  # ERA / remittance parser
        EDI271Parser.script  # Eligibility response
        EDI277Parser.script  # Claim status response
        EDI278Parser.script  # Auth/referral response
        EDI999Parser.script  # Functional acknowledgment
        TA1Parser.script     # Interchange acknowledgment
    generators/
        Edi837Generator.script   # 837P professional claim generator
        Edi837IGenerator.script  # 837I institutional claim generator
        Edi270Generator.script   # Eligibility request
        Edi276Generator.script   # Claim status request
        Edi278Generator.script   # Auth/referral request
        Edi835Generator.script   # 835 generator (test/mock fixtures)

# (HTTP routing for these transactions lives in util/EdiRoutes.script and
#  util/EligibilityRoutes.script; persisted via EDI_FILES / EDI_SUBMISSIONS /
#  EDI_CLAIM_SUBMISSIONS / EDI_ACKNOWLEDGMENTS / REMITTANCE_BATCHES CRUD.)

### Database Mapping

#### 837P Generation (claims ' 837)

| 837 Element | Database Field | Table |
| --- | --- | --- |
| CLM01 | claim_number | claims |
| CLM02 | total_charge | claims |
| CLM05-1 | place_of_service | claims |
| HI*ABK | principal_diagnosis | claims |
| HI*ABF | diagnosis_codes[] | claims |
| SV1 CPT | procedure_code | claim_lines |
| SV1 Amount | charge_amount | claim_lines |
| SV1 Units | units | claim_lines |
| NM1*85 | billing_provider_id | providers |
| NM1*82 | rendering_provider_id | providers |
| NM1*IL | patient_id | patients |
| NM1*PR | payer_id | payers_master |

#### 835 Parsing (835 ' payments)

| 835 Element | Database Field | Table |
| --- | --- | --- |
| BPR02 | total_amount | remittance_batches |
| BPR04 | payment_method | remittance_batches |
| TRN02 | batch_number | remittance_batches |
| CLP01 | claim_number ' claim_id | payments |
| CLP03 | total_charge | payments |
| CLP04 | paid_amount | payments |
| CLP05 | patient_responsibility | payments |
| CLP07 | payer_claim_number | payments |
| CAS | group_code, reason_code, amount | payment_adjustments |
| SVC | procedure_code, paid_amount | payment_lines |

### Clearinghouse Integration

 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " CLEARINGHOUSE INTEGRATION "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " "
 " PracticeForceOne Clearinghouse Payer "
 " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "
 " " " 837P/I " " 837 " " "
 " " EDI837 " " " " " " " " " " " " " " " > " Availity/ " " " " " " " " " > " BCBS " "
 " " Generator " " Change HC " " Aetna " "
 " " " 999/TA1 " " 999 " UHC " "
 " " " < " " " " " " " " " " " " " " " " < " " " " " " " " " etc. " "
 " " " " " " " "
 " " EDI835 " 835 " " 835 " " "
 " " Parser " < " " " " " " " " " " " " " " " " < " " " " " " " " " " "
 " "" " " " " " " " " " " " " " " " " " " "" " " " " " " " " " " " " " " "" " " " " " " " " " " "
 " "
 "" " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " " "

### Configuration

**Properties.xml settings:**
```xml
<edi>
 <sender_id>CLAIMSPROCESSING</sender_id>
 <sender_qualifier>ZZ</sender_qualifier>
 <version>005010X222A1</version>
 <production_mode>true</production_mode>

 <clearinghouse>
 <name>availity</name>
 <receiver_id>AVAILITY</receiver_id>
 <sftp_host>sftp.availity.com</sftp_host>
 <sftp_port>22</sftp_port>
 </clearinghouse>
</edi>


## Validation Rules

### 837P Validation

| Rule | Description | Severity |
| --- | --- | --- |
| REQ-001 | Patient name required | Error |
| REQ-002 | Service date required | Error |
| REQ-003 | At least one diagnosis required | Error |
| REQ-004 | Billing provider NPI required | Error |
| REQ-005 | Place of service required | Error |
| VAL-001 | NPI must be 10 digits | Error |
| VAL-002 | ICD-10 code format | Error |
| VAL-003 | CPT code format | Error |
| VAL-004 | Service date not in future | Warning |
| VAL-005 | Charge amount > 0 | Error |
| EDI-001 | Segment count matches SE01 | Error |
| EDI-002 | Control numbers sequential | Warning |

### 835 Parsing Validation

| Rule | Description | Action |
| --- | --- | --- |
| MATCH-001 | CLP01 matches claim_number | Auto-post or queue |
| MATCH-002 | Service line matches procedure | Auto-post or queue |
| AMT-001 | Payment charge | Warning |
| ADJ-001 | Valid CARC code | Log if unknown |


## Testing

### Sample Test Files

Location: `data/test/edi/`

| File | Description |
| --- | --- |
| 837P_sample_single.txt | Single claim |
| 837P_sample_batch.txt | Multiple claims |
| 835_sample_paid.txt | Full payment |
| 835_sample_partial.txt | Partial payment with adjustments |
| 835_sample_denied.txt | Denied claim |
| 271_sample_active.txt | Active coverage |
| 271_sample_inactive.txt | Inactive coverage |

### Test Scenarios

1. **837P Generation**
 - Single professional claim
 - Multiple service lines
 - Multiple modifiers
 - Secondary claim with COB
 - Corrected claim (frequency 7)

2. **835 Parsing**
 - Full payment (no adjustments)
 - Partial payment with contractual adjustment
 - Denied claim
 - Recoupment/takeback
 - Multiple claims in batch


*Document Version: 1.0*
*Last Updated: 2026-06-23*
*Standard: HIPAA X12 5010*

---

## Review Epilog - 2026-06-23

Reviewed 2026-06-23 as part of a full PracticeForceOne wiki truth-pass. Status: UPDATED.

- Classified as a reference doc (X12 5010 EDI spec). The bulk of the content (transaction structures, ISA/loop layouts, CARC/RARC codes, segment element tables, validation rules) is standards-based and evergreen; verified it carries no build numbers, MR status, deploy-path, or wikilink claims that could drift.
- Verified the implementation-specific claims against the repo: the EDI code lives under jac2024/app/com/claimsprocessing/edi/ with parsers/ and generators/ subdirs, and the DB-mapping target tables (CLAIMS, PAYERS_MASTER, REMITTANCE_BATCHES, EDI_FILES/EDI_SUBMISSIONS/EDI_CLAIM_SUBMISSIONS/EDI_ACKNOWLEDGMENTS) all exist as generated-CRUD scripts.
- Corrected the "File Locations" tree to match the actual repo layout: removed the non-existent templates/ subdir, fixed generator filenames to their real casing (Edi837Generator.script etc.), and added the parsers/generators that exist but were missing from the doc (837I, 278, 999, TA1). Refreshed the stale header (was 2026-06-05) and footer (was "January 7, 2026") dates to 2026-06-23.
- Note for founder: this guide documents EDI generation/parsing surface area. Per the claim-autopilot state, auto-submit (837 to clearinghouse) is NOT live yet (founder decision: per-practice opt-in), so the "Clearinghouse Integration" / production_mode=true config here describes the intended design, not a wired-up production flow. Left as-is since it reads as a spec, but flagging the gap.
