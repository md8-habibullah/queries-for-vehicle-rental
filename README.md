# Vehicle Rental System - Database Design and SQL Queries

## Overview
This project is a simplified Vehicle Rental System database designed to manage users, vehicles, and booking records. It focuses on demonstrating foundational database concepts including Entity-Relationship Diagram (ERD) design, table relationships (1:1, 1:M, M:1), and complex SQL querying techniques such as JOINs, subqueries, and aggregations.

## Database Schema
The system is built upon three primary entities:

1. Users: Stores account information for both Admins and Customers, including names, unique emails, and contact details.
2. Vehicles: Manages the inventory of rental units (cars, bikes, trucks) with attributes for registration numbers, rental pricing, and availability status.
3. Bookings: Facilitates the rental process by linking users to specific vehicles, tracking rental durations, costs, and status updates.

## Key SQL Implementation
The project includes a series of SQL queries designed to extract meaningful insights from the data:

1. Relational Data Retrieval: Utilizing INNER JOINs to combine booking records with customer and vehicle identifiers.
2. Exclusion Logic: Implementing NOT EXISTS to identify inventory assets that have never been utilized in a booking.
3. Conditional Filtering: Using WHERE clauses to filter assets based on specific types and real-time availability.
4. Data Aggregation: Using GROUP BY and HAVING clauses to identify high-performing assets with more than two bookings.

## Technologies Used
- Database: PostgreSQL
- Database Design: Lucidchart / drawSQL
- Tooling: Beekeeper Studio

## Project Structure
- queries.sql: Contains the Data Definition Language (DDL) for table creation, sample data insertion, and all required assignment queries.
- README.md: Project documentation and overview.

## Submission Details
- GitHub Link: https://github.com/md8-habibullah/queries-for-vehicle-rental.git
- ERD Link: https://drawsql.app/teams/habibullah-1/diagrams/vehicle-rental-system
