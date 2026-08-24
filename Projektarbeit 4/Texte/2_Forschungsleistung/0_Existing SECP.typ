#import "@local/templat-projektarbeit:0.1.18": *
#import "../../Zusatz/acronyms.typ": acronyms
#set text(hyphenate: false)

= The #acr("SECP") Global #acr("CT") Calculation Process

This chapter describes the current #acr("SECP") Global process for #acr("CT") calculations: The overall application, the #acr("CT") calculation workflow, the protection functions covered and the generation and content of the calculation reports. The description is limited to the functionality documented in the #acr("SECP") user manual and the structure observed in the available calculation reports.

== Overview of #acr("SECP") Global

#acr("SECP") is an offline application combining several substation engineering calculation modules, including conductor design and loading, lightning protection, #acr("CT") and #acr("VT") adequacy checks, battery and charger sizing, auxiliary transformer sizing and neutral grounding resistor sizing, with support for both SI and Imperial units. #acr("CT") calculations form part of the combined #acr("CT") and #acrs("VT") adequacy check module, which assesses the suitability of instrument transformers for selected protection or metering applications.

Within this module, #acr("CT") data are organised in a hierarchy of scenario, bay, #acr("CT") core, application and #acr("CT") tap: Up to five scenarios (representing voltage levels) per substation, up to 25 bays per scenario, up to six cores per protection #acr("CT") (twelve for iteration and cross verification) and up to three applications per core. The generated reports reproduce this hierarchy, presenting project and document information followed by scenario, bay, core, application, input data, calculation steps and the final adequacy result.

== #acr("CT") Calculation Workflow

A calculation begins with a new or reused #acr("SECP") project, to which general project and document information is assigned, including identifiers, substation and customer data, voltage level, revision and the responsible persons. Each scenario contains the general system data and is subdivided into bays and #acr("CT") cores. In the example project, this hierarchy comprises line differential and transformer differential bays at the 220 kV, 150 kV and 33 kV levels, as well as overcurrent protection at 220 kV, corresponding to the three application cases examined in this work. 

Each core is assigned a protection application that determines the application specific input fields and the subsequent calculation sequence. @SECP shows the resulting relay input window for the example project, here for 150 kV, core 1, RED670 line differential protection. The header identifies the core, the application and the relay make and model. The window groups the inputs into three sections: The relay input data with the application specific fault currents, the primary time constant and the configuration settings, the #acr("CT") input data listing rated primary and secondary current, accuracy limit factor and rated output per tap, and the loop cable data describing the secondary wiring between #acr("CT") and relay.

#figure( caption: [Relay input window for line differential protection with the RED670 in the #acr("CT") adequacy check module of #acr("SECP") Global],
  image("../../Bilder/main/Screenshot SECP.png"),
)<SECP>

The calculation starts with the project and system data, followed by the #acr("CT"), cable and relay parameters. Based on these inputs, #acr("SECP") determines the secondary loop resistance and performs the calculation required for the selected protection function. The required #acr("CT") performance is then compared with the available #acr("CT") capability to obtain the final suitability decision.

Each calculation stage depends on the results of the preceding stage, so an error in the processing of an input quantity, such as the secondary cable resistance, propagates through the application specific calculation and affects the reported #acr("CT") requirement.

The core and #acr("CT") inputs comprise the cable data, including conductor type, cross section, direct current resistance, cable length and number of runs, as well as the relay manufacturer, model and burden. The #acr("CT") data include the rated primary and secondary currents, secondary winding resistance, rated output and accuracy limit factor. Application specific parameters are added according to the selected protection function. These quantities correspond to the sections of the relay input window in @SECP, where the application specific relay data, the per tap #acr("CT") data and the loop cable data are entered separately for each core.

== Functions Covered by #acr("SECP")

The module supports #acr("CT") checks for seven application categories: Overcurrent, line differential, transformer differential, high- or low-impedance busbar, distance, high- or low-impedance transformer restricted earth fault and metering, with up to three applications per core. The supplied reports provide direct examples for overcurrent and transformer differential protection. The REF650 required for the overcurrent planning case is not selectable. This gap is examined in @assessment.

== Generation of Calculation Reports <Reports>

#acr("SECP") generates standardised reports as editable Microsoft Word files. A report contains the input data, calculation steps, formulae and results. The complete example report used in this work is provided in @SECP_attach. The report follows a consistent structure: Cover page and table of contents, project and document information, the referenced standards and nomenclature, then the calculation organised by scenario, bay, core, application and tap. Each application closes with a summary that consolidates the principal #acr("CT") data and results (currents, class, #acr("ALF"), proposed and calculated knee point voltages, burden and adequacy).
