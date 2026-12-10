# Blockchain-Based Multi-Authority ABE Scheme for Secure Telemedicine Services

![Java](https://img.shields.io/badge/Java-8-orange)
![JSP](https://img.shields.io/badge/JSP-Web-blue)
![MySQL](https://img.shields.io/badge/MySQL-Database-blue)
![Tomcat](https://img.shields.io/badge/Apache_Tomcat-Server-yellow)
![Blockchain](https://img.shields.io/badge/Blockchain-Healthcare-green)

## Project Overview

A final-year Bachelor of Engineering project designed to improve the privacy, security and integrity of electronic health records (EHRs) in telemedicine. The system combines blockchain technology with Multi-Authority Attribute-Based Encryption (MA-ABE) concepts to support decentralized trust and fine-grained access control over sensitive healthcare information.

## Problem Statement

Traditional healthcare systems often rely on centralized storage and access management, creating risks such as unauthorized access, data tampering and single points of failure. This project explores a blockchain-based approach to secure medical information sharing among authorized healthcare stakeholders.

## Objectives

- Protect sensitive patient information through encryption and access control.
- Support attribute-based authorization involving multiple authorities.
- Improve data integrity and traceability through blockchain-based verification.
- Facilitate secure information sharing among healthcare stakeholders.
- Support accountability through auditable transactions.

## Key Features and Design Goals

- Patient and healthcare stakeholder management
- Secure electronic health record sharing
- Multi-authority attribute-based access control
- Blockchain-based hash generation and verification
- Peer verification and transaction validation
- Healthcare access auditing and traceability
- Insurance-related workflows

## Technology Stack

| Component | Technology |
|---|---|
| Programming language | Java |
| Web technologies | JSP, Servlets, HTML, CSS, JavaScript |
| Database | MySQL |
| Application server | Apache Tomcat |
| Security approach | Blockchain, hashing, MA-ABE concepts |
| Development environment | Eclipse IDE |
| Version control | Git and GitHub |

## Conceptual System Architecture

```mermaid
flowchart TD
    A[Patients and Healthcare Stakeholders] --> B[Java Web Application]
    B --> C[Authentication and Access Control]
    C --> D[Attribute Authorities]
    C --> E[Encryption and Authorization]
    E --> F[Healthcare Database]
    E --> G[Blockchain Verification and Audit]
```

## System Workflow

1. Healthcare stakeholders authenticate through the web application.
2. Access requests are evaluated against the applicable authorization policies.
3. Attribute-based access control determines whether medical information may be accessed.
4. Authorized healthcare operations interact with the database.
5. Blockchain-based verification and audit mechanisms are intended to improve integrity and accountability.

## Getting Started

### Prerequisites

- Java Development Kit (JDK 8 for the original environment)
- Eclipse IDE with enterprise Java web development support
- Apache Tomcat compatible with the project (original environment: Tomcat 8)
- MySQL Server
- Git

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/Gaurav-9850/Final-Year-Project.git
   cd Final-Year-Project
   ```

   If the repository has been renamed, use its updated clone URL.

2. Import the Java web project into Eclipse using **File > Import > Existing Projects into Workspace**.
3. Create a MySQL database and import the project's SQL schema, if provided.
4. Configure the database connection settings with your local credentials.
5. Configure Apache Tomcat in Eclipse and add the project to the server.
6. Start Tomcat and open the application's configured context path in your browser.

The exact database name, configuration file and application URL depend on the checked-in project configuration.

## Security and Privacy

This is an academic proof of concept, not a production-ready clinical system. Use synthetic patient records for demonstrations. Do not commit database credentials, private keys or real medical information. The security properties of the implementation and regulatory compliance require independent verification before real-world deployment.

## Future Enhancements

- Modernize the application using Spring Boot and REST APIs.
- Improve cryptographic implementation and key management.
- Add stronger authentication and comprehensive security testing.
- Improve scalability, interoperability and audit reporting.
- Containerize the application using Docker.

## Academic Information

- **Degree:** Bachelor of Engineering in Information Technology
- **University:** Savitribai Phule Pune University (SPPU)
- **Project type:** Final-year engineering project
- **Domain:** Blockchain, Healthcare and Information Security
- **Contributor:** Gaurav Vinod Navle

## Acknowledgements

Thanks to the project guide, faculty and team members for their guidance and contributions throughout the development of this academic project.
