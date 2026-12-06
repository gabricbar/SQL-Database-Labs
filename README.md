# SQL Database Labs

Academic laboratory exercises for Introduction to Software Engineering and Information Systems I (IISSI I), University of Seville.

## Overview

Three SQL submissions modelling a simplified university information system with faculties, rooms and workers.

## Contents

| File | Focus |
| --- | --- |
| `01_schema_and_sample_data.sql` | Relational schema, primary and foreign keys, constraints and sample inserts |
| `02_queries.sql` | Joins, grouping, aggregate functions, filtering and ordering |
| `03_routines_and_triggers.sql` | Stored functions, procedures, updates, deletes and business-rule triggers |

The schema has three related tables: `facultades`, `aulas` and `trabajadores`. The third lab defines three stored functions, two procedures and six triggers.

## Usage

The scripts use MariaDB-style SQL (including `CREATE OR REPLACE` routines and triggers). Use a new disposable database in a MariaDB client. Inspect and run the first script, then the second. Run the third script section by section: it includes data-changing operations and intentional constraint-violation examples. Do not execute against an existing database; the first script drops tables of the same names.

## Data and current status

Worker names, identifiers, emails, ages, salaries and associated example records were replaced with synthetic values for this portfolio edition. An identifying room name and personal details in trigger examples were also replaced. Other institutional labels and counts are illustrative lab data, not verified statistics. The original SQL logic and Spanish comments are retained. The scripts have not been validated against a live database in this edition. Some routines and constraints contain known issues, including a NULL comparison and an inconsistent column name in a deletion procedure. The third script includes examples designed to fail; no claim of full execution correctness is made.
