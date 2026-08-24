#import "@local/templat-projektarbeit:0.1.18": *
#import "../../Zusatz/acronyms.typ": acronyms
#set text(hyphenate: false)

= The #acr("SECP") Global #acr("CT") Calculation Process

This chapter describes the current #acr("SECP") Global process for #acr("CT") calculations: The overall application, the #acr("CT") calculation workflow, the protection functions covered and the generation and content of the calculation reports. The description is limited to the functionality documented in the #acr("SECP") user manual and the structure observed in the available calculation reports.

== Overview of #acr("SECP") Global

#acr("SECP") is an offline application combining several substation engineering calculation modules, including conductor design and loading, lightning protection, #acr("CT") and #acr("VT") adequacy checks, battery and charger sizing, auxiliary transformer sizing and neutral grounding resistor sizing, with support for both SI and Imperial units. #acr("CT") calculations form part of the combined #acr("CT") and #acrs("VT") adequacy check module, which assesses the suitability of instrument transformers for selected protection or metering applications.

Within this module, #acr("CT") data are organised in a hierarchy of scenario, bay, #acr("CT") core, application and #acr("CT") tap: Up to five scenarios (representing voltage levels) per substation, up to 25 bays per scenario, up to six cores per protection #acr("CT") (twelve for iteration and cross verification) and up to three applications per core. The generated reports reproduce this hierarchy, presenting project and document information followed by scenario, bay, core, application, input data, calculation steps and the final adequacy result.

== #acr("CT") Calculation Workflow

For the purpose of this work, #acr("SECP") is treated as a black-box engineering calculation tool. The internal implementation of the calculation algorithms is not available. Consequently, the assessment focuses on the engineering quantities entered into the #acr("CT") adequacy check module and the resulting calculations, adequacy decisions and generated reports.

A calculation is organised within a hierarchy of scenario, bay, #acr("CT") core, application and #acr("CT") tap. The example project used in this work contains line differential and transformer differential protection bays at the 220 kV, 150 kV and 33 kV voltage levels, together with an overcurrent protection application at 220 kV. These applications correspond to the three planning cases examined in the assessment.

Each core is assigned a protection application that determines the application-specific inputs and the corresponding adequacy check. @SECP shows the relay input window for the RED670 line differential application. The header identifies the selected core, application and relay type. The inputs are grouped into relay data, #acr("CT") data and cable data.

#figure(
  caption: [Relay input window for line differential protection with the RED670 in the #acr("CT") adequacy check module of #acr("SECP") Global],
  image("../../Bilder/main/Screenshot SECP.png"),
)<SECP>

The relay inputs contain the application-specific fault current quantities, time constants and configuration settings required for the selected protection function. The #acr("CT") inputs define the transformer characteristics, including rated primary and secondary current, accuracy limit factor and rated output. The cable inputs describe the secondary circuit between the #acr("CT") and the protection relay through conductor properties, cable length and the number of runs.

Based on these inputs, #acr("SECP") determines the secondary circuit characteristics and evaluates the protection-specific adequacy criteria. The reported output comprises intermediate calculation results, the required #acr("CT") performance, the available #acr("CT") capability and the resulting suitability decision. These quantities form the basis of the independent reference calculation in @model and the subsequent assessment presented in @assessment.

The module supports CT checks for seven application categories:
Overcurrent, line differential, transformer differential, high- or low-impedance busbar, distance, high- or low-impedance transformer restricted earth fault and metering, with up to three applications per core.

The present assessment focuses on transformer differential protection, line differential protection and overcurrent protection. For the overcurrent planning case, the required REF650 application is not selectable in SECP. This limitation is examined as part of the coverage assessment in @assesment_RQ3.

Since the adequacy criteria depend on the selected protection function and the secondary circuit parameters, any error in the processing of an input quantity propagates through the calculation chain and can influence the reported requirement and adequacy verdict. The traceability and correctness of this input-output relationship are therefore central aspects of the evaluation performed in this work.

//== Functions Covered by #acr("SECP")

//The module supports #acr("CT") checks for seven application categories: Overcurrent, line differential, transformer differential, high- or low-impedance busbar, distance, high- or low-impedance transformer restricted earth fault and metering, with up to three applications per core. The supplied reports provide direct examples for overcurrent and transformer differential protection. The REF650 required for the overcurrent planning case is not selectable. This gap is examined in @assessment.

== Generation of Calculation Reports <Reports>

#acr("SECP") generates standardised reports as editable Microsoft Word files. A report contains the input data, calculation steps, formulae and results. The complete example report used in this work is provided in @SECP_attach. The report follows a consistent structure: Cover page and table of contents, project and document information, the referenced standards and nomenclature, then the calculation organised by scenario, bay, core, application and tap. Each application closes with a summary that consolidates the principal #acr("CT") data and results (currents, class, #acr("ALF"), proposed and calculated knee point voltages, burden and adequacy).
