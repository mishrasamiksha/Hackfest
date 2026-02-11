# 5-Minute Project Demo Script & PowerPoint Content

## 🎯 Demo Script - Complete End-to-End Flow

### **Pre-Demo Setup (30 seconds before)**
- Have all services running: API Gateway (8080), Auth Service (8082), Record Service (8081)
- Browser tab with Okta login ready
- Postman/API tool ready with prepared requests
- Document file ready for upload (PDF/Word)

---

### **DEMO FLOW (5 minutes total)**

#### **⏱️ 0:00 - 0:30 | Welcome & Overview (30 seconds)**
> **SHOW**: Architecture diagram slide
> 
> **SAY**: 
> - "Today I'll demonstrate our complete microservices-based record management system"
> - "End-to-end flow: Login → Create → View → Edit → Download"
> - "Built with Spring Boot, secured with Okta, fully containerized"

#### **⏱️ 0:30 - 1:30 | Authentication Flow (1 minute)**
> **SHOW**: Browser → Okta login page
> 
> **SAY**: "First, user authentication through Okta"
> 
> **DO**: 
> 1. Navigate to application URL (localhost:8080)
> 2. Click login → Redirect to Okta
> 3. Enter credentials → Get redirected back
> 4. **SHOW**: JWT token in browser/Postman
> 
> **SAY**: "JWT token contains user roles - API Gateway validates every request"

#### **⏱️ 1:30 - 2:30 | Create Record + Attachment (1 minute)**
> **SHOW**: API request in Postman/tool
> 
> **SAY**: "Now creating a new record with document attachment"
> 
> **DO**:
> 1. **SHOW**: POST /api/records/with-documents endpoint
> 2. **HIGHLIGHT**: Multipart form data:
>    - JSON metadata (title, classification, etc.)
>    - File attachment (PDF/Word)
> 3. **EXECUTE**: Send request
> 4. **SHOW**: Success response with record ID
> 
> **SAY**: "Single API call creates record AND stores attachment"

#### **⏱️ 2:30 - 3:30 | View Record Details (1 minute)**
> **SHOW**: Record detail API response
> 
> **SAY**: "Retrieving complete record information"
> 
> **DO**:
> 1. **EXECUTE**: GET /api/records/{recordId}/details
> 2. **HIGHLIGHT**: Response shows:
>    - Complete record metadata
>    - `hasAttachment: true` flag
>    - Document information
> 3. **SHOW**: Clean JSON structure
> 
> **SAY**: "API tells frontend exactly what's available - no guessing"

#### **⏱️ 3:30 - 4:15 | Download & Preview (45 seconds)**
> **SHOW**: File download in action
> 
> **SAY**: "Seamless document access"
> 
> **DO**:
> 1. **EXECUTE**: GET /api/records/{recordId}/attachment
> 2. **SHOW**: File downloads immediately
> 3. **OPEN**: Downloaded file (PDF opens in viewer)
> 
> **SAY**: "Backend automatically handles content types and disposition"

#### **⏱️ 4:15 - 5:00 | Edit & Error Handling (45 seconds)**
> **SHOW**: Edit functionality + error scenarios
> 
> **SAY**: "Robust edit capabilities with smart error handling"
> 
> **DO**:
> 1. **SHOW**: PUT /api/records/{recordId} endpoint
> 2. **DEMO**: Edit record title/description
> 3. **HIGHLIGHT**: Optional new attachment
> 4. **SHOW**: Error handling (try accessing non-existent record)
> 
> **SAY**: "No 404s on missing attachments - graceful degradation"

---

## 📊 PowerPoint Slide Content

### **Slide 1: Title & Objective**
**Title**: Spring Boot Microservices - Records Management Demo

**Content**:
• End-to-end record lifecycle demonstration
• Secure authentication with Okta integration
• Document storage and retrieval capabilities
• Microservices architecture in action

---

### **Slide 2: High-Level Architecture**
**Title**: System Architecture Overview

**Content**:
• **Frontend** → **API Gateway** (8080) → **Microservices**
• **Auth0/Okta**: Identity provider + JWT tokens
• **Auth Service** (8082): Token validation & claims
• **Record Service** (8081): CRUD + document storage  
• **Database Service** (8083): Centralized DB config
• **File Storage**: Configurable document repository

---

### **Slide 3: Authentication Flow**
**Title**: Secure Access & Authorization

**Content**:
• User logs in via **Okta OIDC**
• JWT token issued with **roles & claims**
• API Gateway **validates every request**
• Role-based access control:
  - `ADMIN`: Full access
  - `RECORDS_WRITE`: Create/edit records
  - `RECORDS_READ`: View-only access

---

### **Slide 4: Record Lifecycle**
**Title**: Complete Record Management

**Content**:
• **Create**: Record + attachment in single API call
• **View**: Complete metadata + document availability
• **Edit**: Update fields + optional new attachment
• **Download**: Direct file access with preview support
• **Search**: Filter by classification, date, author

---

### **Slide 5: Key Technical Highlights**
**Title**: Robust Implementation Features

**Content**:
• **Smart Error Handling**: No 404s on missing attachments
• **Multipart Upload**: Efficient file + metadata processing
• **Content Type Detection**: Automatic file type handling
• **Graceful Degradation**: Apps work even if documents unavailable
• **Role-Based Security**: JWT claims drive access control
• **Reactive Gateway**: Non-blocking request routing

---

### **Slide 6: Business Value & Next Steps**
**Title**: Impact & Future Roadmap

**Content**:
• **Immediate Value**: Secure, scalable record management
• **Developer Experience**: Clean APIs, comprehensive error handling  
• **Operational Excellence**: Containerized, cloud-ready
• **Next Steps**: 
  - Frontend UI implementation
  - Advanced search capabilities
  - Audit trail & versioning
  - Multi-tenant support

---

## 🎬 Demo Tips & Preparation

### **Technical Preparation**
1. **Start all services**: `docker-compose up -d`
2. **Verify health**: Check all service endpoints respond
3. **Prepare test data**: Have sample PDF/Word files ready
4. **Browser setup**: Clear cache, have Okta login page bookmarked
5. **API tool**: Pre-configure Postman with environment variables

### **Presentation Tips**
- **Keep moving**: Don't dwell on technical details
- **Visual focus**: Show actual responses, not just code
- **Error demo**: Briefly show error handling works
- **Audience engagement**: Ask "Any questions?" between major sections
- **Backup plan**: Have screenshots ready if live demo fails

### **Key Messages to Emphasize**
✅ **Complete solution** - Not just CRUD, but full document lifecycle
✅ **Production-ready** - Security, error handling, scalability built-in  
✅ **Developer-friendly** - Clean APIs, good documentation
✅ **Business-focused** - Solves real document management problems

---

## 📝 Demo Script Cheat Sheet

| Time | Action | Key Point |
|------|--------|-----------|
| 0:30 | Login via Okta | "Security first approach" |
| 1:30 | Create with attachment | "Single API call efficiency" |  
| 2:30 | View record details | "Rich metadata + availability" |
| 3:30 | Download document | "Seamless file access" |
| 4:15 | Edit + error handling | "Robust error management" |
| 5:00 | Wrap-up | "Production-ready solution" |

**Remember**: Keep it simple, visual, and focused on WHY this matters to the business!