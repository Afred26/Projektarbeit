#import "@local/templat-projektarbeit:0.1.18": *
#import "../../Zusatz/acronyms.typ": acronyms

#set text(hyphenate: false)

#figure(
  pdf.attach("CT Calculation EXCEL vs SECP.pdf", description:"CT Calculation Excel"),
  caption: [CT Calculation Excel],
  kind: "attachment",
  supplement: "Attachment",
  numbering: "A"
) <Excel_attach>

#figure(
  pdf.attach("SECP Exampel Calculation_IEC_CTVTDesign_Revision - 2_06-Aug-2026 11-49-15.pdf", description: "SECP Output Report"),
  caption: [SECP Output Report],
  kind: "attachment",
  supplement: "Attachment",
  numbering: "A"
) <SECP_attach>

#figure(
  pdf.attach("RET670_S26_Requirements.pdf", description: "RET670 Application manual Section 26 Requirements"),
  caption: [RET670 Requirements #cite(<RET670_Application_Manual>)],
  kind: "attachment",
  supplement: "Attachment",
  numbering: "A"
) <RET670>

#figure(
  pdf.attach("RED670_S26_Requirements.pdf", description: "RED670 Application manual Section 26 Requirements"),
  caption: [RED670 Requirements #cite(<RED670_Application_Manual>)],
  kind: "attachment",
  supplement: "Attachment",
  numbering: "A"
) <RED670>

#figure(
  pdf.attach("REF650_S22_Requirements.pdf", description: "REF650 Technical guide Section 22 Requirements"),
  caption: [REF650 Requirements #cite(<REF650_Technical_Guide>)],
  kind: "attachment",
  supplement: "Attachment",
  numbering: "A"
) <REF650>

#figure(
  pdf.attach("REF630_S4_Requirements.pdf", description: "REF630 Application manual Section 4 Requirements"),
  caption: [REF630 Requirements #cite(<REF630_manual>)],
  kind: "attachment",
  supplement: "Attachment",
  numbering: "A"
) <REF630>

#figure(
  pdf.attach("SECP User Manual.pdf", description: "SECP User Manual"),
  caption: [SECP User Manual #cite(<SECP_User_Manual>)],
  kind: "attachment",
  supplement: "Attachment",
  numbering: "A"
) <SECP_User_Manua>
