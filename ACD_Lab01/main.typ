#import "fhj-iee-template.typ": *
#import "helpers/lib.typ": *

// ==========================================================
// USER CONFIGURATION
// ==========================================================

#show: doc => fhj-iee-template(
  // Metadata
  title: "Active Band Pass Filter",
  subtitle: "Analog Circuit Design",
  authors: (
    "Lucas Fink",
  ),
  program: PROGRAM_EEM,
  semester: "WS2026",
  language: "en",
  doc-type: "report",
  show-list-of: (), // Options: "figures", "tables", "equations", "listings", "glossary"
  // date: datetime(year: 2026, month: 10, day: 16),

  // Toggle optional report chapters (Order: Resources -> Instruments -> AI Usage -> Signatures -> Appendix)
  show-resources: false,
  show-instruments: true,
  show-ai-usage: false,
  show-appendix: true,

  doc,
)

#import "@preview/lilaq:0.6.0" as lq
#import "@preview/zap:0.6.0"

// Main Exercise Chapters
#include "chapters/01_task_description.typ"
#include "chapters/02_schematic.typ"
#include "chapters/03_calculations.typ"
#include "chapters/04_tables.typ"
#include "chapters/05_diagrams.typ"
#include "chapters/06_discussion.typ"