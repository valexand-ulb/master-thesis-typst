#import "@preview/basic-report:0.2.0": *

#let GLOBAL_TEXT_SIZE = 11pt

// Définition des couleurs et styles pour réutilisation
#let def-color = rgb("#236890")
#let link-icon-size = 1
#let code-text-size = 8pt
#let code-text-size-block = 7pt
#let light-fill = def-color.lighten(95%)
#let lighter-fill = def-color.lighten(99%)
#let header-fill = def-color.lighten(85%)
#let inline-code-fill = def-color.lighten(90%)
#let strong-color = def-color.lighten(20%)

// terms = block for definition

#show terms.item: it => {
  // list of pair of colors, the color at index 1 is lighter
  let bcolors = (
                  (header-fill,light-fill), // purple
                  (rgb("#D0F1BF"), rgb("#EDFFE4")), // green
                  (rgb("#FDD26E"), rgb("#FFE19A")), // yellow
                  (rgb("#DB7F67"), rgb("#FFCFC3")), // red
                )          
  let f = it.term.text.at(0)
  
  let bcolor = bcolors.at(0)
  let btext = it.term.text
  if f == "1" {
    bcolor = bcolors.at(1)
    btext = btext.slice(2)
  } else if f == "2" {
    bcolor = bcolors.at(2)
    btext = btext.slice(2)
  } else if f == "3" {
    bcolor = bcolors.at(3)
    btext = btext.slice(2)
  } else if f == "4" {
    bcolor = bcolors.at(0)
    btext = btext.slice(2)
  } else {
    bcolor = bcolors.at(0)
  }
  set block(width: 100%, inset: 5pt)
  btext = text[#btext]
  stack(
    block(fill: bcolor.at(0), radius: (top: 0.2em, bottom: 0.0cm), strong(btext)),
    block(fill: bcolor.at(1), radius: (top: 0cm, bottom: 0.2em), it.description),
  )
}

// todo

#let todo(body, inline : false) = {
  if (inline){
     text(fill: red)[#emoji.warning #body]
  }
  else {
    box()[#text(fill: red, size: 50pt)[#body]]
  }
}

#let idea(body, inline : false) = {
  if (inline){
     text(fill: purple)[#emoji.lightbulb #body]
  }
  else {
    box()[#text(fill: purple, size: 50pt)[#body]]
  }
}


// Formatage des liens avec icônes spécifiques
#show link: it => context {
  if type(it.dest) == str {
    if it.dest.starts-with("https://gitlab.cylab.be/") {
      grid(
        columns: (auto, auto),
        image("assets/icons/gitlab-logo.svg", height: 11pt),
        [#h(3pt) *#it*]
      )
    } else if it.dest.starts-with("https://github.com/") {
      grid(
        columns: (auto, auto),
        image("assets/icons/github-mark.svg", height: 11pt),
        [#h(3pt) *#it*]
      )
    } else if it.dest.starts-with("https://drive.google.com/") {
      grid(
        columns: (auto, auto),
        image("assets/icons/gdrive.png", height: 11pt),
        [#h(3pt) *#it*]
      )
    } else if it.dest.starts-with("http") {
      [#text(measure(it.body).height * link-icon-size)[🌐] *#it*]
    } else {
      it
    }
  } else {
    it
  }
}

// Style pour les blocs de code
#show raw.where(block: true): it => {
  block(
    fill: light-fill,
    radius: 0.5em,
    inset: 8pt
  )[#text(size: code-text-size-block, it)]
}

// Style pour le code en ligne
#show raw.where(block: false): it => {
  box(
    fill: inline-code-fill,
    inset: 2pt,
    radius: 1pt,
    baseline: 1pt
  )[#text(size: code-text-size, it)]
}

// Configuration des tableaux
#set table(
  inset: 5pt,
  align: (x, y) => if x > 0 { center + horizon } else { left },
  fill: (col, row) => {
    if row == 0 {
      if col == 0 { none } else { header-fill }
    } else if calc.odd(row) {
      light-fill
    } else {
      lighter-fill
    }
  },
  stroke: none
)

// Style pour les en-têtes de tableau et le texte en gras
#show table.cell.where(y: 0): strong
#show strong: set text(strong-color)

#show: it => basic-report(
  doc-title: "Using Knowledge Graph Comparison Algorithms for APT Detection from Logs and CTI Sources",
  //doc-category : "Internship Report",
  author: "Vinovrski Alexandre",
  affiliation: "ULB - Cylab - RMA",
  logo: image("assets/ulb.png", width: 6cm),
  // <a href="https://www.flaticon.com/free-icons/aerospace" title="aerospace icons">Aerospace icons created by gravisio - Flaticon</a>
  show-outline : true,
  language: "en",
  compact-mode: false,
  heading-color : def-color,
  heading-font : "Source Sans Pro",
  it
)


// Constant for master thesis template at ULB
// Tableau issus du template LaTeX fourni par l'ULB pour le master thesis en cybersécurité. 
// Notre master thesis se base sur ces valeurs pour correspondre au même format de thèse.
// 
// | Élément                        |                                                        Valeur |
// | ------------------------------ | ------------------------------------------------------------: |
// | Marges (pages normales) top    |                                                      2.5 cm   |
// | Marges (pages normales) bottom |                                                     2.25 cm   |
// | Marges (pages normales) left   |                                                      3.0 cm   |
// | Marges (pages normales) right  |                                                      3.0 cm   |
// | Page de titre (temporaires)    |          left=1.8 cm, right=1.8 cm, top=1.0 cm, bottom=1.0 cm |
// | Abstract (temporaires)         |         top=2.0 cm, bottom=2.0 cm, inner=3.0 cm, outer=3.0 cm |
// | Taille de police (document)    |   11 pt   (par défaut, sauf si `\documentclass` réel diffère) |
// | Taille police (titre page)     |         12 pt   ciblé (`\fontsize{12}{16}` dans `\maketitle`) |
// | Interligne global              |                                                1.0 (simple)   |
// | Interligne préface             |                                    1.1   (`\setstretch{1.1}`) |
// | Espacement entre paragraphes   |                              0 pt   (valeur par défaut LaTeX) |
// | Indentation des paragraphes    |                            par défaut   (typique de `report`) |
//
// SOURCES : 
// https://docs.google.com/presentation/d/1netzbVuA_6SSueuISigPa-KbD2fRnym7i_s4VrlpDJA/edit?slide=id.g60bdcec968_7_75#slide=id.g60bdcec968_7_75
// https://www.overleaf.com/latex/templates/master-in-cybersecurity-be-thesis-template-ulb-unamur-ucl-he2b-slash-esi-helb-erm/ypmhcxmmtgkn


#set text(size : GLOBAL_TEXT_SIZE)
#set page(margin: (left : 3.5cm, right : 2.5cm, top : 2.5cm, bottom : 2.25cm))
#set par(
    justify: true,
    leading: 0.75em,
    spacing: 1.5*GLOBAL_TEXT_SIZE,
    first-line-indent: 0em,
)

#heading(level:1, numbering: none)[Abstract]
APTs represent one of the major challenges in modern cybersecurity. Conducted by skilled actors, these attacks are characterized by their complexity, stealth, and prolonged duration. In a context where complete prevention of compromises is unrealistic, the ability to effectively detect and analyze malicious behaviors from large volumes of system logs becomes essential.

This master thesis explores the use of Knowledge Graphs as a means to represent and analyze APT behaviors derived from both CTI sources and operational logs. Based on recognized standards such as STIX 2.1, MITRE ATT&CK, and MISP, a knowledge base is constructed to model known attack campaigns, threat actors, indicators of compromise, and recognized processes. In parallel, logs from network and host sources (Squid and Sysmon) are transformed, using a rule-based approach, into graphs structurally compatible with those derived from CTI.

A comprehensive methodological framework is proposed to compare these graphs using embedding techniques, combining semantic analysis (Word2Vec) and structural analysis (Node2Vec). Multiple similarity metrics are evaluated to identify correspondences between observed activities and documented APT behaviors. Experimental results demonstrate that this approach enables the distinction of logs related to malicious activities from normal logs, while highlighting the respective strengths and limitations of semantic and topological comparisons.

This master thesis tends to demonstrate that APT detection through embedding comparison from graph-trained algorithms yields better results when these algorithms focus on semantics rather than structure. In the case of Word2Vec, this is primarily reflected by higher cosine similarity scores when comparing a CTI knowledge base against a log graph demonstrating APT infection, and lower scores when compared against a graph derived from benign logs. Conversely, the comparison scores between two Node2Vec-derived embeddings remain unchanged, indicating identical structure but revealing a failure in APT detection.


#pagebreak()
#heading(level:1, numbering: none)[Foreword & Acknowledgement]

#heading(level:2, numbering: none, outlined: false)[A word on AI]
This master's thesis was written mainly by the author, but due to a lack of English written skills, LLMs were used for the following purposes:
- spelling correction
- slight rephrasing of the English text to bring it closer to scientific literature.

No ideas or pieces of text were generated solely by AI. The text was first written by the author, sometimes rephrased by AI, and finally corrected one last time by the author. 



#heading(level:2, numbering: none, outlined: false)[A word on the template]

This master thesis has been prepared without using the original LaTeX template provided by the Université Libre de Bruxelles. However, it strictly adheres to the established standards regarding font size, line spacing, and page margins in order to comply with the page and word count requirements set by the university authorities.

The decision to deviate from the official template stems from several considerations. Firstly, there is a principled disagreement with the Overleaf platform, which no longer allows students to compile their projects without time restrictions unless they purchase a subscription. Additionally, concerns arose regarding modifications to their privacy policy @overleafPrivacyTerms that permit the training of AI models when users provide consent. Finally, this choice reflects a willingness to support a newer language similar to LaTeX which is lighter regarding syntax and libraries and compiles more efficiently.

It is undeniable that LaTeX remains the foundation of the vast majority of modern scientific publications, and there is no intention here to question its importance. However, Typst represents an emerging alternative that has been adopted by several universities alongside LaTeX for the preparation of academic documents of this nature.

The source code for this document and the template it uses are available on the author's GitHub repository, referenced in #link(<appendix-b>)[Appendix B].

#heading(level:2, numbering: none, outlined: false)[Acknowledgement]
I would like to express my sincere gratitude primarily to Mr. Georgi Nikolov, Mr. Khaled Rahal, and Mr. Thibault Debatty for their invaluable support, assistance, and the opportunity to pursue this master thesis following my internship at the Cylab of the Royal Military Academy. I am also profoundly grateful to my family, friends, and loved ones, without whose support this journey would have been far more challenging.

#pagebreak()
#heading(level:1, numbering: none)[List of Abbreviations]

#columns(2)[
- *ANSSI* : National Agency for the Security of Information Systems
- *API* : Application Programming Interface
- *APOC* : Awesome Procedures On Cypher
- *APT* : Advanced Persistent Threat
- *ArangoDB* : Multi-model Graph Database
- *ATT&CK* : Adversarial Tactics, Techniques, and Common Knowledge
- *BERT* : Bidirectional Encoder Representations from Transformers
- *CAPEC* : Common Attack Pattern Enumeration and Classification
- *CBOW* : Continuous Bag Of Words
- *CKG* : Cybersecurity Knowledge Graph
- *CSV* : Comma-Separated Values
- *CTI* : Cyber Threat Intelligence
- *CVE* : Common Vulnerabilities and Exposures
- *CWE* : Common Weakness Enumeration
- *Cypher* : Graph Query Language for Neo4j
- *DDoS* : Distributed Denial of Service
- *DeepWalk* : Random-walk-based graph embedding algorithm
- *DL* : Deep Learning
- *Docker* : Containerization Platform
- *EDR* : Endpoint Detection and Response
- *ELK* : Elasticsearch, Logstash, Kibana
- *ENISA* : European Union Agency for Cybersecurity
- *GDS* : Graph Data Science
- *GNN* : Graph Neural Network
- *GraphSAGE* : Graph Sample and Aggregate algorithm
- *IDS* : Intrusion Detection System
- *IoC* : Indicator of Compromise
- *IPS* : Intrusion Prevention System
- *JSON* : JavaScript Object Notation
- *KEPLER* : Knowledge Embedding and Pre-trained Language Representation
- *KG* : Knowledge Graph
- *KG-BERT* : Knowledge Graph Bidirectional Encoder Representations from Transformers
- *MITM* : Man-In-The-Middle
- *MITRE* : Massachusetts Institute of Technology Research and Engineering (MITRE Corporation)
- *MISP* : Malware Information Sharing Platform
- *ML* : Machine Learning
- *Neo4j* : Graph Database Management System
- *NER* : Named Entity Recognition
- *NIST* : National Institute of Standards and Technology
- *NLP* : Natural Language Processing
- *Node2Vec* : Node-to-Vector graph embedding algorithm
- *OWL* : Web Ontology Language
- *RAT* : Remote Access Trojan
- *RDF* : Resource Description Framework
- *RedisGraph* : Graph database module for Redis
- *SDO* : STIX Defined Object
- *SIEM* : Security Information and Event Management
- *SOC* : Security Operations Center
- *SPARQL* : SPARQL Protocol and RDF Query Language
- *STIX* : Structured Threat Information Expression
- *SVD* : Single Value Decomposition
- *Sysmon* : System Monitor
- *TAXII* : Trusted Automated eXchange of Intelligence Information
- *TTP* : Tactics, Techniques, and Procedures
- *Word2Vec* : Word-to-Vector embedding algorithm
- *XML* : eXtensible Markup Language
- *XDR* : Extended Detection and Response
]

#pagebreak()
= Introduction
== Context
Advanced Persistent Threats refer to malicious actors that are often state-sponsored and who conduct highly sophisticated attack campaigns that can unfold over months or even years while maintaining a high level of stealth. Beyond the challenges of securing, maintaining, and implementing systems and architectures, organizations must also contend with inherent vulnerabilities in the hardware and software components they rely on. Furthermore, APTs frequently employ new or in-house developed programs and tools for which no existing detection signatures or known identification methods are available. In this context, the idea of fully preventing large-scale cyber-attacks becomes unrealistic @Resilience-app14052116. The preferred approach now focuses on mitigation : since compromise is inevitable, the priority shifts to the ability to detect, respond, recover and adapt effectively.

From this perspective, logging systems have become essential and ubiquitous components of network infrastructures. However, these systems generate massive volumes of data, often thousands of lines per hour, and frequently trigger hundreds of alerts, a significant portion of which turn out to be false positives. The integration of AI-based detection tools has further complicated this challenge. While AI tools are designed to enhance threat detection, they inevitably generate additional false positives. The lack of sufficient explainability in AI-driven detections makes it difficult for analysts to quickly discern correct from incorrect alerts. In a setting where rapid incident response is critical, manually analyzing such overwhelming information flows becomes a major bottleneck for cybersecurity analysts, ultimately undermining the overall effectiveness of the mitigation strategy.


== Project statement

This work aims to analyze the extent to which a formal representation of APT attacks can enhance cybersecurity analysis and investigation. It is based on the hypothesis that structured modeling, particularly in graph form, facilitates understanding of attack scenarios and improves their performance in terms of accuracy and investigation time compared to more traditional representations. A second hypothesis postulates that system logs can be transformed into this same representation with limited information loss while preserving semantic coherence. Finally, this work hypothesizes that comparing formalized models of known APT attacks with representations derived from logs enables the detection of similar behaviors based on measurable criteria.

== Organization of the document
This master thesis will be structured around the following axes :
- @background will present the theoretical foundation for a clear understanding of the different concepts used throughout this project.
- @litterature-review will present the state of the art and a literature review focusing on the algorithms required for constructing, representing, and comparing datasets of attack traces and system logs.
- @methodology will outline the developed methodology, detailing the processes for log conversion, APT behavior modeling, and the comparison approaches used. 
- @implementation will describe the concrete implementation of the proposed system.
- @result will be dedicated to experimentation on several datasets, including a comparative analysis of different graph comparison algorithms and an evaluation of the obtained results. 
- The implications and significance of these results will be examined in depth in @discussion.
- Finally, @conclusion will conclude the work by summarizing the main contributions and outlining potential directions for future research.

#pagebreak()
= Background and theoretical foundation <background> 

== Knowledge Graph and Cybersecurity Knowledge Graph
Knowledge graphs @ontotextWhatKnowledge are structured representations of information that connect entities (such as people, places, events, or concepts) through relationships. They organize data in a graph format, where nodes represent entities and edges represent the relationships between them.

Unlike traditional databases, knowledge graphs enable more flexible and semantic querying by capturing context and meaning. They are widely used in various domains such as search engines, recommendation systems, natural language processing, and artificial intelligence.

By linking and enriching data from different sources, knowledge graphs help uncover hidden patterns, improve decision-making, and provide more intelligent and context-aware applications.

In the cybersecurity domain, Cybersecurity Knowledge Graphs  apply this graph-based approach to organize and correlate threat intelligence data.

A CKG represents cybersecurity entities such as threat actors, malware, vulnerabilities, attack techniques, IOCs, and affected assets as interconnected nodes. The relationships between these entities are represented as edges, creating a comprehensive network of cyber threat information.

Importantly, KGs significantly enhance explainability, particularly in the context of AI-based detection systems @atzmueller2024knowledgeaugmentedexplainableinterpretablelearning-expl. By providing explicit representation of elements and their relations, knowledge graphs help analysts better understand raw data through data exploration. This improved explainability not only facilitates understanding of input data for AI algorithms but also aids in interpreting AI model decisions by creating traceable links between output detections and the underlying input data, thereby addressing the explainability challenges mentioned in the introduction. 

#figure(
  image("assets/Introduction/tool-malware-campaign.svg", width: 70%),
  caption: [Simple CKG modeling tools and malwares used by APT29 in campaign attributed to them]
)

To efficiently represent and query knowledge graphs, we utilize graph-based database management systems such as ArangoDB @arangoArangoDBEnterprise, Neo4j @neo4jNeo4jGraph, and RedisGraph @redisIntroducingRedisGraph, which are specifically designed to handle graph-structured data.

These systems typically employ specialized query languages tailored for graph traversal and pattern matching. For instance, RDF (Resource Description Framework) @RDF serves as a standard data model for representing graph-based information, while SPARQL (SPARQL Protocol and RDF Query Language) @w3SPARQLQuery provides a powerful query language for RDF databases. Similarly, Cypher @neo4jIntroductionCypher, originally developed for Neo4j, offers a declarative syntax for querying property graphs. These query languages enable complex operations such as path traversal, pattern recognition, and relationship analysis, which are fundamental to knowledge graph exploration and reasoning.

== Standards : MITRE ATT&CK, MISP and STIX

MITRE ATT&CK and MISP are two essential frameworks used in cybersecurity to enhance threat detection, response, and intelligence sharing.

MITRE ATT&CK @mitre_attack is a knowledge base that categorizes the behavior of real-world cyber adversaries. It provides a detailed matrix of tactics and techniques used during different stages of an attack. Organizations use ATT&CK to map adversarial behavior, improve detection capabilities, perform threat hunting, and assess security coverage.

MISP @misp_project is an open-source platform designed to facilitate the sharing of threat intelligence, including Indicators of Compromise (IOCs) such as malicious IPs, file hashes, domains, and more. It helps organizations collaborate, enrich their internal threat data, and automate the integration of external threat feeds into security systems.

While MITRE ATT&CK focuses on understanding how attackers operate, MISP focuses on sharing what is known about threats. Used together, they provide a powerful combination for informed cybersecurity defense.

To establish a modeling framework for the transformation of CTI into graph-based representations, MISP and MITRE have adopted several standards, including STIX, which is utilized throughout this project.

STIX 2.1 @stix2.1 is a standardized, machine-readable language developed by OASIS for representing cyber-threat intelligence in a consistent and interoperable way. It models threat information using a graph of interconnected _“Domain Objects”_ such as threat actors, campaigns or malware and _“Cyber-Observable Objects”_ such as, files, IP addresses, or network traffic linked through well-defined relationships. 

By offering common data structures, vocabularies, and patterns, STIX enables organizations and security tools to share, correlate, and analyze threat data more effectively, supporting automated detection, enrichment, and response across diverse cybersecurity ecosystems.

#let tb1 = table(
  columns: (4),
  table.cell(fill: header-fill)[STIX Object],[],[],[],
  [Attack Pattern], [Campaign],
  [Course of Action],[Grouping],
  [Identity],[Indicator],
  [Infrastructure], [Intrusion Set],
  [Location], [Malware],
  [Malware Analysis], [Note],
  [Observed Data], [Opinion],
  [Report], [Threat Actor],
  [Tool], [Vulnerability],
)

#figure(
  tb1,
  caption: [Set of 18 STIX Defined Objects]
)


== Log management

Log management @Scarfone2023-pw refers to the systematic process of generating, transmitting, storing, accessing, and disposing of log data. Logs consist of entries containing information related to specific events occurring within an organization's computing assets, including physical and virtual platforms, networks, services, and cloud environments.

The log management process typically comprises four key phases: 

- *Log collection*: the acquisition of raw data from multiple sources such as log files, application output streams, network sockets, and other origins. This process uses tools like Sysmon (Windows Sysinternals) @microsoftSysmonSysinternals to generate logs from process execution and network activities, and Squid Proxy @squidcacheSquidFiles to capture HTTP/HTTPS connection logs.

- *Log aggregation or centralization*: the process of consolidation of log data from multiple sources into a unified repository for analysis and retention purposes. Representative tools include Fluent Bit @fluentbitFluentDocumentation, a lightweight agents that unify and route log streams, and Logstash (ELK Stack @ElasticStack), which ingests, transforms, and centralizes log data.

- *Log storage and retention*: the process of managing large volumes of log data. Common solutions include Elasticsearch (ELK Stack @ElasticStack), and Splunk Indexers @splunkSplunkDocs for indexing and storage operations.

- *Log analysis*: the process that enables operations and security teams to address system performance issues and investigate security incidents. Common tools include Kibana (Elastic Stack @elasticKibanaVisualize) for log visualization and analysis, and Grafana Loki @GrafanaLoki for performance monitoring and observability-focused investigations.

#pagebreak()
= State of the art and literature review <litterature-review>
This section presents a literature review based on several major aspects of our problem statement, including APT detection, the transformation of CTI resources into knowledge graphs, the conversion of logs into knowledge graphs, and the comparison between knowledge graphs to obtain a similarity score. We will conclude this section by positioning our master thesis, explaining which gaps we aim to address, as well as proposing a framework to conduct our research. We will thus examine various detection techniques, frameworks, and transformation methods in order to develop a personalized approach aimed at addressing certain gaps while also building upon the resources we consider valuable.

== APT detection <rev:apt-detect>

The article "A Comprehensive Survey on Advanced Persistent Threat (APT) Detection Techniques" @KRISHNAPRIYA20242675 presents in Section 6 various APT detection strategies organized along three main axes:

- Detection by attack life-cycle stage.
- Correlated detection (multi-source / multi-event).
- Detection through information flow and audit logs.

Subsequently, the article provides a synthesis of modern tools employed in these respective contexts.

=== Attack Stage-Based Detection
Advanced Persistent Threat detection methodologies have evolved to target specific phases of an attack based on the fact that APTs progress through distinct attack stages. This section presents detection approaches detection approaches organized by phases where intervention opportunities are possible.

*Initial Intrusion Detection* :
Initial intrusion detection focuses on identifying the entry point of APT attacks, which represents one of the most strategic moments for early intervention. Attackers typically gain initial access through spear-phishing emails containing malicious attachments or URLs, exploitation of software vulnerabilities, or compromised removable media. 

Detection approaches include static analysis of documents like PDF, behavioral analysis of network content, signature-based methods using indicators of compromise, malicious domain detection through blacklist/whitelist filtering, and semantic filtering of emails to identify suspicious tokens.

While valuable for stopping APTs at the earliest stage, these methods face significant limitations. Attackers frequently modify files and URLs to evade detection, blacklists rapidly become obsolete, and analytical methods are vulnerable to encryption and polymorphism. Additionally, certain approaches suffer from scalability issues or generate high false positive rates when processing large volumes of emails or substantial files.

*Command and Control Detection* :
Command and Control detection targets the communication channel between compromised systems and attacker infrastructure, which often represents a vulnerability throughout the attack lifecycle. APT C2 communications are typically characterized by slow, stealthy HTTP/HTTPS traffic, utilization of recently registered or obscure domains, and concealment within legitimate traffic through cloud providers, DNS tunneling, or encrypted protocols. 

Detection methodologies use entropy DNS analysis looking at rare queries, and anomalous behaviors. They also uses domain-IP connection graphs, machine learning classification, periodicity analysis of communications, and HTTP inspection. More recent approaches uses deep learning techniques and bipartite graph analysis to detect hidden patterns in communication.

However, some challenges remain due the colossal volume of network data, strong resemblance to normal traffic, dependence on machine learning models sensitive to noise, and difficulty detecting "living-off-the-land" C2 infrastructure hosted on public services such as Google Drive, Dropbox, or GitHub.

*Lateral Movement Detection* :
Lateral movement detection addresses the phase where attackers progress from host to host within the network to reach high-value targets or critical accounts.

Detection techniques primarily employ graph analysis of relationships between machines, users, and sessions.But also the monitoring of Windows logs (Kerberos, RDP, SMB), detection of legitimate tools being abused (Mimikatz, WinExe), analysis of authentication paths, and correlation of anomalous access events. Machine learning and deep learning models are utilized to detect deviations from normal behavioral patterns, while some frameworks combine active scanning, honeypots, and automated learning. 

The major limitation is that lateral movements closely resemble normal administrative activities, generating a lot of false positives. Furthermore, the small amount of publicly available APT datasets complicates large-scale validation of detection systems.

*Data Exfiltration Detection* :
Data exfiltration detection focuses on the final phase of APT attacks when stolen data is transferred to external infrastructure.

Detection approaches include anomaly detection in outbound traffic, analysis of DNS tunnels where data is encoded in queries, supervised machine learning models on Splunk or firewall logs, detection of anomalous upload patterns, and behavioral analysis of encrypted flows. Advanced methods also employ Deep Reinforcement Learning to dynamically adapt to evolving exfiltration variants, which are often stealthy, compressed, or spread over extended time periods. 

Nevertheless, major limitations persist like low-rate exfiltrations which are difficult to distinguish from normal usage patterns, certain models only consider single protocols, and detection often occurs too late as the APT has already deeply infiltrated the organization.

=== Correlation-Based Detection
Isolated detection of individual events is sometimes insufficient for identifying APTs and necessitate correlation of multiple signals from diverse sources including network logs, system logs, IDS alerts, provenance graphs, and user events.

Systems employ Bayesian networks (BAN) @10224262-bayesiannet, Markov chains @6641081-markov, SIEM @8580484-siem alert correlations, causal graphs, multi-sensor fusion, and attack scenario reconstruction to identify coherent action sequences corresponding to complete kill chains.

While highly effective at detecting sophisticated stealthy attacks, these methods require substantial computational resources, accurate dependency modeling, large data volumes, and suffer from the lack of real APT datasets. Nevertheless, they form the foundation of modern APT detection platforms including Chronicle, Microsoft Sentinel, Splunk ES, and CrowdStrike Falcon.

=== Information Flow and Data Audit-Based Detection
This technique monitors the propagation of data, files, processes, and operations within systems to identify anomalous behaviors characteristic of APTs. Approaches rely on provenance graphs, dependency analysis (process $->$ file $->$ network), information flow modeling, system object monitoring, and occasionally game theory models. This methodology detects APTs even when attackers utilize legitimate tools, as it focuses on causal flows rather than specific tools, enabling reconstruction of entire attack sequences on directed graphs (e.g., Sysmon and Provenance). However, limitations include heavy storage and computational requirements, significant log noise, need for sophisticated anomaly extraction algorithms, and complex deployment across large infrastructures.

=== APT Detection in Current Industry Practice
Security solutions have evolved beyond theoretical detection models to implement practical, scalable approaches for identifying APTs in real-world environments. Current APT detection often uses a multi-layered ecosystem of specialized tools and platforms like : 

- *Endpoint Detection and Response* and* Extended Detection and Response* @soleman2024information-edr-xdr : Platforms such as CrowdStrike Falcon, SentinelOne, and Microsoft Defender for Endpoint that constitute the frontline defense through behavioral analysis, process graph construction, detection of "living-off-the-land" techniques, credential abuse identification, and embedded machine learning models that adapt to evolving threat patterns.

- *DNS and domain-based detection* @NADLER201936-dns : Identify C2 infrastructure, with solutions like Cisco Umbrella, Infoblox, and Zscaler analyzing DNS queries to detect newly registered domains, algorithmically generated domain names, and anomalous resolution patterns characteristic of command and control channels.

- *Network Detection and Response* : platforms which perform deep packet inspection, encrypted traffic analysis through TLS fingerprinting, and lateral  traffic monitoring to identify anomalous internal communications that traditional perimeter defenses miss.

- *Security Information and Event Management* @8580484-siem : systems like Splunk Enterprise Security, Microsoft Sentinel, and IBM QRadar that provide event correlation capabilities, enable multi-stage attack detection through analytics frameworks aligned with MITRE ATT&CK, and aggregate signals from diverse sources to reconstruct attack chains.

- *Graph-based detection approaches* @8398708-graph: exemplified by Google Chronicle and Neo4j-powered security platforms, represent entities as interconnected nodes, enabling sophisticated relationship analysis to identify subtle attack progressions invisible to traditional rule-based systems.

- *Deception technologies* : such as honeypots and honeytokens detect lateral movement by attracting attackers to decoy accounts, systems, or data, generating high-confidence alerts when accessed.

- *Machine learning and deep learning techniques* @GHAFIR2018349-ML : Now standard for event classification, exfiltration detection, and continuous analysis of weak signals that might indicate APT activity, with models trained on both historical attack data and normal behavioral baselines.

- *Zero Trust and identity-first security frameworks* : implemented through platforms like Microsoft Entra ID Protection and Okta Risk Engine, focus on detecting anomalous account usage patterns including MFA bypass attempts, privilege escalation, and suspicious service account activity—recognizing that identity compromise is central to most APT campaigns.

The contemporary APT detection landscape represents a convergence of these complementary technologies, with effective defense requiring orchestration across multiple detection layers rather than reliance on any single approach.


== Cyber Threat Intelligence & Knowledge Graphs <rev:cti-to-kg>
Three recent works, Open-CyKG @Sarhan2021-OpenCyKG, AttacKG @AttackKG, and TRAIL @TRAIL-King2025, present distinct approaches to constructing knowledge graphs from CTI for modeling and analyzing APT activities. While all three systems leverage knowledge graphs to structure threat intelligence, they differ in their methodologies, data sources, and analytical objective

=== Core Approaches

Open-CyKG proposes an Open Information Extraction–driven framework @Etzioni2008-openIE for constructing cyber threat intelligence knowledge graphs by applying an attention-based neural OIE model to unstructured APT reports, in which OIE is treated as a BIO sequence-labeling task using Bi-GRU layers to extract predicate-argument tuples that are  enriched with a cybersecurity-specific NER module using Bi-GRU, time-distributed dense layers, and CRF decoding to identify domain entities, before the extracted triples are consolidated into a knowledge graph and refined through canonicalization using contextual embeddings and hierarchical agglomerative clustering to reduce redundancy.

#figure(
  image("assets/Litterature/Open-CyKG.jpg", width: 60%),
  caption: [Open-CyKG @Sarhan2021-OpenCyKG pipeline composed of three building blocks: OIE, NER modules, and fusion and KG refinement]
)

AttacKG adopts a complementary template-based methodology that parses CTI reports by resolving domain terminology, extracting attack entities and dependencies, performing explicit and implicit coreference resolution, and constructing simplified attack graphs that are aligned with graph-structured technique templates initialized from MITRE ATT&CK examples. These templates encode aggregated entity knowledge, dependency patterns, and confidence scores based on cross-report frequency, and are matched to report-derived graphs using a weighted alignment algorithm that jointly considers node features and edge-level dependencies. 


#figure(
  image("assets/Litterature/AttacKG.png", width: 80%),
  caption: [Overview of AttacKG @AttackKG architecture]
)

Finally, TRAIL introduces a feature-rich IOC knowledge graph centered on large-scale network indicator co-occurrences, extracting extensive lexical, geographic, server-level, and DNS-based features for IPs, URLs, and domains. Modeling multi-level relationships such as event-to-IOC links, IP–domain resolutions, ASN groupings, and URL hosting dependencies. And enabling multi-modal analysis through standalone feature-based classifiers, label-propagation techniques leveraging graph structure, and GraphSAGE-based GNNs that integrate topological signals with autoencoder-projected feature representations.

#figure(
  image("assets/Litterature/TRAIL.png"),
  caption: [TRAIL @TRAIL-King2025 System Architecture for building the cyber-events knowledge graph]
)

=== Challenges and Trade-offs
Across these three frameworks, several recurring challenges and trade-offs emerge.

Open-CyKG is limited by scarce BIO-labeled training data in cybersecurity with only 1,910 informative sentences from 39 APT reports, which restricts model performance and generalization. While its open-domain OIE approach avoids predefined ontologies, it requires aggregating multiple reports to compensate for narrow document scope. Additionally, though its canonicalization achieves macro and micro F-scores above 81%, it struggles with low pairwise precision, causing difficulty in disambiguating similar entities and risking erroneous merges and information loss.

AttacKG faces related issues. Its technique templates depend heavily on upstream MITRE ATT&CK examples, making template quality contingent on crawled procedure data availability. Graph and node alignment thresholds need careful tuning to balance false positives and negatives, and may not generalize well across datasets. While the system handles some misclassifications through cross-report redundancy, this breaks down for rare techniques or noisy data. Limitations in co-reference resolution and higher computational costs reveal the trade-off between semantic depth and processing efficiency.

TRAIL confronts significant data quality problems, including erroneous URLs, uncertain attribution labels, and class imbalance requiring oversampling. Individual IOCs have low discriminative power, making group-level analysis essential. The system focuses only on network-based IOCs, excluding other indicator types, and its supervised models cannot handle unseen threat actors without retraining. Performance degrades at 3.5% per month, requiring frequent updates, while limiting secondary IOC discovery to two hops restricts exploration of deeper threat relationships.

These challenges highlight trade-offs: 
- *between scalability and precision* : TRAIL's massive graph versus Open-CyKG's precise extraction and AttacKG's technique-level aggregation)
- *between automation and expert input* : Open-CyKG minimizes predefined structures, AttacKG relies on expert-curated MITRE templates, and TRAIL assumes analyst-labeled ground truth
- *between temporal stability and model relevance* : TRAIL quantifies performance drift while other systems leave temporal maintenance unaddressed.



== Log-to-Knowledge Graph Transformation <rev:log-to-kg>

Three recent studies explore the transformation of system logs into knowledge graphs for failure diagnosis and log analysis: LEKG (2021) @LEKG-Wang2021-ft, SLOGERT (2021) @SLOGERT-Ekelhart2021-gx, and LogKG (2022) @LogKG-Sui2023-mi. While all three frameworks address the challenge of extracting structured knowledge from semi-structured log data, they adopt different approaches and face distinct challenges. 

=== Core Approaches

LEKG introduces a rule-based reasoning approach that combines entity identification with constraint-driven validation, following a local-to-global workflow in which temporary log instance graphs are first built from grouped logs and then enriched through reasoning before being merged into an extended background KG. Entity extraction in LEKG blends template-based methods, FastText-based character representations @fasttextFastText, spaCy NER models @spacy-SpaCyIndustrialstrength, and regex rules for structured fields such as IP addresses. 

#figure(
  image("assets/Litterature/LEKG.png", width: 80%),
  caption: [Process of log extraction from LEKG @LEKG-Wang2021-ft]
)

SLOGERT, by contrast, focuses on automated template-driven construction: it parses raw log messages to identify constant and variable components, detects parameter types using TokensRegex rule-based Named-entity recognition @wiki:Named-entity_recognition, and maps the resulting templates to OTTR patterns @OTTR annotated with Common Event Expression taxonomy terms  @mitreCEE,  ultimately transforming raw logs into RDF @RDF graphs. 

#figure(
  image("assets/Litterature/SLOGERT.png", width: 80%),
  caption: [SLOGERT @SLOGERT-Ekelhart2021-gx workflow]
)

Complementing these approaches, LogKG targets failure diagnosis by exploiting multi-field information through a knowledge graph. It uses a failure-oriented log representation to extract failure-related patterns, applies OPTICS clustering @Campello2019-OPTIC to organize historical cases, and trains diagnostic models over the resulting structure. LogKG extracts event triples via a combination of rule-based methods and OpenIE @stanfordnlpOpenIE, then aligns entities by embedding triples with BERT-based models @BERT and clustering them, using algorithms such as OPTICS or DBSCAN @wiki:DBSCAN_algorithm to merge semantically similar triples into unified event entities.

#figure(
  image("assets/Litterature/LOKG.png", width : 80%),
  caption: [Workflow for LogKG @LogKG-Sui2023-mi]
)
=== Challenges & Trade-offs

These approaches face several shared challenges. First, all three must extract meaningful entities from unstructured or non-grammatical logs, prompting different trade-offs:
- LEKG balances accuracy with the manual effort of domain-specific NER training.
- SLOGERT favors automation using general regex and CoreNLP @stanfordnlpOverview  patterns at the cost of domain sensitivity
- LogKG mixes structured rule-based extraction with OpenIE to maximize coverage but remains sensitive to training data variety. 

Second, aligning entities across heterogeneous log sources introduces complexity:
- LEKG layers SPARQL, ElasticSearch @elasticElasticSearch, and character-level similarity for robust matching.
- SLOGERT relies on standard identifiers and the Silk framework to merge non-standardized entities.
- LogKG embeds triples for clustering, producing alignment performance that varies with model and dataset complexity.

Third, each framework negotiates a trade-off between scalability and reasoning depth. LEKG reduces query complexity via localized reasoning but depends on manually crafted Horn rules while SLOGERT produces large RDF graphs that compress well and scale linearly, though graph building remains time-intensive and LogKG demonstrates production-scale viability by precomputing embeddings and completing daily failure diagnoses within minutes.

Another challenge lies in filtering noise and isolating failure-relevant information. LogKG addresses this directly through its Failure-Oriented Log Representation, which uses IFF weighting to suppress ubiquitous templates and highlight discriminative ones, with ablation studies confirming its contribution to diagnostic accuracy. SLOGERT, designed for general-purpose representation, does not explicitly target noise, while LEKG applies constraint-based validation to remove contradictory triples, ensuring logical consistency without specifically optimizing for failure relevance. Finally, the choice of knowledge representation format further differentiates the frameworks. LEKG employs Neo4j with SPARQL querying, SLOGERT uses RDF/Turtle with HDT compression for semantic interoperability, and LogKG integrates Neo4j storage with RotatE embeddings @Su2021-fp, which outperform traditional NLP vectors on non-linguistic log patterns. 

These design decisions highlight tensions between semantic richness, storage efficiency, and suitability for machine learning pipelines. Together, the three frameworks illustrate how log-based knowledge graph construction must balance automation, accuracy, reasoning capabilities, and practical deployment constraints in order to support reliable analysis and diagnosis in real-world environments.

== Graph Comparison & Similarity <rev:graph-comp>
In this section we examines three papers that address the challenge of measuring similarity and comparing concepts within knowledge graphs. While the papers approach this problem from different angles like semantic similarity frameworks with Sematch @Zhu2017-SEMATCH, knowledge graph embeddings with SimE-ER @Tan2018-SimE-ER, and concept similarity evaluation @ilievski99capturing-similarity-with-kg, they collectively provide insights into the core approaches, challenges, and trade-offs involved in knowledge graph comparison.

=== Core Approaches
Researchers use several approaches to measure semantic similarity in knowledge graphs. Taxonomy-based methods rely on structural features like hierarchical depth, path distances, and common ancestors, often combined with statistical measures—these differ from corpus-based methods that use word co-occurrence patterns. Embedding-based methods convert entities into vector representations: some models like SimE-ER create dual spaces to capture both inherent and relational features, while others use translation models (TransE, ComplEx) or random walks (DeepWalk) and measure similarity through cosine distance. Language models can also generate embeddings from textual descriptions associated with nodes. Hybrid approaches combine multiple techniques, such as merging knowledge graph embeddings with language model representations using dimensionality reduction, under the hypothesis that different embedding types provide complementary information. Finally, retrofitting methods improve embeddings through self-supervision by iteratively adjusting node vectors based on external knowledge from ontologies like Wikidata, bringing connected entities closer together in the embedding space.

#figure(
  image("assets/Litterature/Capturing.png", width : 80%),
  caption: [Similarity estimation framework from _"Capturing Concept Similarity with Knowledge Graphs"_@ilievski99capturing-similarity-with-kg]
)

=== Challenges and Trade-offs

Measuring semantic similarity in knowledge graphs involves several key trade-offs.

*Complexity versus scalability :* This is a major challenge. matrix-based models like Neural Tensor Networks offer rich feature extraction but have high computational costs of $O(d²)$ complexity, while simpler vector-based approaches like SimE-ER achieve better scalability $O(d)$ complexity which make them suitable for large-scale graphs. 

*Information richness can introduce noise*: although knowledge graphs contain extensive data, many properties may be irrelevant for similarity tasks and actually hurt performance since language models using comprehensive text descriptions often outperform graph embeddings despite having access to less structured information. 

*Evaluation reveals limitations*: methods excel at identifying very similar or very dissimilar entities but struggle with intermediate cases of relatedness, and performance varies significantly across different knowledge graph types. Retrofitting techniques, which update embeddings using external ontological knowledge, generally improve simpler methods but show limited benefits for already information-rich approaches, with results heavily dependent on the quality of the external knowledge source used. Finally, feature selection and coverage present ongoing challenges, as different methods capture complementary information. For example, language models process only textual data while graph embeddings focus on structural relations, making it difficult to create universally effective approaches across diverse knowledge graphs and similarity tasks.

== Research Gaps & Master Thesis Positioning <rev:gap>

The method that we want to propose directly addresses several limitations identified in the literature. In particular, the review highlights the absence of mechanisms to effectively link Cyber Threat Intelligence databases with operational logs for APT detection. Existing work focuses either on constructing CTI graphs (@rev:cti-to-kg) or on log analysis via graphs (@rev:log-to-kg), without proposing a unified framework enabling their comparison. The developed methodology fills this gap by transforming both CTI data and logs into compatible graphs, making similarity-based behavioral analysis possible. It also addresses limitations related to the dependence on labeled datasets and supervised approaches frequently mentioned in APT detection literature (@rev:apt-detect), by relying on unsupervised methods and holistic behavioral analysis rather than isolated indicators, which is particularly relevant for living-off-the-land attacks.

The proposed method also wants to explicitly reuses several major contributions from the summarized literature. It builds primarily upon work related to Cybersecurity Knowledge Graphs and threat modeling using MITRE ATT&CK, MISP, and STIX standards (@rev:cti-to-kg), adopting STIX 2.1 as the common representation model. An important aspect of this method involves bringing both CTI and log data to a common, compatible format. Operational logs must be transformed and standardized to align with STIX 2.1 and other established formats used in Cybersecurity Knowledge Graphs It also incorporates principles from log-to-graph transformation approaches, notably the rule-based strategies described in LEKG and SLOGERT (@rev:log-to-kg), while adapting them to an APT-focused cybersecurity context. Finally, the methodology directly leverages graph comparison and embedding techniques from the literature, combining semantic embeddings (Word2Vec) and structural embeddings (Node2Vec) as described in graph similarity research (@rev:graph-comp), along with classical vector comparison metrics.

The primary novelty of this approach lies in the complete integration of a pipeline covering the entire process, from CTI ingestion to log analysis. The system constructs CTI knowledge graphs from MISP and MITRE data, generates additional knowledge graphs from Sysmon and Squid logs, then produces embeddings combining both semantic and structural dimensions. These embeddings are subsequently compared using multiple similarity algorithms to assess the proximity between observed behaviors and documented attacks. Finally, the experimental framework enables comparison of semantic analysis effectiveness versus structural analysis for APT detection, notably through metrics such as cosine similarity @Cosineasri2025word, as discussed in graph comparison approaches in the literature (@rev:graph-comp).

#pagebreak()
= Methodology <methodology>

This section reviews the various tools and algorithms employed in this master thesis. We provide justification for each methodological choice before presenting a detailed framework integrating these components.

== Tools used

The implementation of this thesis relies on a combination of specialized tools and libraries to enable knowledge graph construction, manipulation, and comparison. This section details the technical stack employed throughout the project.

=== Graph Database Management

Neo4j serves as the main graph database management system for storing and querying both CTI-derived and log-derived knowledge graphs. Its selection is motivated by its ecosystem of plugins, comprehensive documentation, strong performance, and ease of use, as well as the availability of an official Python API. Moreover, Neo4j provides a wide range of built-in algorithms for graph traversal, machine learning, and graph manipulation. The system implemented leverages two important Neo4j plugins:

- *APOC*  which provides extended functionality for data integration, graph algorithms, and complex operations not available in core Cypher. APOC facilitates tasks such as data import from external sources, graph refactoring, and advanced path-finding operations. 

- *GDS* @GDSIntroductionNeo4j which enables scalable graph analytics and machine learning workflows directly within Neo4j. This plugin is particularly crucial for implementing the Node2Vec embedding generation component of our comparison framework, allowing efficient computation of graph embeddings without requiring data export to external processing environments.

Throughout this research, we will use the free version of Neo4j, which has several implications for performance and functionality. Notably, this version lacks optimization features such as query parallelization, which may limit the efficiency of our queries, particularly when processing large-scale graphs.

Additionally, the free version of the GDS plugin restricts both the catalog of available ML algorithms and the number of CPU cores that can be utilized during computation. These constraints directly impact training times and may affect the scalability of the solutions implemented in this work.

=== Log Collection Systems
The system processes logs from two complementary monitoring layers, providing insight across both network and endpoint activities:

- *Squid* generates network-level logs capturing HTTP/HTTPS proxy traffic, including client requests, destination URLs, response codes, and traffic volumes. These logs are essential for detecting network-based APT behaviors such as command-and-control communication, data exfiltration attempts, and suspicious domain access patterns. 

- *Sysmon* provides detailed endpoint information from Windows systems, recording process creation events, network connections, file modifications, registry changes, and other system-level activities. Sysmon logs are useful for identifying host-based APT techniques documented in MITRE ATT&CK, such as privilege escalation, persistence mechanisms, and lateral movement. 

Together, these log sources address the multi-layered nature of APT campaigns, which typically combine network infiltration with host-based exploitation. The complementary coverage ensures that the resulting log-derived knowledge graphs capture comprehensive attack patterns for comparison against CTI repositories.


=== Programming Environment
*Python* is used as the main programming language for implementing the entire pipeline, from data ingestion to comparative analysis. The choice of Python is motivated by its ecosystem of data processing libraries and strong integration capabilities with Neo4j.


=== Algorithms <meth:tools-algo>
The comparative analysis framework employs two embeddings generation algorithms, each addressing different aspects:

- *Word2Vec (Gensim implementation)* enables semantic similarity comparison through corpus-based embeddings. In our context, STIX entity descriptions and relationship types form the training corpus, allowing the model to capture  similarities between APT patterns documented in CTI sources and observable patterns in system logs. In this context, the Word2Vec implementation of Gensim python library has been used. 

  Word2Vec is a practical method for learning semantic similarity from knowledge graph data, particularly when the graph is converted into a corpus of textual or symbolic sequences derived from its entities, labels, or structural context. The algorithm generates embedding vectors for each word in the vocabulary while considering a sufficiently large context window to capture the meaning of word sequences rather than isolated terms.

  While Word2Vec is relatively straightforward to implement in our context, several limitations must be acknowledged. First, the algorithm is highly dependent on both its training corpus and hyper-parameters configuration, meaning that poorly formed or illogical relationships, as well as suboptimal parameter calibration, can directly impact the quality of results. Second, since each word is represented by a fixed embedding vector, Word2Vec struggles with out-of-vocabulary terms. This necessitates building the most comprehensive corpus possible while maintaining an appropriate trade-off between including rare word occurrences, which may be discarded, and determining which terms are genuinely relevant.
  
  These limitations may compromise the reproducibility of the experiments conducted in this work. Nevertheless, we contend that Word2Vec remains the most suitable approach for our use case compared to alternatives such as BERT and Sentence-BERT @devlin-etal-2019-bert. These transformer-based models rely on natural language patterns and tend to perform poorly on the non-linguistic identifiers common in cyber threat intelligence, such as APT names, CVE identifiers, and malware tool designations. BERT was therefore excluded not due to computational overhead, but rather due to its incompatibility with the nature of our data.

- *Node2Vec (Neo4j GDS implementation)* generates embeddings by performing random walks across the knowledge graphs. This approach captures the topological context of entities within both CTI and log-derived graphs, enabling the detection of latent patterns that may not be evident through direct structural comparison. The GDS native implementation ensures computational efficiency on large-scale graphs.

  Several alternatives exist such as DeepWalk and more recent Graph Neural Network approaches such as GraphSAGE  However, Node2Vec provides a balance between computational efficiency, scalability, and expressive power. Its random-walk strategy enables the model to capture both community structure and higher-order node relationships which is an essential aspect for representing the complex connections that characterize CTI @grover2016node2vecscalablefeaturelearning. Compared to heavier GNN-based approaches, Node2Vec  requires fewer computational resources, and produces embeddings that are directly suited for similarity analysis. These properties make Node2Vec a practical and effective choice for knowledge-graph-based APT detection.

  However, it is important to note that Node2Vec is an algorithm that relies exclusively on graph structure, based on nodes, their neighborhoods, and their parameters, rather than on the semantic relationships between entities. Consequently, two graphs with very similar structural properties but differing attribute values may produce nearly identical embeddings, regardless of potential semantic differences between their entities.


=== Infrastructure
*Docker* provides the containerization infrastructure for deploying isolated Neo4j database instances. This architecture enables clean separation between CTI knowledge graphs and log-derived knowledge graphs, preventing data contamination while facilitating parallel processing and comparative analysis. Docker containers also ensure reproducibility of the experimental environment across different deployment contexts.

== Framework

This section will provide an overview of the main stages of the framework developed for this master thesis. We will first address how we construct our various graphs to establish them as knowledge bases. Next, we will discuss the preprocessing steps necessary for the proper functioning of our algorithms prior to embedding generation. Finally, we will present the methods used to compare the different outputs of our results in order to determine a similarity score.

#figure(
  image("assets/Methodology/framework-mt.svg"),
  caption: [Pipeline for determining similarity between two Knowledge Graphs based on CTI and logs with the objective to determine APT]
)

The framework presented in this work is designed as a proof of concept aimed at demonstrating the feasibility and value of comparing knowledge graphs derived from CTI sources with graphs constructed from system logs. It does not claim to replace manual log analysis, nor does it provide exhaustive automated detection of APT attacks.

Rather, the objective is to propose a decision-support mechanism capable of providing similarity indicators between behaviors observed in logs and attack patterns documented in existing knowledge bases. These indicators can then serve as complementary signals to guide, prioritize, or accelerate human analysis.

=== Construction Phase

The construction phase represents the first critical step of our framework and serves as the foundation for all subsequent analyses. It is during this stage that we establish our knowledge base by integrating data from multiple sources with varying degrees of structure. 

This includes highly structured data such as the MISP and MITRE datasets formatted in STIX 2.1, semi-structured data derived from Sysmon logs, and relatively unstructured data sources that require additional parsing and normalization like Squid logs. The nature of these data sources necessitates a flexible construction approach capable of accommodating different data formats while maintaining consistency and integrity within the resulting knowledge base. 

This initial phase is essential as it determines the quality and comprehensiveness of the knowledge representation that will be utilized throughout the framework's analytical pipeline.


#heading(level:4 ,outlined: false)[From CTI to Knowledge Graph]

The construction of knowledge graphs based on CTI sources such as MITRE and MISP relies primarily on the STIX 2.1 standard, which enables the representation of a set of entities and relationships in a cybersecurity context in a defined and standardized manner.

Since the MISP and MITRE datasets are already in a suitable format for building knowledge graphs, we reuse the same STIX objects and relationships to form the graph @oasisopenIntroductionSTIX. Although certain preliminary steps are necessary to improve performance when constructing large-scale graphs, this stage is carried out in a relatively natural and straightforward manner.

The following figure illustrates the details of the Python project used to build our knowledge graph. As input to the program, we can utilize either a collection of JSON files containing STIX 2.1 objects and relationships, or a SQLite database. Each rectangle in the figure represents a class responsible for a specific task within the Python program:

#figure(
  image("assets/Methodology/cti-to-kg.svg", width: 80%),
  caption: [Construction of CTI Knowledge Graph based on STIX dataset using json of SQLite representation]
)

It is essential to note that this step represents the construction of our "Knowledge Base" and is fundamental to the framework's operational efficacy. The completeness and currency of the knowledge base are directly proportional to the relevance and accuracy of system log comparisons. However, the generation of graphs at this scale #footnote[the knowledge base for this thesis contains over one million entities and exceeding three million relationships] demands considerable computational resources and time.

In the context of this thesis, the knowledge base constructed from the complete collection of freely available MISP and MITRE ATT&CK datasets required over one week of processing time. Importantly, this generation phase can be executed as a preprocessing step independent of any subsequent analysis, and a single knowledge base instance can serve multiple analyses over an extended timeframe, provided it is periodically updated to maintain relevance.


#heading(level:4 ,outlined: false)[From Sysmon & Squid logs to Knowledge Graph]


In the context of transforming logs into knowledge graphs, a more substantial processing effort is required. Indeed, although logging systems capture a large amount of information over a relatively short period of time, it is necessary to determine what is acceptable to consider as an entity, how to establish relationships between the various entities, and most importantly, to establish a structure semantically close to our CTI knowledge graph so that the two can be compared.

We found that the first iteration of our log graph construction was not sufficiently close in terms of structure and entities to warrant comparison with the MISP graph. Initially, we adopted a more naive approach to construction by defining basic entities without consideration of the STIX 2.1 standard. Consequently, once the graph was built, it was no longer relevant to compare it with our CTI graph due to significant structural differences. Subsequently, we decided to align more closely with the STIX standard by adopting the same entity names and establishing sufficient similarity at the property level, while retaining the parameters we deemed relevant for comparison.

The following figure illustrates the construction schema of a graph based on logs, incorporating several rules manually added by the user. We will see that this represents a negative trade-off, as for graphs with a very large variety of entities, the user must manually enter each entity and property to be retained in the graph, as well as define how to convert a log line into an entity.

#figure(
  image("assets/Methodology/log-to-kg.excalidraw.svg", width: 80%),
  caption: [Construction of Log Knowledge Graph based on manual mapping from log to STIX-like entities]
)


=== Preprocessing

The preprocessing stage involves preparing intermediate elements, like a corpus or a graph projection, from our graphs to train or execute algorithms on them. This step determines which entities and properties will be considered for Word2Vec and Node2Vec in order to obtain the most effective comparison.

#figure(
  image("assets/Methodology/pre-processing.svg", width : 60%),
  caption: [Preprocessing of Log and CTI Knowledge Graph resulting in a in-memory graph projection used for Node2Vec and a corpus used for Word2Vec]
)

The preprocessing approach depends on the algorithm used to generate our embeddings. Since Word2Vec is semantically oriented, we must construct a text corpus that enables the learning of a vocabulary and the relationships between different words within that vocabulary. In the case of Node2Vec, we do not consider the semantic aspects of our graphs but instead adopt a more structural approach. To ensure optimal algorithm execution, it is necessary to perform parameter encoding followed by in-memory projection.

This section therefore explains each preprocessing step according to the different algorithms employed.

#heading(level: 4, outlined: false)[Graph Encoding & Projection]<method-encoding-proj>

To facilitate the integration of the Node2Vec algorithm into our pipeline, we opted to utilize Neo4j's GDS plugin. However, to ensure optimal algorithm performance, projecting our graph into memory is mandatory. A projection is defined as an in-memory copy of our graph, or a subgraph thereof, upon which GDS algorithms can be executed @GDSneo4jCreatingGraphs.

It is important to note that GDS graph projections do not support non-numeric node properties @neo4jNativeProjection #footnote[Since 2020 and still today, GDS developers have not aimed to run projections on strings, as most of the algorithms used perform better on numbers or simply do not work on strings @neo4j-forum-support.]. This constraint poses a significant challenge for our pipeline, as the majority of our graph properties are string-based and therefore unsupported. To address this limitation, we implemented a global parameter encoding method that enables a single encoder to be applied across multiple graphs.

This encoding step retrieves all non-numeric properties and assigns each a unique integer identifier within a dictionary. Once these integers are assigned, the encoded property is reinjected into its corresponding node under a slightly modified name to distinguish between encoded and non-encoded properties. While this encoding process introduces some preprocessing overhead, it is essential for proper projection functionality and meaningful comparison.

Alternatively, one could bypass node properties entirely during graph projection. However, this approach would significantly reduce the number of attributes available for comparison, resulting in a superficial analysis based solely on nodes and their neighborhoods without considering their properties.

#heading(level: 4, outlined: false)[Corpus Creation]

Corpus generation involves creating a sufficient quantity of sentences to enable the Word2Vec machine learning algorithm to determine the semantic relationships between different words in our vocabulary. A notable property of Word2Vec is its ability to generate embeddings such that vocabulary words with similar semantics produce similar embeddings. Consequently, comparing a log-based dataset with a CTI-based dataset appears viable for APT detection, provided the corpus is properly constructed.

To construct our corpus, we traverse paths of defined lengths to extract entities, their relationships, and their properties. Once each path traversal is complete, sentences are generated to approximate natural English semantics while mitigating noise from excessively long or highly variable values.

In our approach, a corpus is not restricted to a single graph but is extensible to incorporate multiple graphs, thereby enriching the vocabulary. We therefore construct our corpus using both the log graph and the CTI graph to derive a richer and more diverse vocabulary. Overly specific information is filtered out to facilitate meaningful comparison between vocabulary terms across different sources.

=== Embeddings generation
Embeddings transform discrete graph entities (nodes, relationships) into  vector representations in a low-dimensional space. This transformation enables mathematical operations on semantic and structural properties that would otherwise be impossible to quantify. Two fundamental approaches exist for generating graph embeddings:

- *Semantic Embeddings (Word2Vec)*: These embeddings capture the semantic context of entities based on their co-occurrence patterns in traversal paths. The underlying hypothesis, derived from distributional semantics, posits that entities appearing in similar contexts share similar meanings @Word2Vec-first. In our cybersecurity context, this means that malware tools, attack techniques, or IOCs that co-occur in similar attack patterns will have proximate vector representations.

- *Structural Embeddings (Node2Vec)*: These embeddings focus on the topological position of nodes within the graph structure. Through random walks, Node2Vec captures both local neighborhood properties and broader structural roles of entities @Node2Vec-first. This approach is particularly relevant for identifying entities that occupy similar positions in the attack chain, regardless of their semantic labels.

Embedding generation thus represents one of the most important stages of our pipeline. While this step primarily consists of invoking pre-implemented functions from libraries such as Gensim or the GDS plugin, it requires careful consideration of numerous parameters in addition to the preprocessing requirements.

To optimize our hyper-parameter configuration, we base our tuning on the findings from "Word2Vec: Optimal hyper-parameters and their impact on natural language processing downstream tasks" @OptiW2VAdewumiLiwickiLiwicki1, using their results to establish initial parameter ranges and guide our tuning process.

Section @implementation provides a detailed discussion of the various parameters that influence embedding generation and their impact on model training performance. Furthermore, we justify the selection of certain methodological approaches over others within our specific context, with particular emphasis on the application of Word2Vec.

=== Comparison

The task of measuring similarity between two sets can be calculated through various algorithms, each presenting distinct characteristics that render them more or less appropriate depending on the context. Based on Neo4j's similarity functions documentation @neo4jSimilarityFunctions and the article "Improving Distributional Similarity with Lessons Learned from Word Embeddings"@spearmanlevy-etal-2015-improving, several candidate algorithms were examined for our case:

- *Jaccard* : Compares two sets by measuring the proportion of elements they share. It is defined as the size of the intersection divided by the size of the union @Jaccardniwattanakul2013using. When two sets are identical, the value equals $1$. When they share no common elements, it equals $0$. This measure is suitable when data are of "set" type such as distinct words, attributes, categories and when the objective is to compare the presence or absence of elements rather than numerical values. Jaccard similarity is robust to noise since only exact matches are counted.
  $$$
  "J"(p_s,p_t) = frac(
    abs(p_s inter p_t),
    abs(p_s union p_t),
  ) in [0,1]
  $$$
  
- *Overlap* : Measures similarity between two sets by dividing the size of their intersection by the size of the smaller set @wikipediaOverlapCoefficient. This means that if the smaller set is entirely contained within the larger one, the similarity equals $1$, regardless of how extensive the union may be. This measure is useful when the objective is to determine whether one set is almost completely contained within another, making it relevant for scenarios involving partial inclusion or minimal membership. However, it is not well-suited for measuring general similarity between sets of different sizes.
  $$$
  O(p_s,p_t) = frac(
    abs(p_s inter p_t),
    min(p_s,p_t)
  ) in [0,1]
  $$$

- *Cosine*: Measures the angle between two vectors in a multidimensional space @Cosineasri2025word. It considers only their orientation, an not their magnitude. The algorithm computes the cosine of the angle formed by the two vectors. When the angle is small (close to $0°$), the cosine approaches $1$, indicating that the vectors are highly similar. When the angle equals $90°$, the cosine equals $0$, meaning the vectors are orthogonal and therefore dissimilar. This measure is particularly useful when only the direction of a vector matters rather than its magnitude, as it is scale-invariant and independent of the absolute values. It is therefore suited for comparing embeddings, which are inherently directional representations.
  $$$
  "cosine"(p_s,p_t) = frac(
    sum_i p_s (i) dot p_t (i), 
    sqrt(sum_i p_s (i) ^2 ) dot sqrt(sum_i p_t (i) ^2 )
  ) in [-1,1]
  $$$

- *Pearson* : Measures the strength and direction of a linear relationship @PearsonGiabelli2022 between two variables. Rather than comparing absolute values, it examines how the variables co-vary. When both variables increase or decrease simultaneously, the correlation is positive and approaches $1$. When one variable increases as the other decreases, the correlation is negative and approaches $-1$. A value near $0$ indicates the absence of a linear relationship. Pearson correlation is a statistical measure centered on the concept of covariation rather than geometric distance or direct similarity. Consequently, it is not suitable for our comparison purposes, but help estimate whether two set are in the same space or not.
    $$$
    "pearson"(p_s,p_t) = frac(
      sum_i (p_s (i)- dash(p_s)) dot (p_t (i)- dash(p_t)),
      sqrt(sum_i (p_s (i)- dash(p_s))^2) dot sqrt(sum_i (p_t (i)- dash(p_t))^2)
    ) in [-1,1]
    $$$

- *Euclidean distance* : Corresponds to the distance between two points in geometric space. It represents an extension of the Pythagorean theorem to multiple dimensions, where the algorithm calculates the square root of the sum of squared differences across each dimension. The closer two points are, the smaller the distance. Thus, a distance of $0$ indicates that the two points are identical. However, this measure is sensitive to data magnitude, meaning that vectors with large magnitudes will yield higher distances.
  $$$
  "ED"(p_s,p_t) = sqrt(
    sum_i (p_s (i) - p_t (i))^2
  ) in [0,infinity)
  $$$

- *Euclidean* :  Similarity measure that transforms the geometric distance between two vectors into a score ranging from $0$ to $1$ by converting distance into similarity. The closer two vectors are in space, the higher their similarity score. This normalization produces values where a score near $1$ indicates that the vectors are nearly identical, while a score near $0$ indicates substantial difference. Unlike cosine similarity, which disregards vector magnitude, normalized Euclidean distance accounts for the orientation and amplitude of embeddings. This characteristic can be  relevant when the intensity of values carries significant information, such as in anomaly detection or attack pattern recognition contexts.

  $$$
  "euclidean"(p_s,p_t) = frac(
    1,
    1 + sqrt(
    sum_i (p_s (i) - p_t (i))^2
    )
  ) in (0,1]
  $$$

- *Spearman's Rank Correlation* : Correlation between $-1$ and $1$  that indicates how strongly two sets of ranks are correlated. Unlike Pearson correlation, which assumes linearity and is sensitive to outliers, Spearman's method assesses whether one variable tends to increase when the other increases, without requiring a specific functional form. This rank-based approach makes it particularly robust for ordinal data and suitable for capturing semantic relationships in embeddings where relative ordering may be more meaningful than absolute magnitudes.

  $$$
  &r_s = frac(
    "cov"(p_s,p_t),
    sigma_p_s sigma_p_t
  ) in [-1,1] 
  \ &"with cov() the covariance and "sigma" standard deviations"
  $$$

In summary, Cosine similarity will serve as the primary detection metric, measuring directional alignment between log-derived and CTI-derived embeddings to identify semantic and structural proximity of APT behaviors. Normalized Euclidean distance provides secondary validation through independent distance measurement. Pearson and Spearman correlations function as auxiliary metrics validating the alignment procedure rather than measuring semantic similarity directly, as embedding dimensions lack fixed semantic content. Jaccard and Overlap similarities are explicitly rejected as inappropriate for continuous vector spaces.

=== Embeddings Alignment
Embedding alignment constitutes an important prerequisite when comparing vector spaces derived from independent training processes. Word2Vec and Node2vec generate vector representations whose spatial orientation and positioning are inherently arbitrary, determined solely by the stochastic initialization and optimization trajectory of each training instance. Consequently, two semantically identical entities (e.g., _"malware"_ across both graphs) will be represented by vectors pointing in entirely different directions, rendering direct comparison semantically invalid. Without proper alignment, computing cosine similarity amounts to comparing directional vectors across misaligned coordinate systems, while Euclidean distances become meaningless due to incompatible scaling and rotation between spaces.

Orthogonal Procrustes transformation @neurodatascienceProcrustesAlignment emerges as an optimal alignment method for this context due to its preservation of essential geometric properties within vector spaces @htProcrustesBoundsAndApplication. This transformation computes a rotation matrix that maps one embedding space onto another while maintaining intact the relative distances between vectors and the angular relationships that separate them which is a critical property for cosine similarity measurements @DBLP:journals-Procruste. This structural preservation proves fundamental for APT detection, as the semantic relationships among IoCs, attack patterns, and suspicious behaviors remain coherent after alignment. Furthermore, Procrustes offers computational efficiency through _Single Value Decomposition_, providing a solution for projecting the log-derived embedding space onto the threat intelligence space and thereby enabling semantically meaningful cross-domain comparison.

#figure(
  image("assets/Methodology/procruste-alignment.png"),
  caption: [Exemple of Procruste Alignment using SVD that show alignment of English and Italian semantic space. We can see that before SVD the words "documents" and "documento" are concidered as not similar even though their semantic meaning is the same. This is later corrected via Procrustes Alignement]
)

#pagebreak()
= Implementation <implementation>

This section provides a detailed discussion of the implementation choices made for each component of our pipeline. We address the technical aspects, examine the challenges encountered during development, and present the solutions devised to optimally handle each pipeline stage. Additionally, we discuss the various optimizations applied to each function and provide the rationale behind these design decisions.

As previously mentioned, the entire system is implemented in Python, supplemented by Cypher queries for database interactions. The GitLab repository links for both the CTI graph construction and the program developed for this master's thesis are provided in #link(<appendix-b>)[Appendix B].

== Construction Phase
In this section, we address the implementation of graphs based on CTI sources or on logs from Squid and Sysmon.

=== From MITRE ATT&CK & MISP CTI to Knowledge Graph

The first step in creating a graph from CTI sources involves the direct handling of STIX files through the Json Handler. This module is responsible for loading, cleaning, and normalizing objects, regardless of their origin. Datasets from MITRE, MISP, or OSINT platforms are thus integrated in an identical manner, which simplifies subsequent graph extension. To efficiently manage very large volumes, our implementation introduces an intermediate step based on SQLite. This choice avoids repeated reading of large JSON files and provides a compact format that is fast to manipulate and easy to reuse. Each STIX entity and its properties are inserted into the relational database, enabling initial deduplication and ensuring a clean structure before graph conversion.

Subsequently, the SQLite database must be transformed into a Neo4j graph. Insertion into Neo4j is performed in batches of 5,000 operations. This mechanism significantly reduces network overhead, decreases the number of transactions, and improves execution time by more than 30% compared to an iterative approach where we execute one query at the time. The implementation also offers two methods for enriching the graph. The first involves merging multiple STIX datasets before import, which essentially means constructing a single JSON file and then generating a single SQLite database. The second consists of importing multiple SQLite databases successively, with each execution of the tool adding new entities and relationships to the existing Neo4j graph. This progressive enrichment method is particularly useful for building global graphs from MISP exports, MITRE datasets, or new CTI sources, while ensuring compatibility between different formats through standardization around STIX 2.1.

Once Neo4j is populated, the resulting graphs reveal highly variable levels of interconnection depending on the sources, reflecting the technical reality of CTI. Indeed, MITRE data, which is highly structured, produces compact and coherent graphs, while MISP data, which is massive but often sparsely connected, results in a very broad but sparse graph.

In summary, the implementation of this CTI graph construction relies on three principles:
- a unified STIX 2.1 architecture
- an optimized ingestion pipeline via SQLite
- an optimized Neo4j graph construction through batching, uniqueness constraints, and modular enrichment.

The result is a pipeline capable of transforming relatively large CTI datasets into a graph while remaining sufficiently flexible to integrate new sources without rewriting the program structure. The whole code for this section is available in the #link(<appendix-b>)[Appendix B under : "CTI graph from MITRE ATT&CK / MISP dataset"]

#figure(
  image("assets/Implementation/metagraph-misp.svg", width: 80%),
  caption: [Metagraph of knowledge graph based on MISP & MITRE ATT&CK datasets]
)

=== Graph Creation from Squid Logs

The implementation dedicated to Squid logs is based on the direct transformation of proxy events into structured objects in Neo4j. Each log entry is first parsed (see @squid-kg-pseudo-parsing to @squid-kg-pseudo-node-rel) to extract several key elements.

The `extract_netloc()` function reconstructs the hostname portion by normalizing the address, which subsequently enables linking different requests to the same web resources.
The core of the implementation consists of creating a `network_traffic` node for each event, generated in `CREATE` mode, meaning no merging is performed. All Squid requests, even to the same URLs, are represented individually. Around this central node, the implementation generates a set of auxiliary nodes representing the URL, domain name, and IPv4 addresses when valid. These entities are created in `MERGE` mode, which prevents duplication and enables the sharing of resources common to multiple requests. For example, the same URL visited multiple times or the same server contacted by different clients.

A series of relationships is then added to articulate the information (see @squid-kg-pseudo-node-rel). The `network_traffic` is linked to the client via a `SRC_REF` relationship, to the server via `DST_REF`, and to the domain and URL via `CONNECT_TO`. The URL and domain are also linked to each other through a CONTAINS relationship. Finally, if the server IP address is detected in the hierarchical field, the domain is linked to this IP via `RESOLVE_TO`. This entire set of relationships structures Squid events into a graph that connects requests, client/server IPs, visited resources, and web topology. 

#let nt = text(fill: orange)[network_traffic]
#let url = text(fill: green)[url]
#let ipv4 = text(fill: red)[ipv4_addr]

#figure(
  image("assets/Implementation/meta-grapg-squid.svg", width: 40%),
  caption: [Metagraph from KG generated from Squid Logs with : #nt, #url, #ipv4 ]
)


=== Graph Creation from Sysmon Logs

The ingestion of Sysmon logs follows an implementation model based on automatic dispatch according to event type. Each CSV line is analyzed based on its EventID and redirected to a specialized function such as process creation, network connections, or file access. The general structure relies on a clear functional decomposition based on rules established by the user (see @sysmon-kg-pseudo-node-treat).

For "Process" events based on `EventID = 1`, the implementation creates or merges `process` nodes based on the field `ProcessGuidused` here as a unique identifier. Essential properties such as image, command, hash, and integrity are inserted as-is, and complementary entities are generated when available (see @sysmon-kg-pseudo-process-treat):
- a `file` node: to represent the associated executable.
- a `user_account` node : representing the user who launched the process.

Precise relationships then structure these entities:
- `EXECUTES`: between a process and its executable
- `EXECUTED_BY`: between a process and its user
- `CHILD_OF`: when a parent process is indicated

For network events with `EventID = 3`, the implementation creates a `network_traffic` node containing the protocol, ports used, and initiation information. This node is then linked, similarly to the previous section, to the process that originated the connection through a `CONNECT_TO` relationship, enabling tracing from traffic back to the corresponding executables. Source and destination addresses are validated via an IPv4 test, then merged into distinct ipv4_addr nodes. The `SRC_REF` and `DST_REF` relationships subsequently link traffic directions to the event node.

Sysmon rules, when present, lead to the creation of an indicator node, linked to the relevant process via a REFERENCE relationship. This part of the implementation enables direct attachment of Sysmon detections to executed processes and extends the graph toward TTP concepts or signatures.

#let nt = text(fill: orange)[network_traffic]
#let url = text(fill: green)[url]
#let ipv4 = text(fill: red)[ipv4_addr]

#figure(
  image("assets/Implementation/meta-graph-squid+sysmon.svg", width: 50%),
  caption: [Metagraph from KG generated from Squid Logs with : #nt, #url, #ipv4 ]
)


== Preprocessing
The preprocessing of our framework aims to generate the essential elements useful for various embedding generation algorithms such as Word2Vec and Node2Vec. We will therefore explain in this section the creation of text corpora, the encoding of our various graphs, and memory projection via GDS. We will also discuss the principles on which our nodes are considered relevant for the two different algorithms.

=== Node Selection
It is important to note that entity selection occurs at this stage of the pipeline. To re-contextualize, we possess a knowledge base in the form of a knowledge graph containing CTI information spanning over one million entities. On the other side, we construct a knowledge graph from system logs by mapping information fragments to specific entities according to the STIX 2.1 standard. For example, an IP address is associated with an `ipv4_addr` entity.

Since our CTI graph is typically much larger than our log graph, we must determine which nodes are relevant for comparison. In this research, we consider all nodes from the log graph to be relevant, while from the CTI side, we select only those nodes that share the same type as nodes present in the log graph.

This represents a naïve approach based on the following logical reasoning: since both graphs are formulated according to the STIX 2.1 standard, they share common node and relationship types. Consequently, we can conceptually consider our log graph as a subgraph of our CTI graph, albeit with some entity attributes omitted. To avoid comparisons between nodes of fundamentally different natures—which would waste computational time during training and dilute information within an excessively broad corpus—we retain only the set of types common to both graphs.

However, this approach has limitations. It could be beneficial to include a broader set of CTI entities englobing types that, while not identical, are sufficiently similar to provide additional context. This represents a potential area where machine learning algorithms could enhance our methodology by identifying semantically related entity types beyond exact matches.

=== Corpus Creation <implementation-corpus-creation>

The presented code in @preprocess-corpus aims to transform paths extracted from a graph, via a Cypher query using the APOC plugin, into a homogeneous set of textual sentences forming a corpus suitable for analysis or Word2Vec learning. Each path returned by the database consists of a succession of nodes and relationships defined by the user. The script traverses this structure, selects relevant properties defined by the user, applies various normalizations to reduce data variability, and then assembles everything into a linear and readable representation. This conversion from graph to text aims to make paths comparable, simplify them, and render them directly usable in natural language processing methods.

The user has several parameters available to adjust how paths are extracted from the graph. 
+ The `path_limit` parameter sets the maximum number of paths returned, enabling control over corpus size and processing time.
+ The `max_path_length` parameter defines the maximum path length or the number of consecutive relationships allowed.
+ It is possible to specify a starting node via `start_node` or ending node via `end_node` which restricts the search to paths relevant to a particular event type or entity.
These parameters contribute to making corpus creation more flexible, allowing the user to extract either a global view of the graph or a targeted extraction adapted to a specific analysis scenario.

In this context, a corpus refers to a collection of sentences, each representing a graph path. Each sentence describes the sequence of nodes, their selected properties, and the types of relationships connecting them. The corpus thus constitutes a normalized textual version of structures derived from the graph, which can be or used as a training dataset for language models such as Word2Vec. It is a compact, standardized format adapted to automatic processing.

The simplification of certain fields seen in @preprocess-corpus-2 serves several essential objectives. Normalization reduces unnecessary value diversity and stabilizes the vocabulary. For example, by converting a complete timestamp into a simple time slot or replacing numeric ports with their well-known names. Finally, these transformations facilitate data reading and exploitation by highlighting significant information while removing noise or overly specific details that would complicate analysis.

Once sentences are constructed, the corpus is saved in a compressed text file in GZIP format. Each line of the file corresponds to one sentence, enabling immediate use by text analysis tools or processing scripts. Compression ensures more efficient storage, particularly useful when the corpus contains several hundred thousand lines. A corpus can easily be extended with data from other graph simply by modifying the parameters of function `write_corpus_in_file(file_name, corpus, append=False)` as seen in @preprocess-corpus-3.

The following figures show the transformations of or queried information into phrases usable for Word2Vec training


#let cb = [```cypher
MATCH p=(n:process)-[r*5..5]->(m)
WHERE length(p) > 0 AND elementId(n) < elementId(m)
RETURN 
  apoc.coll.flatten([
    x IN nodes(p) | 
      apoc.coll.flatten([
        labels(x),
        [k IN keys(x) | k + ':' + toString(x[k])]
      ]) + ['---']
  ]) AS nodes,
  [y IN relationships(p) | type(y)] AS relationships
LIMIT 1
```]

#figure(
  cb,
  caption: [Collect 1 path of length 5 starting from a node "process" and ending in whatever node m. Return two list, one composed of nodes and properties separated by '- - -' and one composed of relation between theses nodes],
  supplement: "Query",
  kind : "Query"
)<query-1>

#let cb = [```
['process', 'Image:<value>', 'ProcessGuid:<value>','ProcessId:8992.0', 'Hash:', 'CommandLine::<value>', '---', 'process', ..., '---', 'process', ..., '---', 'network_traffic', ..., '---', 'ipv4_addr', ... '---']

['CHILD_OF', 'CHILD_OF', 'CHILD_OF', 'CONNECT_TO', 'SRC_REF']

```]
#figure(
  cb,
  caption: [Result of the @query-1, "..." represent all the properties that has been removed for better readability],
  supplement : "Result",
  kind: "Result"
)

#let cb = [```
node process with properties path Windows System32 regsvr32.exe CommandLine "C:\Windows\system32\regsvr32.exe" /s "C:\Program Files\Mozilla Firefox\AccessibleMarshal.dll" reference via CHILD_OF node process with properties path Users AppData Temp setup.exe CommandLine .\setup.exe /PreventRebootRequired=true /RemoveDistributionDir=false /S reference via CHILD_OF node process with properties path Users AppData Temp Firefox Setup 136.0.1.exe CommandLine "C:\Users\win11-pro\AppData\Local\Temp\chocolatey\Firefox\136.0.1\Firefox Setup 136.0.1.exe"  /PreventRebootRequired=true /RemoveDistributionDir=false /S reference via CHILD_OF node process reference via CONNECT_TO node network_traffic with properties protocols tcp timestamp 13:00 (noon) src_port 49903 dst_port https reference via SRC_REF node ipv4_addr with properties value ipv4_internal_subnet_192_168_0_0/16 type client
```]

#figure(
  cb,
  caption: [Phrase resulting for the treatment in @preprocess-corpus-2],
  supplement: "Phrase",
  kind : "Phrase"
)

=== Graph Encoding

As indicated in @method-encoding-proj, Neo4j GDS does not support graph projection when nodes contain non-numeric properties, a limitation coming from implementation choices and the need to support various algorithms. Consequently, the responsibility for implementing appropriate encoding schemes falls to the user when string-type properties are relevant to the analysis.

Given that our methodology requires a more complex comparison beyond node type classification, specifically one that accounts for string such as `process.value = powershell.exe`. We implemented a dictionary-based encoding system.

This system maintains a comprehensive registry of unique string values for each node type. The approach consists of first constructing this dictionary using our CTI knowledge graph, then reusing this established encoding foundation for subsequent analyses of log system data. Through this mechanism, each unique string in our database is mapped to a distinct integer identifier. Since Node2Vec relies on the presence or absence of values within nodes rather than semantic interpretation of the strings themselves, no meaningful information is lost as long as consistent encoding is applied across all graphs subjected to analysis.

The pseudocode presented in @preprocess-encoding-1 illustrates a portion of the projection function responsible for constructing this encoding dictionary.

=== Graph Projection

Following the encoding process, the encoded properties are inserted into their corresponding nodes with slightly modified naming conventions. For instance, the property `process.name = "powershell.exe"` is transformed into `process.encoded_name = 13523`, where the integer assignment is arbitrary yet consistent (see @preprocess-encoding-1). Once all encoded properties have been reinjected into the database, graph projection can be performed directly using the native projection function provided by GDS (see @preprocess-encoding-2).

== Embeddings Generation 
Embedding generation constitutes the central component of our framework, enabling comparison not at the entity level but rather through a interpretation of graphs as vectors of floating-point values. We have chosen to base our analysis on embeddings of different natures. The first type, semantically-oriented embeddings, allows us to construct sentences based on graph paths, thereby capturing the overall semantic context of the graph. The second type captures the global structure of graphs through randomized traversals.

In this section, we will present the implementation of different embedding generation algorithms, including the various parameters and their influence on these algorithms.

=== Word2Vec <impl-w2v>

Generating word embeddings with Word2Vec is straightforward, as it only requires a call to the Word2Vec function from gensim.models. However, the model exposes numerous hyper-parameters to the user (see @embedding-gen-1), and understanding their purpose is essential for configuring the algorithm appropriately @W2VGensimTopic : 

`vector_size` : Defines the dimensionality of the word embeddings. A larger vector size in the order of 500 allows the model to capture more nuanced semantic information, but increases computational cost and the risk of over-fitting on small datasets.

`window` : Controls the size of the context window around each target word. For example, window=5 means the model considers up to 5 words before and after the target word. A larger window tends to capture broader semantic relationships, while a smaller window focuses on syntactic similarity.

`min_count` : Sets the minimum frequency threshold for words to be included in the vocabulary. Words occurring fewer times than this threshold are ignored. Using `min_count=1` ensures all tokens appear in the vocabulary, which may be beneficial for small datasets but increases noise.
`workers` : Specifies the number of CPU threads used for training.

`sg`: Determines the training architecture:
  - `sg=0`: _"Continuous Bag of Words"_ , generally faster and performs well on frequent words.
  - `sg=1`: _"Skip-gram"_, models infrequent words more effectively and often yields better embeddings for small datasets or dataset with to specific vocabulary.

`hs` : Enables or disables "Hierarchical Softmax". Hierarchical Softmax provides an alternative to negative sampling, especially useful for very small datasets or when the vocabulary is large. It is typically disabled when negative sampling is active.

`negative` : Specifies the number of “negative samples” used during training. With negative=5, the model draws five negative examples for each positive context word. Negative sampling improves training efficiency and is typically preferred over hierarchical Softmax for large corpora.

`epochs` : Determines how many full passes the model makes over the training corpus. More epochs allow better convergence, but may lead to over-fitting if the corpus is small.

In the @result , we will see how best to adjust these different parameters to achieve a good trade-off between faster training and a model that minimizes over-fitting and under-fitting. However, in the context of our study, we will adopt the Skip-gram architecture exclusively, as it shows better  capabilities when applied to datasets with specialized vocabularies, particularly in the cybersecurity domain. We will also default to use negative sampling to better fit our context @OptiW2VAdewumiLiwickiLiwicki1.

=== Node2Vec

Similar to the approach described in @impl-w2v, using Node2Vec to generate embeddings is as straightforward as calling the function through the Python GDS library developed by Neo4j @neo4jPythonGDSClient (see @embedding-gen-2). However, once again, numerous hyperparameters are left to the developer's discretion, and understanding them thoroughly is crucial for achieving optimal algorithm learning while mitigating both overfitting and underfitting @neo4jNode2VecNeo4j : 

`embeddingDimension` sets the size of each node’s vector representation. Higher dimensions capture more structural information but require more memory and computation and might over-fit, while lower dimensions are faster but may miss important patterns and under-fit.

`walkLength` determines how many steps each random walk takes. Longer walks explore more of the graph and capture wider context, whereas shorter walks focus on the immediate neighborhood.

`walksPerNode` specifies how many random walks start from each node. More walks provide better statistical coverage of the node’s surroundings but increase runtime and resource usage.

`returnFactor` controls how likely a walk is to return to the previous node. Lower values encourage backtracking and emphasize local structure while higher values discourage returns and push the walk to explore outward.

`inOutFactor` adjusts how much the walk prefers moving outward to more distant nodes. High values keep the walk close to its starting area, while low values promote exploring farther into the graph.

In addition to the various hyper parameters that must be configured by the user, it is possible to execute the `gds.node2vec` algorithm in three different manners: : 

`stream` : computes the embeddings and returns them directly as query results without storing anything in the in-memory graph or the Neo4j database. 
 
`mutate` : computes the embeddings and stores them as properties inside the in-memory GDS graph, not in the Neo4j database.

`write` : computes the embeddings and saves them as node properties in the Neo4j database.

In our case, Node2Vec will be executed using the `stream` mode to enable local comparison of the various embeddings rather than performing comparisons within the database. For ease of use, we save the embeddings in a `json` file with the following structure :

#let cb= [```
{
  "nodeId": [61376, ...]  
  "embedding": [[-0.0014597601257264614,0.0018197102472186089,...],...]
}
```]

#figure(
  cb,
  caption: [Structure for the storage of Node2Vec embeddings where `embeddings[i]` are associated to `node[i]`],
  supplement: "Json",
)

== Comparison
In this section, we discuss the implementation of different similarity measures between embeddings from Node2Vec and Word2Vec. We will also address some of the memory size issues found with cosine similarity measure and how we solved them using a CPU-oriented iterative method rather than RAM oriented. 

=== Cosine similarity (Max Mean Cosine) <implementation-cosine-similarity>

Cosine similarity is a measure between two non-zero vectors defined in an inner product space. It measures the angle between vectors that can have any dimensions by calculating the dot product of said vectors divided by their length. In our implementation, computing cosine similarity is as straightforward as computing the dot product of our embeddings divided by their norms (see @similarity-cosine-sk). The result of this computing take the forms of a similarity matrix S where we compute the "Maximum Mean Cosine" to determine the average semantic similarity between our embeddings.

However, when computing embeddings generated from Node2Vec with `dimension=128` for 1 million entities from the CTI knowledge graph and 100,000 entities from the log knowledge graph, we quickly observed that memory consumption exploded to the point of crashing the program. As an indicator of RAM usage, we found that previous tests using np.float64 require $746 "GiB"$, which is not feasible for our machine. This memory requirement is logical based on the following calculation, where
np.float64 uses 8 bytes:

$$$
&"loaded_embeddings" = 8 times 128 times 100.000 + 8 times 128 times 1.000.000 = 1,126 "Go" = 1,209 "GiB" \
&"cosine_similarity_matrix" = 1 times 10^11 times 8 = 800 "Go" = 745,06 "GiB" \
&"memory_cost" =  745,06 + 1,209 = 746,269 "GiB"
$$$


In order to limit memory consumption and remain within reasonable bounds, we first decided to use less precise representations of our embeddings via `np.float32` (4 bytes) and `np.float16` (2 bytes), which still proved to be unfeasible (at best, more than $186.26"GiB"$ of RAM usage when using np.float16). Finally, we turned to an alternative method based on cosine distance, leveraging the following property @fabridamicelliDivideConquer @nistCOSINEDISTANCE:

$$$
&D_c = 1 - S_c \ <-> &S_c = 1 - D_c \
&"with" D_c "Cosine distance " "and" S_c "Cosine Similarity"
$$$

We therefore derived the following @similarity-cosine-chunked, which allows us to compute the cosine similarity in approximately 30 minutes with relatively low memory usage, staying under $16 "GB"$ of RAM. Several tests will be conducted in @result to demonstrate that both algorithms are equivalent in terms of results and to compare their computational time costs.

Finally, since computing cosine similarity between two embeddings yields a similarity matrix rather than a single score. We therefore adopted the Maximum Mean Cosine metric instead of a global matrix average. This choice seems preferable because independently learned Word2Vec spaces from heterogeneous graphs contain many unrelated vector pairs, causing a global average to dilute genuine semantic correspondences and give low scores. Maximum Mean Cosine addresses this problem by identifying, for each vector in one space, its best match in the other space, thereby effectively capturing semantic equivalents despite differences in graph structure, density, and vocabulary.

=== Euclidean Distance Normalized

To complement our similarity score via cosine similarity, we also decided to implement the similarity measure based on normalized Euclidean distance.

$$$
"ED"(p_s,p_t) &= sqrt(
  sum_i (p_s (i) - p_t (i))^2
)\
"euclidean"(p_s,p_t) &= frac(
  1,
  1 + "ED"(p_s,p_t)
) in (0,1]
$$$

This implementation is relatively straightforward to set up using the NumPy Python library and is implemented in @similarity-euclidean.

=== Pearson Correlation

For measuring similarity between embeddings, we also decided to implement Pearson correlation via the library `scipy`. 

$$$
"pearson"(p_s,p_t) = frac(
  sum_i (p_s (i)- dash(p_s)) dot (p_t (i)- dash(p_t)),
  sqrt(sum_i (p_s (i)- dash(p_s))^2) dot sqrt(sum_i (p_t (i)- dash(p_t))^2)
) in [-1,1]
$$$

The implementation is also straightforward ass seen in @similarity-pearson where a simple call to the `scipy.stats.pearsonr` is done on flattened  embeddings.

=== Spearman Correlation

For our final measure of similarity, we decided to implement Spearman's Rank correlation via the library `scipy` : 

$$$
  &r_s = frac(
    "cov"(p_s,p_t),
    sigma_p_s sigma_p_t
  ) in [-1,1] 
  \ &"with cov() the covariance and "sigma" standard deviations"
$$$

Just like Pearson correlation, Spearman's is also straightforward ass seen in @similarity-spearman where a simple call to the `scipy.stat.spearmanr` is done on flattened embeddings.

== Alignment

As described in the methodology section, aligning the two embedding spaces is essential to obtain optimal results when comparing our embeddings. The Procrustes method was selected for this purpose due to its computational efficiency and straightforward implementation, as demonstrated in @emb-alignment-procrustes.

#pagebreak()
= Experimentation and results <result> 

In this section, we present a series of experiments and results obtained from executing our framework on a set of logs exhibiting characteristics of APT-based infection.
First, we analyze preliminary results demonstrating the general functioning of our framework (see @result-first-result). Subsequently, we conduct several experiments on the parameters of our embedding generation functions to determine which factors contribute to improved analysis performance (from @result-word2vec to @result-node2vec). Finally, we conclude with a comparative evaluation of our framework on both clean logs and logs displaying APT infection characteristics to establish the relevance and effectiveness of our implementation (see @result-final-result).

== First Result <result-first-result>
This section presents a comprehensive demonstration of our framework using a dataset derived from MISP and MITRE ATT&CK, followed by a dataset comprising Squid and Sysmon logs.

Given that the optimal parameters for our embedding generation algorithms had not yet been determined at this stage, we decided to employ the default parameter values specified by GDS @neo4jNode2VecNeo4j and the Gensim Word2Vec documentation @W2VGensimTopic.

#let tb1 = table(
  columns: (2),
  table.cell(fill: header-fill)[W2V hyper-param.],[Default Value],
  [vector_size],[$100$],
  [alpha],[$0.025$],
  [window],[$5$],
  [min_count],[$5$],
  [sample],[$0.001$],
  [seed],[$1$],
  [min_alpha],[$0.0001$],
  [sg],[$1$ \ #text(fill: red)[(not default)]]
)

#let tb2 = table(
  columns: (2),
  table.cell(fill: header-fill)[N2V hyper-param.],[Default Value],
  [embeddingDimension],[$128$],
  [iterations],[$1$],
  [randomSeed],[`random`],
  [walkLength],[$80$],
  [walksPerNode],[$10$],
  [inOutFactor],[$1.0$],
  [returnFactor],[$1.0$],
  [windowSize],[$10$]
)

#columns(2)[
  #tb1
  #colbreak()
  #tb2
]

Finally, given that no threshold value has yet been determined for detecting APT infections in logs, we establish a baseline scale for our primary metric, cosine similarity. Under this scale, similarity is considered observable for values exceeding 0.5, while values below 0.5 indicate non-observable similarity.

=== Construction Phase

We proceeded by generating two distinct graphs. The first graph was constructed from the comprehensive collection of freely available datasets from MISP and MITRE ATT&CK in STIX 2.1 format, while the second was based on Squid and Sysmon logs. The followings figure show the meta-graphs based on our knowledge graphs :
#pagebreak()

#columns(2)[
  #figure(
    image("assets/Implementation/meta-graph-squid+sysmon.svg", width: 80%),
    caption: [Meta-graph representing log-based knowledge graph]
  )
  #colbreak()
  #figure(
    image("assets/Implementation/metagraph-misp.svg", width: 80%),
    caption: [Meta-graph representing cti-based knowledge graph]
  )
]

Since the construction of our log graph is based on the same standard as our CTI graph, we can consider each log graph as a subgraph of the CTI graph based on MISP and MITRE. However, this consideration applies only to node types and not to their parameters, which vary significantly depending on the systems from which the logs originate.

The tables presented below display, respectively, the 15 most prevalent entity types in the CTI resource-based graph and the complete enumeration of distinct entity types present in the log-based graph.

#set text(size : 9pt)
#let tb1 = table(
  columns: 6,
  align: (left, center, center, center, center, center),
  table.header(
    table.cell(fill: header-fill)[Entity Type], [Sample Size], [Prop. Count], [Avg. Rel. Count], [Min. Rel. Count], [Max. Rel Count]
  ),

  [indicator],        [$1023875$],[$19.0$], [$2.0$], [$2$], [$48$],
  [observed_data],    [$41802$],  [$13.0$], [$3.39$], [$3$], [$574$],
  [domain_name],      [$14888$],  [$4.0$],  [$2.0$], [$2$], [$2$],
  [url],              [$12898$],  [$4.0$],  [$2.0$], [$2$], [$2$],
  [network_traffic],  [$11101$],  [$8.0$],  [$3.0$], [$3$], [$3$],
  [ipv4_addr],        [$11101$],  [$4.0$],  [$3.0$], [$3$], [$3$],
  [x_misp_object],    [$8410$],   [$12.0$], [$2.93$], [$2$], [$39$],
  [x_misp_attribute], [$2783$],   [$13.0$], [$2.02$], [$2$], [$5$],
  [report],           [$2315$],   [$12.0$], [$491.41$], [$3$], [$20820$],
  [file],             [$2241$],   [$13.0$], [$2.62$], [$2$], [$3$],
  [directory],        [$1131$],   [$4.0$],  [$3.0$], [$3$], [$3$],
  [process],          [$366$],    [$8.0$],  [$3.02$], [$3$], [$4$],
  [attack_pattern],   [$333$],    [$16.0$], [$3.12$], [$1$], [$23$],
  [artifact],         [$262$],    [$9.0$],  [$3.0$], [$3$], [$3$],
  [windows_registry_key], [$219$], [$7.0$], [$2.0$], [$2$], [$2$],
)

#figure(
  tb1,
  caption: [Entities most frequently found in the database with their properties, and relation count ]
)

#let tb2= table(
  columns: 6,
  align: (left, center, center, center, center, center),
  table.header(
    table.cell(fill: header-fill)[Entity Type], [Sample Size], [Prop. Count], [Avg. Rel. Count], [Min. Rel. Count], [Max. Rel. Count]
  ),

  [network_traffic], [$71585$], [$11.37$], [$3.16$], [$1$], [$10$],
  [process], [$14480$], [$7.73$], [$40.00$], [$1$], [$5774$],
  [url], [$3094$], [$2.0$], [$8.91$], [$2$], [$1870$],
  [ipv4_addr], [$2019$], [$3.92$], [$66.25$], [$1$], [$44605$],
  [domain_name], [$1345$], [$2.0$], [$22.63$], [$2$], [$5118$],
  [file], [$295$], [$8.0$], [$28.11$], [$1$], [$1573$],
  [user_account], [$81$], [$10.0$], [$6035.30$], [$1793$], [$8292$],
  [indicator], [$44$], [$2.0$], [$425.70$], [$1$], [$5687$],
)


#figure(
  tb2,
  caption: [Entities most frequently found in the database with their properties, and relation count ]
)
#set text(size : GLOBAL_TEXT_SIZE)

=== Preprocessing
Once our two knowledge graphs are generated, we proceed to the pre-processing stage where we first create two text corpora to train Word2Vec, and subsequently encode and project our two graphs into memory via GDS to apply Node2Vec.

The corpus creation is performed using the same parameters for both graphs. Since our log graph is a subgraph of our CTI graph, it is unnecessary to conduct semantic comparisons on entities that are, by definition, not present in one of the two graphs. Thus, for our corpus creation, we use the following settings:


Once the @result-pseudo-corpus procedure is executed two corpora are generated, `corpus-log.gz` and `corpus-cyi.gz`.

After corpus creation, we can proceed with encoding our graphs and their projection by modifying this constant. The projected graphs will remain in the Neo4j Docker memory until the database is shut down. Similar to corpus creation on a subset smaller than the complete set of entities in our CTI graph, graph projection is performed on the set of entities present in the log graph.

Once corpus creation and graph projection are complete, the pre-processing stage is finished and we can proceed to embeddings generation.

=== Embeddings Generation
As discussed earlier, given our limited knowledge and experimental experience with this framework, we cannot definitively establish which parameters yield the most effective embeddings generation through Word2Vec and Node2Vec. For this reason, we chose to adopt the default parameters recommended by GDS and Gensim for our initial results, thereby establishing a baseline for future parameter optimization.

To train Word2Vec on our corpora, the @result-pseudo-w2v_embeddings  to save the embeddings in model files for later use in the comparison. This code generates two model files : `corpus-log-128-5.model` and `corpus-cti-128-5.model`.

The same process is done to train Node2Vec on our projections, as seen in @result-pseudo-n2v_embeddings. Two json embeddings file are generated from this code execution :
- `test_graph-embeddings-log.json` 
- `test_graph-embeddings-cti.json`

=== Comparison

Following embedding computation, the remaining step consists of applying various comparison methods to our two embedding sets in order to derive similarity scores.

For Node2Vec-generated embeddings, only cosine similarity can be established, as the embeddings possess different dimensions. Specifically, the shape of our embeddings is determined by the embedding vector dimensionality multiplied by the number of nodes in each graph (see @first-result-N2V-comparaison). Once executed, we can observe the following : 

#let cb12 = [
  ```sh
Calculating Similarity for Node2Vec...
 Cosine sim. (chunked) : 0.4174568702612043
```
]

#figure(
  cb12,
  caption: [Similarity score for Node2Vec embeddings],
  supplement: [Result]
) <first-result-N2V>


Conversely, for Word2Vec embeddings, we can employ cosine similarity, normalized Euclidean distance, Pearson correlation and Spearman correlation as seen in @first-result-w2v-comparaison resulting in the following : 



#let cb22 = [
  ```sh
Calculating similarities for Word2Vec models.
  Cosine similarity: 0.5292298793792725
 Cosine similarity (chunked): 0.5292298793792725
 Euclidean similarity: 0.03857635334134102
 Pearson similarity: 0.3736998736858368
 Spearman similarity: 0.38370383108699607
________________________________________________________
Executed in    2.18 secs    fish           external
   usr time    5.10 secs  647.00 micros    5.10 secs
   sys time    0.27 secs  235.00 micros    0.27 secs
```
]

#figure(
  cb22,
  caption: [Similarity scores for Word2Vec embeddings],
  supplement: [Result]
)<first-result-W2V>

=== Results Interpretation

#heading(level : 4, outlined: false)[Word2Vec Embeddings Analysis]
The cosine similarity of approximately $0.53$ between log-based and CTI-based Word2Vec embeddings seems to indicate a moderate semantic alignment. This suggests that certain cybersecurity concepts are represented in a coherent manner across both graph types, despite their distinct origins and structural characteristics. The graphs seems to capture a shared semantic core, even though structural and contextual divergences remain present. This moderate similarity is particularly noteworthy given the heterogeneous nature of logs like Sysmon and Squid compared to threat intelligence resources like MISP and MITRE ATT&CK.

The normalized Euclidean distance of approximately $0.039$ represents an extremely low value, which is expected behavior in high-dimensional embedding spaces typical of NLP applications. This metric should not be interpreted as an absence of semantic similarity, as Euclidean distance becomes less relevant in high-dimensional spaces due to the curse of dimensionality. Rather, it indicates that the embedding spaces are distant in absolute norm, reflecting differences in the distribution and density of vectors within each semantic space.

The Pearson correlation coefficient of approximately $0.37$ reveals a weak to moderate linear relationship between the log and CTI embeddings. This suggests that while certain embeddings capture comparable relationships between entities, the internal structure and geometric organization of the two embedding spaces differ significantly. The linear alignment is partial, indicating that the two corpora encode semantic information through different dimensional orientations.

The Spearman rank correlation measures the preservation of hierarchical relationships between embeddings. The observed value of approximately $0.38$ indicates that log-based embeddings maintain a semantic hierarchy that is partially aligned with the CTI-derived hierarchy. This suggests that the relative importance and relationships between security concepts are preserved to some degree across both domains, even when absolute positioning differs.

#heading(level : 4, outlined: false)[Node2Vec Embeddings Analysis]
The cosine similarity of approximately $0.42$ for Node2Vec embeddings indicates that the graph structures share certain topological similarities, though the alignment remains moderate. This suggests that specific entities occupy comparable structural roles within both log and CTI graphs, which is consistent with expectations given that both representations follow the STIX 2.1 format. The slightly lower similarity compared to Word2Vec reflects the fact that Node2Vec captures structural proximity and network topology rather than purely semantic relationships.

#heading(level : 4, outlined: false)[Synthesis and Future Directions]
Despite the inherent heterogeneity between operational log data and threat intelligence sources, the transformation of both into STIX 2.1 format enables the emergence of a partial common semantic structure. This shared semantic foundation provides a measurable basis for comparing embeddings derived from Word2Vec and assessing structural alignment through Node2Vec. The moderate similarity values obtained suggest that meaningful cross-domain relationships can be captured, though significant work remains to optimize these representations.

The next step in this section consists of training our different models with the most relevant hyper-parameters in order to maximize both semantic and structural capture. This optimization process will enable us to establish a similarity threshold above which the presence of an APT attack stage becomes probable, and below which an APT attack is either unlikely or remains undetected by the current embedding representations. This threshold determination will be crucial for the practical deployment of the detection framework and will directly impact its sensitivity and specificity in identifying advanced persistent threats.



== Equivalence of cosine similarity measure 

One of the most important aspects for comparing our embeddings derived from Node2Vec was to find an alternative method to cosine similarity that consumes less memory while guaranteeing the same result. Thus, an alternative version of cosine similarity was implemented (see @similarity-cosine-chunked) enabling an iterative version of the cosine similarity calculation process (see @implementation-cosine-similarity).

In order to prove that the two methods are equivalent, four tests were performed (see @cosine_similarity_chunked_classic_1) respectively on:

- *Two identical vectors*: The result of cosine similarity in both chunked and normal versions should be $1$
- Two different vectors: The result of cosine similarity in both chunked and normal versions should be $0$ to demonstrate orthogonality
- *Two opposite vectors*: The result of cosine similarity in both chunked and normal versions should be $−1$ to demonstrate vector opposition
- *Embeddings derived from Word2Vec*: The result of cosine similarity in both chunked and normal versions should be identical for both

Thus, by examining @cosine_similarity_chunked_classic_2 as well as the first complete execution of our framework in @first-result-W2V, we observe that the two methods are identical. 

However, it is important to note that a very slight difference exists between the classic version and the chunked version of cosine similarity and occasionally appears depending on the embeddings being compared. The latter is probably due to data types such as `float32` or `float64` but is sufficiently small to be considered negligible.


== Word2Vec <result-word2vec>

Based on the article "Word2Vec: Optimal hyper-parameters and their impact on natural language processing downstream tasks" @OptiW2VAdewumiLiwickiLiwicki1, several experiments were conducted on hyper-parameters in order to best align our similarity scores with our expectations. The objective is therefore to define a threshold above which it is possible to assert that an APT attack has occurred based on our logs. Similarly, below this same threshold, to assert that an attack is unlikely or at least undetected.

We decided to focus our experiments on three hyper-parameters whose influence on results is significant, while fixing certain parameters such as the use of negative sampling in addition to the Skip-gram architecture, which are better suited to more specific vocabularies such as those found in logs or CTI resources.
Thus, we decided to vary:

- `vector_size = {300, 350, 400}`: Dimension of Word2Vec embeddings. The previously referenced study shows that embedding dimensions larger than 500 are counterproductive and lead to poorer results.

- `window_size = {4, 6, 8}`: Size of the context window. A larger window captures a broader context but takes longer to train. However, it enables better capture of interactions between different entities.

- `epoch = {5, 7, 10}`: Number of Word2Vec training epochs on our corpora. Again, the article appears to show that beyond 10 epochs, execution time increases significantly with relatively little impact on results.

=== Influence of embeddings dimensions on similarity scores

As seen in @results-word2vec-heatmaps, intermediate to high dimensions ($350$–$400$) often yield better results, especially with a medium-sized window ($6$), suggesting an effective trade-off between semantic richness and noise. We also observe that increasing the number of epochs improves most scores, particularly for Cosine, Pearson, and Spearman metrics, indicating more stable and coherent representations.Conversely, Euclidean distance remains low and exhibits limited sensitivity to parameter variations, demonstrating that it is less suitable for comparing these embeddings.

#let b= box(width: 120%)[
  #stack()[
    #figure(
      image("assets/Result/heatmaps_w2v/heatmap_w2v_dim_300.png"),
    )
    #figure(
      image("assets/Result/heatmaps_w2v/heatmap_w2v_dim_350.png"),
    )
    #figure(
      image("assets/Result/heatmaps_w2v/heatmap_w2v_dim_400.png"),
    )
  ]
]

#figure(
  b, 
  caption: [Influence of dimension, epochs (y axis) and context window (x axis) on different similarity metrics like #text(orange)[Cosine], #text(blue)[Euclidean], #text(green)[Pearson], #text(red)[Spearman]. Darker region means higher scores.]
)<results-word2vec-heatmaps>

=== Influence of context window on similarity scores

We observe in #link(<result-curves-w2v-1>)[the following figures [23-25]] that an intermediate window size of approximately $6$ produces the best scores across all embedding dimensions, suggesting an optimal balance between relevant semantic context and noise. Smaller windows of size $4$ appear to capture overly local context, while larger windows of $8$ and above dilute the semantic information, leading to decreased performance. This trend becomes particularly pronounced as the number of epochs increases, demonstrating that even with extended training, a poorly chosen context window fundamentally limits the quality of the learned representations.

#let b = box()[
  #columns(2)[
     #figure(
       image("assets/Result/curves_w2v/window/curve_w2v_dim300_cosine_window.png"),
      caption: []
     )
     #colbreak()
     #figure(
       image("assets/Result/curves_w2v/window/curve_w2v_dim350_cosine_window.png"),
        caption: []
     )
  ]
  
  #figure(
   image("assets/Result/curves_w2v/window/curve_w2v_dim400_cosine_window.png", width: 47%),
    caption: []
  )
]

#figure(
  b,
  numbering: none,
  caption: [Evolution of Cosine Similarity (Max Mean cosine) for dimension 300, 350 and 400 depending on window size for training with #text(blue)[$5$], #text(orange)[$7$] and #text(green)[$10$] epochs]
)<result-curves-w2v-1>


=== Influence of epochs on similarity scores

As seen in @result-curves-w2v-2 , increasing the number of epochs improves similarity scores, demonstrating that additional iterations enable refinement of the vector representations. This effect is particularly pronounced for an intermediate context window of $6$, where progression is more consistent and frequently leads to the highest final scores. Conversely, with a smaller window of size $4$, gains tend to plateau more rapidly, while with a larger window of size $8$, improvement is slower and more limited. This suggests that the positive impact of increasing epochs is strongly dependent on the capacity of the chosen context to provide exploitable semantic information.

#let b = box()[
  #columns(2)[
     #figure(
       image("assets/Result/curves_w2v/epochs/curve_w2v_dim300_cosine_epochs.png"),
     )
     #colbreak()
     #figure(
       image("assets/Result/curves_w2v/epochs/curve_w2v_dim350_cosine_epochs.png"),
     )
  ]
  
  #figure(
   image("assets/Result/curves_w2v/epochs/curve_w2v_dim400_cosine_epochs.png", width: 47%),
  )
]

#figure(
  b,
  caption: [Evolution of Cosine Similarity (Max Mean cosine) for dimension 300, 350 and 400 depending on epochs for training with context window of #text(blue)[$4$], #text(orange)[$6$], #text(green)[$8$]]
)<result-curves-w2v-2>


== Node2Vec <result-node2vec>

Similar to Word2Vec, the results obtained from comparing Node2Vec embeddings are highly sensitive to various training parameters. Consequently, we conducted a comprehensive set of experiments on the most critical parameters. The objective was to determine a threshold value above which an APT infection appears probable. Despite our initial results suggesting that Node2Vec may not be optimally suited for this type of task, we proceeded with systematic testing.

We based our investigation on the paper "Node2Vec: Scalable Feature Learning for Networks" @Node2Vecscalablefeaturelearning to identify meaningful parameter ranges for Node2Vec training. However, given the extensive number of training parameters, we focused our experiments on the three most significant ones:

- `in_out_parameter = {0.45, 3}` : Also called `inOutFactor` in GDS implementation, this parameter determine whether embeddings will capture local communities via breadth first search `q < 1` or structural relation via depth first search `q > 1`. This parameter has a major influence on embeddings geometry and might help determine if its better to look after local communities or global structure for our research.

- `return_parameter = {0.45, 1, 3}` : Also classed `ReturnFactor` in GDS implementation, controle tendency of the random walk to return to the last visited node. A value below `1.0` means a higher tendency. This goes in pair with the `inOutFactor` to determine whether local communities or global structure is more adapted. 

- `dimensions = {32,64}` : Embeddings dimension. Small embeddings have a tendency to loose information where as embeddings that are too large might over-fit.

Once these three parameters were identified for testing, we established the following fixed values:

- `walk_length = 80` : The number of steps in a single random walk.
- `num_walk=15` :  The number of random walks generated for each node.

=== Influence of "inOutFactor" on cosine similarity score

We observe in @result-curves-n2v-1 that increasing the "inOutFactor" tends to improve cosine similarity scores, particularly for higher dimensions of sizes around $64$ and when the return factor is substantial. This indicates that a larger "inOutFactor", which favors broader graph exploration with a more BFS-oriented strategy, better captures structural similarities between nodes. Conversely, for certain configurations (e.g., low dimensionality or intermediate return factor), the effect remains more moderate, suggesting that the impact of "inOutFactor" depends on the trade-off between exploration depth and breadth..

#let b = box()[
  #columns(2)[
    #figure(
      image("assets/Result/curves_n2v/n2v_dim32_cosine_vs_inOutFactor.png"),
    )
    #colbreak()
    #figure(
      image("assets/Result/curves_n2v/n2v_dim64_cosine_vs_inOutFactor.png"),
    )
  ]
]

#figure(
  b,
  caption: [Cosine similarity metric depending on "inOutFactor" for dimension 32 and 64, for a return factor of value #text(blue)[$0.45$], #text(orange)[$1$] and #text(green)[$3$]]
)<result-curves-n2v-1>


=== Influence of "ReturnFactor" on cosine similarity score

Overall, extreme values of the "ReturnFactor" (low $approx 0.5$ or high $approx 3$) yield better scores than the intermediate value of $1$, as seen in @result-curves-n2v-2, which corresponds to a more neutral random walk. A low "ReturnFactor", favoring returns to previously visited nodes, captures fine-grained structural similarities, while a high "ReturnFactor" encourages broader graph exploration, which proves beneficial when combined with a high inOutFactor and larger dimensionality of $64$. The performance drop observed around $"ReturnFactor" = 1$ suggests that an intermediate exploration strategy is less effective for maximizing cosine similarity, and that the choice of "ReturnFactor" must align with the desired degree of exploration and the representational capacity of the embeddings.

#let b = box()[
  #columns(2)[
    #figure(
      image("assets/Result/curves_n2v/n2v_dim32_cosine_vs_ReturnFactor.png"),
    )
    #colbreak()
    #figure(
      image("assets/Result/curves_n2v/n2v_dim64_cosine_vs_ReturnFactor.png"),
    )
  ]
]

#figure(
  b,
  caption: [Cosine similarity metric depending on "ReturnFactor" for dimension 32 and 64 for a in-out factor of value #text(red)[$0.45$] and #text(purple)[$3$]]
)<result-curves-n2v-2>


=== Influence of embeddings dimensions on cosine similarity score

The results observed in @result-heatmaps-n2v demonstrate that embedding dimensionality influences both the magnitude and stability of cosine similarity scores. At dimension 32, scores are slightly higher and remain tightly clustered, indicating more stable embeddings with low sensitivity to variations in "ReturnFactor" and "inOutFactor". At dimension 64, scores are somewhat lower but exhibit greater variability across parameter settings, showing that larger embeddings are more expressive yet also more dependent on appropriate hyper-parameter tuning.

#let b = box()[
  #figure(
    image("assets/Result/heatmaps_n2v/n2v_heatmap_dimensions_32_64.png"),
  )  
]

#figure(
  b,
  caption: [Cosine similarity depending on "ReturnFactor" and "InOutFactor" for embeddings of size 32 and 64]
) <result-heatmaps-n2v>



== Final results : APT logs vs normal logs <result-final-result>
To complement the previous analysis of the various Word2Vec and Node2Vec parameters, we decided to apply our complete framework to a benign dataset obtained from the following GitHub repository #link(<benign-dataset>)[(see Appendix B)]. Since it is relatively difficult to find online benign datasets from different source types such as Squid and Sysmon while corresponding to identical machines, we will rely solely on Sysmon logs in this example. 

This methodology enables us to evaluate the complete framework on a real-world, non-fabricated dataset, thus allowing us to determine the reliability and robustness of the proposed pipeline. Performance measurements will be conducted for each major step of the process.
// dataset generation log graph 92min
// projection + n2v training 90s (return 1.0, inout 0.45n dim 32)
// corpus + w2v training 236s (window 6, epoch 10, dim 400)
// n2v sim + w2v sim 578s

// result  :
// n2v : 0.75 cosine similarity
// w2v : 0.060715287923812866 cosine, pearson 0.51911461353302, spearman 0.5233307550322264, euclidean 0.04962562397122383

=== Dataset Generation

The dataset generation follows the same procedure as described in @result-first-result. However, the data source is modified to correspond to the `Normal.csv` file from` LMD-2022/LMD-2022 [870K Elements]/Labelled LMD-2022/Labelled Subsets/`. After performing a cleaning process to retain only the most relevant EventIDs, we generate a knowledge graph based on our EVTX logs. 

#let tb2 = table(
  columns: 6,
  align: (left, center, center, center, center, center),
  table.header(
    table.cell(fill: header-fill)[Entity Type],
    [Sample Size],
    [Avg. Prop. Count],
    [Avg. Rel. Count],
    [Min. Rel. Count],
    [Max. Rel. Count],
  ),

  [process], [$11498$], [$9.77$], [$144.96$], [$1$], [$2844$],
  [file], [$552$], [$8.0$], [$19.46$], [$1$], [$630$],
  [user_account], [$315$], [$10.0$], [$5129.32$], [$39$], [$9971$],
  [indicator], [$32$], [$2.0$], [$388.63$], [$1$], [$10370$],
  [network_traffic], [$23734$], [$8.0$], [$0.0$], [$0$], [$0$],
  [ipv4_addr], [$529$], [$2.0$], [$0.0$], [$0$], [$0$],
)

#figure(
  tb2,
  caption: [Number and type of entities in benign dataset]
)

#figure(
  image("assets/Result/meta-graph-benign.svg", width : 40%),
  caption: [Metagraph associated to benign metagraph with #text(yellow.darken(10%))[network_traffic] and #text(red)[ipv4_addr]]
)

We observe that the `network_traffic` and `ipv4_addr` entities shows no connections to each other or to other entities in the knowledge graph. This disconnection is attributable to insufficient information regarding incoming and outgoing network traffic, which results from the absence of Squid logs and inherent data limitations within the dataset itself. This also explain the lack of `domain_name` and `url` entities.

The generation of this new graph based on Sysmon logs only has been measured with the time function present in most Unix systems. The execution time and resource consumption metrics are presented in the following result :

#let cb = [
```sh
> time python main.py
________________________________________________________
Executed in    92min    fish           external
```]

#figure(
  cb,
  caption: [Time execution for generation of new dataset based on Sysmon logs],
  supplement: [Result]
)

=== Word2Vec : Corpus and Training

In the case of corpus generation for Word2Vec training, we decided to maintain the same path generation methodology employed in our first set of results in order to ensure comparability. Accordingly, we utilize the following parameters, which permit comprehensive exploration of our log-based knowledge graph across all entity types of our graph and for path lengths ranging from $1$ to $5$:

#let cb = [```python
SETTINGS = [
        # path_limit, max_path_length, start_node, end_node
        (1000000, 5, "network_traffic", ""),
        (1000000, 5, "domain_name", ""),
        (1000000, 5, "process", ""),
        (1000000, 5, "url", ""),
        (1000000, 5, "file", ""),
        (1000000, 5, "indicator", ""),
        (1000000, 5, "","network_traffic"),
        (1000000, 5, "","domain_name"),
        (1000000, 5, "","process"),
        (1000000, 5, "","url"),
        (1000000, 5, "","file"),
        (1000000, 5, "","indicator"),
    ]
```
]

#figure(
  cb,
  caption: [Path taken from the benign logs graph used to construct corpus],
  supplement : [Pseudo-Code],
  kind : "Pseudo-Code"
)

Once the corpus has been constructed, Word2Vec is trained on it using the optimal parameters identified through the experimentation phase presented in @result-word2vec. These parameters include an embedding dimension of $400$, a context window size of $6$, and $10$ training epochs. Time measurements obtained via the time function show :
 

#let cb=[```sh
> time python main.py
________________________________________________________
Executed in   236secs    fish           external
```]

#figure(
  cb, caption: [Execution time for corpus creation and Word2Vec training on benign dataset],
  supplement: [Result]
)

=== Node2Vec : Projection and Training : 

To maintain consistency with the methodology employed in the initial results of @result-first-result, the graph projection is performed on all entities present in the graph. Node2Vec training is then conducted directly using the parameters obtained in @result-node2vec which include a return factor of 1, an in-out factor of 0.45, and an embedding dimension of 32. The execution time measurement yields the following result:

#let cb = [```sh
> time python main.py
________________________________________________________
Executed in   578secs    fish           external
```]

#figure(
  cb, caption: [Execution time for the projection of the graph based on benign dataset and Node2Vec training],
  supplement: [Result]
)


=== Comparison

Once the embeddings from Word2Vec and Node2Vec have been obtained, the next step is to compare them with the embeddings derived from our CTI graph. In the case of Word2Vec, since both corpora are based on the same graph traversals and vocabulary, we can directly reuse the model obtained in the previous results from Section @result-word2vec, thereby achieving computational efficiency. Indeed, for our CTI resources, it is feasible to pre-construct the graph and compute the embeddings well in advance of each log analysis session, provided that the established graph traversals remain identical and concern the same entities. Any addition of new entities would introduce non-comparable information into our corpus, consequently resulting in lower similarity scores.

For Node2Vec, it is also possible to establish embeddings in advance, provided that our encoding is based on the same encoding scheme. Since the encoding arbitrarily assigns unique strings to unique integers, we cannot afford to use a new encoding scheme for a log graph. In cases where different encoding schemes are employed, the structural comparison between the two graphs becomes meaningless.

Thus, once the embeddings have been computed, we can compare them using our various methods, yielding the following results:

#let cb1=[```sh
Calculating Similarities for Word2Vec...
 Cosine similarity: 0.060715287923812866
 Cosine sim. (chunked): 0.060715287923812866
 Euclidean similarity: 0.04962562397122383
 Pearson similarity: 0.51911461353302
 Spearman similarity: 0.5233307550322264
____________________________________________
Executed in    1.62 secs    fish   external
```]

#let cb2 = [```sh
Calculating Similarity for Node2Vec...
 Cosine sim. (chunked): 0.751002540640525
_____________________________________________
Executed in    548.65 secs   fish   external
```]

#let c = columns(2)[
  #cb1
  #colbreak()
  #cb2
]

#figure(
  c,
   caption: [Similarities score obtained by comparing Word2Vec embeddings coming from CTI graph based corpus and benign log based corpus (left), and similarity score obtained by comparing Node2Vec embeddings coming from CTI based Knowledge Graph and Logs based Knowledge Graphs],
   supplement: [Results]
)


=== Result Interpretation

The extremely low cosine similarity ($approx 0.06$) observed between Word2Vec representations constitutes an explicit indicator of the absence of semantic proximity between embeddings derived from the two knowledge graphs. This near-zero value reflects the nonexistence of direct shared context between the represented entities. Conceptually, this result highlights the semantic discontinuity between benign events captured in system logs and the specialized knowledge contained in CTI sources, which primarily describe TTPs as well as IOCs.

Subsequently, the Pearson and Spearman correlation coefficients display moderately high values ($approx 0.52$), suggesting a different correspondence at a greater level. The Pearson coefficient, which measures global linear correlation between dimensions of the vector spaces, indicates that both representations share a comparable geometric structure in their overall organization. Similarly, the Spearman coefficient, sensitive to rank similarity rather than absolute values, confirms the existence of a coherent structure between the two spaces. This convergence of global correlations, despite the local divergence captured by cosine similarity, reveals that both knowledge graphs are organized according to analogous topological principles. In other words, even in the absence of direct conceptual overlap, the underlying geometry of the embedding spaces exhibits common structural regularities.

The normalized Euclidean distance, which also remains low, corroborates observations derived from cosine similarity, confirming that no significant point-to-point proximity exists in the aligned space. This convergence of local metrics reinforces the hypothesis that entities from both graphs occupy distinct regions of the vector space, without appreciable semantic overlap.

Finally, the high cosine similarity obtained with Node2Vec ($approx 0.75$) contrasts a lot with Word2Vec results and provides complementary insight. This elevated value demonstrates that the topological structure of both knowledge graphs is similar, independent of their semantic content. Node2Vec, by capturing neighborhood properties and connectivity patterns of graphs, reveals a structural homology where both networks share comparable organizational motifs. However, this highlights a shortcoming of Node2Vec in identifying anomalies between two graphs This limitation was previously addressed in @meth:tools-algo where graphs sharing the same structural properties but differing in specific attribute values seems to fail to effectively capture anomalies.

The total execution time of the framework, given that our knowledge base was constructed, encoded, projected, and used for training Word2Vec and Node2Vec upstream of our analysis, reveals a total runtime of 2 hours, 24 minutes, and 14 seconds, with the majority of this time devoted to creating our log knowledge graph.

#pagebreak()
= Discussion <discussion>

This section aims to explain and justify the results produced by our framework across the presented datasets. We will then establish the relevance of our contribution by positioning it within the existing state of the art. Following this, we will examine the limitations of the project and identify potential improvements. Finally, we will outline future research directions that demonstrate significant potential.

// - On remarque que la détection via comparaison sémantique (Word2Vec) est potentiellement efficace et pertinente car la cosine similarity est relativement haute pour un dataset infecté et relativement faible pour un dataset begnin.

// - On remarque que la détection via comparaison structurelle n'est pas forcément efficace dans ce framework de par le fait que la cosine similarity issue de Node2Vec reste similaire. Cette mesure est donc pas pertinante pour de la détection, cependant elle peut être utilisée en parallèle pour garantir que la comparaison entre les embeddings se fait bien sur une même structure.

// - On remarque que pearson et spearman indique une correlation entre la comparaison d'embeddings issus de Word2Vec, cependant les métriques n'indique aucunement la similarité entre les deux ensembles mais plutôt si les deux ensembles sont pertinent  comparer

// - Il est important de noter que Node2Vec prend concidérablement plus de temps que Word2Vec de part plusieurs points : 
//   - Besoin d'encoder tout les strings du graphes car Neo4j ne supporte pas la projection de string. Préprocessing plus long
//   - La projection de graphe se fait sur un grand nombre d'entitées (IOC $approx 1M$ d'entités)
//   - L'entrainement de Node2Vec via la librairie GDS est soumise à un paywall qui limite le nombre de coeur maximum utilisé à 4. 

//   - Les embeddings utilisé, même dans des cas de dimensions réduite à 32 et l'usage de float sur 32bits, prennent une quantités de mémoire importante et des ressource CPU non négligeable. Une solution est de passer par le GPU cependant par volonté de compatibilité matérielle méthode proposée via le CPU (COsine similarity chunked)

// - Le framework reste très variables de ses inputs. Une analyse va dépendre de la qualité des logs receuillie, de la qualité de la knowledge base, de la manière dont le corpus va être formé, et de la manière dont les hyper paramètres vont être manipulés. 

// - Nous pensons que le framework peut grandement bénéficier d'un apport du machine learning dans sont traitement des logs pour en faire des KG basé sur des logs. Mais aussi utilisé dans l'ensemble des règles de traitement des strings pour la formation du corpus. L'objectif final étant de dépendre du moins possible des entrées de l'utilisateur

// - Nous pensons aussi que l'alignement des embeddings peut se faire selon des anchos précise (alias des mots précis du vocabulaire) tel que "indicator", "malware", et autre mots clés afin d'aligner au mieux les embeddings et déterminer plus correctement la similarité.

// - Nous pensons que la méthode d'analyse sémantique et structurelle peuvent être compatible entre elle voire même complémentaire, plus de test doivent être conduits cependant un tradeoff niveau temps d'exécution est à prendre en compte. Certaines optimisation peuvent être faites sur l'encodage de graphe, le choix des hyper paramètres ou encore la création de nos knowledges graph en database relationelle.

// - Il est important de noter que notre framework ne permet pas de remplacer une analyse sur les logs complète par un expert mais peut être un bon outils sur le coté qui servirai d'indicateur, d'ou le besoin d'automatiser au plus les taches par du ML. Ce framework peut estimer si une attaque par APT a eu lieux ou non mais pas précisément quelle APT. Il pourrait être judicieux de suivre un processus itératif de ce framework où tout d'abord on teste si oui ou non on trouve indicateur d'APT, et par la suite comparer à des knowledge base plus orientées sur certaines APT. 

// - Il est important de noter qu'une détection positive par notre outils peut être un faux postif de sorte que certaines actions laissent à penser un APT. Tandis qu'une non détection par notre outils ne garanti aucunement la non présence d'attaque par APT. Cela rejoins le point fait sur la qualité de la Knowledge BAse

== Interpretation 
The experimental results obtained in this work highlight a marked difference between the effectiveness of semantic approaches via Word2Vec and structural approaches via Node2Vec for the detection of activities associated with APTs.

#let tb_results = table(
  columns: 5,
  align: (left, center, center, center, left),
  table.header(
    table.cell(fill: header-fill)[Case],
    [Word2Vec \ Cosine],
    [Pearson \ / Spearman],
    [Node2Vec \ Cosine],
    [Interpretation],
  ),

  [Before opti. \ (infected)], [$approx 0.53$], [$approx 0.38$], [$approx 0.42$], [Partial detection],
  [After opti.  \ (infected)],  [$approx 0.55$], [$approx 0.46$], [$approx 0.75$], [Detection],
  [After opti. \ (benign)],    [$approx 0.06$], [$approx 0.52$], [$approx 0.75$], [No detection],
)

#figure(
  tb_results,
  caption: [Similarity metrics between Node2Vec and Word2Vec embeddings for datasets containing APT infections and benign activity]
) <framework-result>

The semantic analysis based on Word2Vec shows encouraging performance as demonstrated in @framework-result. Indeed, the cosine similarity calculated between embeddings derived from the log graph and those from the CTI graph is significantly higher when the logs correspond to an infected dataset, and relatively low in the case of a benign dataset. This observation suggests that Word2Vec successfully captures relevant semantic regularities between entities and relationships derived from logs (processes, domains, indicators, STIX relationships, etc.) and those describing known APT behaviors in CTI databases. The observed separation between infected and benign datasets indicates that semantic similarity constitutes an exploitable indicator for estimating the potential presence of APT activity.

Conversely, the structural comparison based on Node2Vec does not effectively distinguish between the two scenarios. The cosine similarity values obtained remain globally identical, regardless of whether the analyzed dataset is malicious or benign. This suggests that, within the scope of this framework, the overall structure of the log and CTI graphs is either too similar or too generic to serve as a discriminating criterion. However, this structural analysis retains indirect utility as it enables verification that the compared embeddings are derived from graphs sharing a compatible structure, thereby ensuring the methodological validity of the semantic comparison.

Statistical correlation analysis using Pearson and Spearman coefficients reveals significant correlations in the similarity distributions derived from Word2Vec embeddings. Importantly, these metrics serve a distinct analytical purpose: they evaluate the consistency and appropriateness of the comparison methodology rather than directly measuring semantic distance between embedding sets. While they confirm that score variations are systematically correlated, they do not themselves constitute proximity measures in the semantic space.

Finally, the performance measurement underscores a substantial contrast between the two embedding approaches. Word2Vec exhibits notably lighter computational demands and better execution speed, whereas Node2Vec generates high computational costs across multiple factors which include extended processing time, elevated memory consumption, and intensive CPU usage. These performance disparities might have implications for the framework's practical deployment feasibility and its ability to scale in operational environments if Node2Vec is kept as a relevant embeddings generation method for other structural based metrics.

== Comparison with State of the Art

The results obtained align coherently with existing work presented in the @litterature-review, while highlighting certain specificities of the proposed approach.

Unlike frameworks such as Open-CyKG @Sarhan2021-OpenCyKG or AttacKG @AttackKG, which primarily rely on semantic extraction from unstructured textual reports or on templates heavily dependent on MITRE ATT&CK (see @rev:cti-to-kg), the proposed framework distinguishes itself through the direct integration of operational logs and standardized CTI bases via STIX 2.1 @stix2.1. This integration enables direct comparison between observed behaviors and documented knowledge, an aspect that remains under-explored in the literature (see @rev:gap).

The semantic analysis performance aligns with observations made in research on semantic similarity in knowledge graphs (see @rev:log-to-kg). Several studies demonstrate that simple textual embeddings, when properly contextualized, can outperform purely structural embeddings for conceptual similarity tasks. The results obtained with Word2Vec confirm this trend, particularly in a domain such as cybersecurity where identifiers, labels, and relationships carry strong semantic weight despite the absence of strict natural language.

Conversely, the limitations observed with Node2Vec are also consistent with the state of the art. Numerous works emphasize that structural embeddings effectively capture communities or topological patterns but struggle to discriminate behaviors when graphs share similar global structures or when discriminative signals reside more in the semantics of entities than in their connectivity. In this context, the structure of STIX graphs derived from logs and CTI is largely imposed by the standard, which reduces Node2Vec's ability to extract significant differences.

Furthermore, compared to current industrial approaches (SIEM, EDR, XDR), this framework does not aim for real-time detection or complete kill chain reconstruction, but rather a global similarity estimation between observed traces and known APT behaviors (see @rev:graph-comp). It thus positions itself as a complementary, exploratory, and analytical tool, rather than as a new operational detection system (see @rev:apt-detect).

Finally, unlike approaches based on Graph Neural Networks or supervised models, the proposed framework remains unsupervised and does not require annotated data, which constitutes a notable advantage in a context where public APT datasets are rare, incomplete, or biased. This methodological choice reflects a trade-off between expressiveness, interpretability, and experimental feasibility.

== Limitations

Several limitations must be considered when interpreting the results.

First, the framework is heavily dependent on the quality of its inputs. The relevance of the analyses relies on the completeness and reliability of the collected logs (Sysmon and Squid), as well as on the richness and currency of the CTI knowledge base derived from MITRE and MISP. Incomplete, noisy, or poorly normalized logs can compromise graph construction and, consequently, the quality of the generated embeddings.

Second, the construction of the log graph relies on rules manually defined by the user to approximate the STIX 2.1 model. This approach introduces a strong dependency on human choices and limits the framework's generalizability to other environments or log formats. It may also introduce structural biases in the constructed graph.

Third, the use of Node2Vec presents significant technical constraints. The prerequisite encoding of character strings, necessitated by Neo4j's projection limitations, considerably extends the preprocessing phase. Moreover, the size of the projected graph, which can reach approximately one million IOCs, combined with the restrictions of the Graph Data Science library (notably the four-core CPU limitation), renders this approach computationally expensive and difficult to scale in certain contexts.

Furthermore, the framework does not enable precise identification of which APT is responsible for detected activity. It is limited to estimating global similarity between observed logs and a generic CTI knowledge base. A positive detection may therefore correspond to a false positive, as certain legitimate activities can exhibit semantic similarities with APT behaviors. Conversely, the absence of detection in no way guarantees the actual absence of an attack.

Moreover, this framework cannot replace comprehensive log analysis performed by a cybersecurity expert. It should be considered as a decision-support tool, providing a complementary indicator rather than a definitive verdict.

Finally, a critical limitation arises from the rarity of publicly available benign datasets containing Sysmon and Squid logs. As a result, evaluating the framework's performance on a single external benign dataset is likely insufficient to conclusively establish whether the proposed method effectively distinguishes malicious APT behaviors from legitimate operational patterns. This validation gap is especially concerning since benign corporate activities can present structural similarities to certain attack phases such as lateral movement versus legitimate remote administration, data exfiltration versus scheduled backups. Without access to diverse benign log datasets, accurately quantifying the risk of false positives in real-world deployments remains challenging. Nevertheless, when framing this work as a proof of concept, a meaningful comparison between the two datasets can still be conducted.

== Future Work
Several methods for improvement and future research can be conceived to enhance the framework's robustness and efficiency.

A first direction involves integrating additional machine learning techniques to automate the transformation of logs into knowledge graphs. ML or deep learning-based approaches could enable automatic extraction of relevant entities and relationships, thereby reducing dependence on manual rules and improving the framework's generalizability across different environments just as demonstrated in @rev:log-to-kg.

Another avenue concerns improving the alignment of embedding spaces. The use of explicit semantic anchors, such as central keywords from the CTI vocabulary (_"indicator"_, _"malware"_, _"attack-pattern"_, _"campaign"_, etc.), could enable better alignment between embeddings derived from log graphs and those from CTI graphs, thus enhancing the precision of similarity measures.

Moreover, a more thorough combination of semantic and structural approaches merits exploration. Although Node2Vec did not prove to be useless in this context, a more refined integration of structural knowledge, potentially through other embedding methods or graph neural networks, could provide complementary information to semantic analysis and might overcome challenges found in @rev:cti-to-kg to @rev:graph-comp. However, this combination must be evaluated with consideration of the trade-off between analytical gain and computational cost.


In addition, an iterative framework approach could be developed. Initially, the system would serve to estimate the presence or absence of APT indicators in a generic manner. Subsequently, a more targeted analysis could be conducted by comparing logs to knowledge bases specialized in specific APTs or campaigns. Such an approach would allow for progressively refined analysis while maintaining controlled execution time.

Finally, the most important direction for future work would be to benchmark the proposed approach against detection tools currently deployed in professional environments, such as SIEM systems, EDR solutions, or MITRE ATT&CK-aligned detection frameworks. The approach would involve executing both existing tools and the pipeline developed in this work on a common log dataset containing APT scenarios and benign activities, then comparing results using standardized metrics such as detection rate, false positive count, time-to-detection, and ability to reconstruct coherent attack chains. 

This comparison would specifically assess the extent to which the graph similarity and semantic embedding-based approach provides added value over event correlation mechanisms or rule-based systems currently in production. However, implementing such an experimental protocol requires access to commercial tools, realistic datasets, and integration capabilities which exceed the time and logistical constraints of this thesis. This limitation justifies postponing this assessment to future work, ideally conducted in collaboration with a SOC.

#pagebreak()
= Conclusion <conclusion>

==  Research Context and Problem Statement

In a context where Advanced Persistent Threats are becoming increasingly sophisticated and stealthy, it is no longer realistic to consider any system as entirely secure. The challenge has therefore shifted from attempting to fully prevent attacks to reducing their likelihood, containing their impact, and restoring systems to a healthy and operational state as efficiently as possible. It is within this context that this research is situated. This thesis has presented an approach for transforming system logs into knowledge graphs and comparing them, at both semantic and structural levels, with a knowledge base also represented as a knowledge graph and constructed using the STIX 2.1 standard, with the objective of determining whether an APT attack has occurred. This approach allows us to address several key questions, including the feasibility of converting heterogeneous log data into graph representations and enriching them accordingly. It also seems to demonstrate success in comparing these graph embeddings against a structurally equivalent knowledge base to assess the likelihood of an intrusion, though more extensive experimentation on diverse benign and malicious datasets is still required. 

== Key Results

The set of experiments and the obtained results demonstrate the feasibility of converting system logs into knowledge graphs for the purpose of both semantic and structural comparison. The results indicate that embedding-based comparisons relying on semantic algorithms, such as Word2Vec, seems to be more effective at revealing potential intrusions, whereas algorithms primarily focused on graph structure appear to be not relevant in this context. These conclusions are supported by the use of multiple evaluation metrics, including cosine similarity, Pearson correlation, and Spearman correlation, applied across the different proposed algorithms. However, additional extensive experiments need to be performed on datasets combining both benign and infected samples in order to develop a production-ready solution rather than remaining at the proof-of-concept stage.

== Limitations

However, user interaction remains a significant component throughout the entire framework, which limits the possibility of proposing the approach as a fully parallel or autonomous analysis method. Furthermore, the framework is highly dependent on the quality of its inputs, and improper calibration of hyper parameters for Node2Vec and Word2Vec can lead to substantially different results. In addition, maintaining an up-to-date and sufficiently comprehensive knowledge base is essential to enable more accurate comparisons. This aspect must therefore be taken into consideration, as the construction and continuous enrichment of the knowledge base is a time-consuming process, often requiring several days or even weeks.

== Future Work

In line with the objective of reducing user dependency, it could be valuable to develop automated methods for corpus construction and for logs transformations into knowledge graphs based on machine learning techniques. Such approaches could particularly well suited to scenarios where a large number of simple rules can be applied, as is the case when determining whether information extracted from logs is sufficiently relevant to be retained. Furthermore, rather than considering structural or semantic aspects in isolation, it may be beneficial to combine these approaches in a complementary manner, provided that the associated trade-off in computational time remains acceptable. Finally, an iterative extension of the proposed framework could be explored, whereby an initial positive detection of an APT attack would trigger a more fine-grained comparison based on IoCs, enabling the identification of a specific APT group.


#pagebreak()


#set heading(numbering: none)

#heading(level: 1, numbering: none)[Appendices]

#heading(level: 2, )[ Appendix A : Code Snippets]<appendix-a>


#heading(level: 3, outlined: false)[Log data to knowledge graph]

#let cb1 = [
```python
def parse_squid_log_line(line: str) -> dict:
  parts = line.strip().split()
  return {
      "timestamp": parts[0],                # Epoch time in ms
      "elapsed_time_ms": parts[1],          # Response time in ms
      "client_ip": parts[2],                # Client IP
      "cache_code": parts[3],               # Cache response Example: TCP_MISS/200
      "bytes": parts[4],                    # Size in bytes
      "method": parts[5],                   # HTTP Method (GET/POST...)
      "url": parts[6],                      # URL queried
      "user": parts[7],                     # Authenticated user or "-"
      "hierarchy_code": parts[8],           # Destination IP and hierarchy
      "content_type": parts[9]              # Content of response: text/html
  }

def parse_squid_log_file(directory: str) -> list[dict]:
  log_entries = []
  for line in concatenated_temporary_file:
      log_entry = parse_squid_log_line(line)
      log_entries.append(log_entry)
  return log_entries

def parse_squid_log_dir(directory: str) -> str:
  temp_file_path = create_temp_file()  # temp file for all squid concatenation
  concatenate_all_file_from(directory) # concatanate all squid log file
  return temp_file_path
```
]

#figure(
  cb1,
  caption : [Parsing Squid logs files into a dict of list],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
) <squid-kg-pseudo-parsing>

#let cb2 = [
```python
import csv
def parse_csv_logs(csv_file):
  result = []
  with open(csv_file, 'r', encoding='utf-8') as f:
      reader = csv.DictReader(f)
      for row in reader:
          result.append(dict(row))
  return result
```
]

#figure(
  cb2,
  caption : [Simple parsing Sysmon logs files into a list of dictionary],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
) <sysmon-kg-pseudo-parsing>

#let cb = ```python
def process_squid_logs(logs_dict, neo4j_handler):
  for log in logs_dict:
    ...
    # Extract domain name from URL
    domain_name = extract_netloc(log['url'], strip_www=False)

    # Create network_traffic node (CREATE mode)
    network_traffic_props = {...}
    neo4j_handler.create_node('network_traffic', network_traffic_props, merge=False)

    # Create url node (CREATE mode)
    url_props = {'value': log['url']}
    neo4j_handler.create_node('url', url_props, merge=True)

    # Create domain_name node (MERGE mode)
    domain_props = {'value': domain_name}
    neo4j_handler.create_node('domain_name', domain_props, merge=True)
    
    if is_valid_ipv4(client_ip): # Create first ipv4_addr node for client
        client_ip_props = {...}
        neo4j_handler.create_node('ipv4_addr', client_ip_props, merge=True)
        neo4j_handler.create_relation(...) # rel network_traffic -> ipv4_addr (SRC_REF)

    if is_valid_ipv4(server_ip): # second ipv4_addr node for server
        server_ip_props = {...}
        neo4j_handler.create_node('ipv4_addr', server_ip_props, merge=True)
        
        neo4j_handler.create_relation(...) # rel network_traf. -> ipv4_addr(DST_REF)
        neo4j_handler.create_relation(...) # rel domain_n. -> ipv4_addr (RESOLVE_TO)
    
    neo4j_handler.create_relation(...) # rel network_traf. > domain_name (CONNECT_TO) 
    neo4j_handler.create_relation(...) # rel network_traffic -> url (CONNECT_TO)
    neo4j_handler.create_relation(...) # rel url -> domain_name (CONTAINS)
```


#figure(
  cb,
  caption : [Generating graph from dictionary of Squid log],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
) <squid-kg-pseudo-node-rel>

#let cb = [```python
def process_sysmon_logs(sysmon_logs, neo4j_handler):
  for sysmon_dict in sysmon_logs:
    event_id = sysmon_dict.get("EventID")
    if event_id == EVENT_ID.get("PROCESS") :
        process_processes(sysmon_dict, neo4j_handler) # only one given as an example
    elif event_id == EVENT_ID.get("NETWORK"):
        process_network(sysmon_dict, neo4j_handler)
    elif event_id == EVENT_ID.get("FILE"):
        process_file(sysmon_dict, neo4j_handler)
    elif event_id == EVENT_ID.get("DNS"):
        process_dns(sysmon_dict, neo4j_handler)

    if sysmon_dict.get("RuleName"):
        process_technique(sysmon_dict, neo4j_handler)
```]

#figure(
  cb,
  caption : [Generating graph from dictionary of Sysmon log],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
) <sysmon-kg-pseudo-node-treat>


#let cb = [```python
def process_processes(process_dict, neo4j_handler):
  """
  Create or merge process node based on sysmon logs
  """

  # Create dict for process properties
  process_props = {
    "ProcessGuid": process_dict.get("ProcessGuid"),
    "ProcessId": process_dict.get("ProcessId"),
    "Image": process_dict.get("Image"),
    "Integrity": process_dict.get("Integrity", ""),
    "CommandLine": process_dict.get("CommandLine", ""),
    "Hash": process_dict.get("Hash", ""),
  }
  file_props = {...}
  user_props = {...}

  # create node process
  neo4j_handler.create_node("process", process_props, merge=True)

  # If file name exists (non-empty), create/merge File node and relation EXECUTES
  if file_props.get("name"):
    # merge file node
    neo4j_handler.create_node("file", file_props, merge=True)

    neo4j_handler.create_relation(...) # rel Process -> File of type EXECUTES
    # if user exist, create/merge user entity, relation EXECUTED_BY to process
    if user_props.get("id"):
        # merge user node (use id as unique key)
        neo4j_handler.create_node("user_account", user_props, merge=True)

        neo4j_handler.create_relation(...) # rel Process -> User of type EXECUTED_BY

  # if a parent guid exist, create/merge the parent and create relationship
  parent_guid = process_dict.get("ParentProcessGuid")

  if parent_guid and parent_guid != process_props["ProcessGuid"]:
      parent_props = {...}
      neo4j_handler.create_node("process", parent_props, merge=True)
      neo4j_handler.create_relation(...) # rel Process -> Process of type CHILD_OF
```]

#figure(
  cb,
  caption : [Pseudo-code for managing "process" entities],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
) <sysmon-kg-pseudo-process-treat>

#heading(level: 3, outlined: false)[Preprocessing : Corpus]

#let cb = [```python
def build_corpus_from_paths(handler, path_limit, max_path_length, start_node,end_node):
  q = f"""
  MATCH p=(n{start_node})-[r*1..{max_path_length}]->(m{end_node})
  WHERE length(p) > 0 AND elementId(n) < elementId(m)
  RETURN 
    apoc.coll.flatten([
      x IN nodes(p) | 
        apoc.coll.flatten([
          labels(x),
          [k IN keys(x) | k + ':' + toString(x[k])]
        ]) + ['---']  // node separator
    ]) AS nodes,
    [y IN relationships(p) | type(y)] AS relationships
  LIMIT {path_limit}
  """
  corpus = []
  result = handler.execute_query(q)
  for record in result:
      nodes,  rels = record["nodes"], record["relationships"]
      corpus.append(create_phrase(nodes, rels))
  return corpus
```]

#figure(
  cb,
  caption : [Pseudo-code querying paths from Neo4j databse],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
) <preprocess-corpus>

#let cb=[```python
def create_phrase(nodes_list, relations_list):
  seen_nodes = [] # list of { "name": str, "properties": [(k,v), ...] }
  current_node = None

  for item in nodes_list:
    if item == NODE_SEPARATOR:
      if current_node is not None: # end of current node
        seen_nodes.append(current_node)
        current_node = None
        
    elif ":" not in item: # this item is a node name
      current_node = { "name": item, "properties": [] } 
      
    else: # item is a "key:value" pair
      key, value = split_key_value(item)  
      if key in KEPT_PROPERTIES and value_is_meaningful(value):
        if key == "timestamp":
          value = normalize_timestamp_to_hour_period(value)
        elif key in ("src_port", "dst_port"):
          value = map_port_to_well_known_name(value)
        ...
  #construct phrases    
  parts = []
  
  for i, node in enumerate(seen_nodes):
      node_desc = f"node {node['name']}"
      if node["properties"]:
          props_text = join_properties_as_text(node["properties"])  # "k v k2 v2 ..."
          node_desc += f" with properties {props_text}"
      parts.append(node_desc)

      # add relation between this node and the next (if present)
      if i < len(seen_nodes) - 1 and i < len(relations_list):
          parts.append(f"reference via {relations_list[i]}")

  return " ".join(parts) # return the full phrase (single string)
```]

#figure(
  cb,
  caption : [Pseudo-code creating phrases and denoising data],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
) <preprocess-corpus-2>



#let cb = [```python
def write_corpus_in_file(file_name, corpus, append=False):
  mode = 'at' if append else 'wt' # opening mode
  
  with gzip.open(file_name, mode, encoding='utf-8') as f:
    for line in corpus:
      f.write(line + '\n')
  
  action = "append" if append else "create"
  print(f"File '{file_name}' {action} with succes ({len(corpus)} lines added)")
```]

#figure(
  cb,
  caption: [Saving or appending corpus file],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<preprocess-corpus-3>

#heading(level: 3, outlined: false)[Preprocessing : Encoding]

#let cb = ```python
...
for node in node_list:
  props = self.get_node_properties(node)
  
  for prop in props:
    if prop in propertie_list:
      encoded_prop_name = f"encoded_{prop}" # Encode string property

      # Get all unique values for this property
      query = f"""CYPHER QUERY"""
      results = self.execute_query(query)
  
      # Create encoding mapping
      encoder_key = f"{node}.{prop}"
      if encoder_key not in self.encoder:
        self.encoder[encoder_key] = {}

      for record in results:
        value = record['value']
        if value not in self.encoder[encoder_key]:
          # Assign unique global integer
          self.encoder[encoder_key][value] = global_counter
          global_counter += 1

      for value, encoded_value in self.encoder[encoder_key].items():
        update_query = f"""CYPHER QUERY""" # insert value back in db
        self.execute_query(update_query)

      # Add encoded property to projection
      if encoded_prop_name not in  encoded_properties_list:
        encoded_properties_list.append(encoded_prop_name)
        
  # Save encoder dictionary if requested and max value
  ...
```

#figure(
  cb,
  caption: [For each unique string in the concerned entities, encode them and re-insert them],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<preprocess-encoding-1>



#let cb = [```python
result = self.gds.graph.project(
  graph_name,
  node_list, 
  ['*'], # all relationship 
  nodeProperties=encoded_properties_list
)
return result[0] if result else None
```]

#figure(
  cb,
  caption: [For each unique string in the concerned entities, encode them],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<preprocess-encoding-2>

#heading(level: 3, outlined: false)[Embeddings Generation]

#let cb = [
```python
def train_w2v(corpus_file):
  sentences = GzLineSentences(corpus_file)  # phrase iterator

  model = Word2Vec(
    sentences=sentences,
    vector_size=500,  
    window=5,
    min_count=1,
    workers=6, 
    sg=1,
    hs=0,
    negative=5
    epochs=5
  )
```]

#figure(
  cb,
  caption: [Training of Word2Vec based on corpus],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<embedding-gen-1>


#let cb = [```python
if not self.gds_graph_exists(graph_name):
  return None

graph = self.gds.graph.get(graph_name)
result = self.gds.node2vec.stream(
  graph,
  embeddingDimension=embedding_dim,
  walkLength=walk_length,
  walksPerNode=walks_per_node,
  returnFactor=return_factor,
  inOutFactor=in_out_factor
)
```]



#figure(
  cb,
  caption: [Generating embeddings of Node2Vec based on a projected graph],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<embedding-gen-2>

#heading(level: 3, outlined: false)[Similarity functions]

#let cb = [```python
def cosine_similarity(embeddings_1, embeddings_2):
    embeddings_1 = embeddings_1 / np.linalg.norm(embeddings_1, axis=1, keepdims=True)
    embeddings_2 = embeddings_2 / np.linalg.norm(embeddings_2, axis=1, keepdims=True)
    S = embeddings_1 @ embeddings_2.T
    return np.mean(np.max(S, axis=1))

```]

#figure(
  cb,
  caption: [Cosine Similarity from `sklearn.metric.pairwise`],
  supplement: [Pseudo-code]
)<similarity-cosine-sk>

#let cb = [```python
from sklearn.metrics import pairwise_distances_chunked

def cosine_similarity_chunked(embeddings_1, embeddings_2, n_jobs=8, align=True):
    # create chunk generator
    # metric='cosine' gives distances, we will 1 - distances to get similarity
    print(" Computing cosine distances chunked...")

    # metric='cosine' donne des distances, on convertira en similarité avec 1 - distance
    chunk_generator = pairwise_distances_chunked(
        embeddings_1,
        embeddings_2,
        metric='cosine',
        n_jobs=n_jobs,
    )

    total_max_similarity = 0.0
    total_rows = 0

    for chunk in chunk_generator:
        similarity_chunk = 1 - chunk

        max_similarities = np.max(similarity_chunk, axis=1)

        total_max_similarity += np.sum(max_similarities)
        total_rows += len(max_similarities)

    mean_max_similarity = total_max_similarity / total_rows
    return mean_max_similarity
```]

#figure(
  cb,
  caption: [Iterative Cosine Similarity via Cosine Distance],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<similarity-cosine-chunked>

#let cb = [```python
def euclidean_similarity(embeddings_1, embeddings_2, align=True):
  if align:
   embeddings_1 = align_embeddings(embeddings_1, embeddings_2)
  if embeddings_1.shape[0] != embeddings_2.shape[0]:
      raise ValueError("embeddings_1 and embeddings_2 must have same shape")

  p_s_flat = np.array(embeddings_1).flatten()
  p_t_flat = np.array(embeddings_2).flatten()

  euclidean_distances = np.sqrt(np.sum((p_s_flat - p_t_flat)**2))
  similarity = 1.0/(1.0+euclidean_distances)
  return similarity
```]

#figure(
  cb,
  caption: [Implementation of euclidean similarity normalized],
  supplement : [Pseudo-Code],
  kind : "Pseudo-Code"
) <similarity-euclidean>

#let cb = [```python
def pearson_similarity(embeddings_1, embeddings_2, align=True):
  if align:
    embeddings_1 = align_embeddings(embeddings_1, embeddings_2)
  p_s_flat = np.array(embeddings_1).flatten()
  p_t_flat = np.array(embeddings_2).flatten()
  correlation, _ = pearsonr(p_s_flat, p_t_flat)
  return correlation
```]

#figure(
  cb,
  caption: [Implementation of Pearson correlation],
  supplement : [Pseudo-Code],
  kind : "Pseudo-Code"
) <similarity-pearson>

#let cb = [```python
def spearman_similarity(embeddings_1, embeddings_2, align=True):
  if align:
   embeddings_1 = align_embeddings(embeddings_1, embeddings_2)

  p_s_flat = np.array(embeddings_1).flatten()
  p_t_flat = np.array(embeddings_2).flatten()

  correlation, _ = spearmanr(p_s_flat, p_t_flat)

  return correlation
```
]
#figure(
  cb,
  caption: [Implementation of Spearman's rank correlation],
  supplement : [Pseudo-Code],
  kind : "Pseudo-Code"
) <similarity-spearman>

#heading(level : 3, outlined: false)[Embeddings Alignment]

#let cb = [```python
def align_embeddings_orthogonal_procrustes(embeddings_1, embeddings_2):
  if embeddings_1.shape != embeddings_2.shape:
    raise ValueError("Emdeddings should have same shape")

  X = embeddings_1.copy()
  Y = embeddings_2.copy()

  R, _ = orthogonal_procrustes(Y, X)

  aligned_embeddings_2 = Y @ R

  return aligned_embeddings_2, R
```]

#figure(
  cb,
  caption: [Embeddings Alignment with orthogonal Procrustes],
  supplement: [Pseudo-Code],
  kind : "Pseudo-Code"
)<emb-alignment-procrustes>

#heading(level: 3, outlined: false)[Result and experiments : First Result]

#let cb = [```python
# Regarding Word2Vec
  CREATE_CORPUS = True
  ...
  SETTINGS = [
    # path_limit, max_path_length, start_node, end_node
    (1000000, 5, "network_traffic", ""),
    (1000000, 5, "domain_name", ""),
    (1000000, 5, "process", ""),
    (1000000, 5, "url", ""),
    (1000000, 5, "", "file"),
    (1000000, 5, "indicator", ""),
  ] 
  ...
  if CREATE_CORPUS:
    for setting in SETTINGS:
      path_limit, max_path_length, start_node, end_node = setting
      corpus = build_corpus.build_corpus_from_paths(
        handler,
        path_limit,
        max_path_length,
        start_node,
        end_node)
      build_corpus.write_corpus_in_file(filename, corpus, append=True)
```]

#figure(
  cb,
  caption: [Settings used for corpora generation. Each parameter is explained in @implementation-corpus-creation],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<result-pseudo-corpus>

#let cb = [```python
PROJECT_GRAPH = True
...
if PROJECT_GRAPH:

  if not LOCAL: # CTI KG
    handler.project_graph_gds(
      "test_graph",
      ["indicator", "process", "user_account", "file", "network_traffic", "url","domain_name","ipv4_addr"],
      ["labels","command_line", "name","x_misp_name","name","hashes","src_port","dst_port","protocol", "type", "value"],
      all_nodes=False,
      all_properties=False,
    )
  else : # Log KG
    handler.remove_encoded_properties()
    handler.project_graph_gds("test_graph", all_nodes = True, all_properties = True,)
```]

#figure(
  cb,
  caption: [Settings used for graph projection.],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<result-pseudo-projection>

#let cb = [```python
TRAIN_W2V = True
...
if TRAIN_W2V:
  corpus_file = "corpora/corpus-local.gz"
  model = w2v.train_w2v(corpus_file, epoch=3, window=5, vector_size=128)

  corpus_file = "corpora/corpus-cylab.gz"
  model = w2v.train_w2v(corpus_file, epoch=3, window=5, vector_size=128)
```]

#figure(
  cb,
  caption: [Word2Vec embeddings Generation],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<result-pseudo-w2v_embeddings>

#let cb = [```python
CREATE_EMBEDDING_N2V = True
...
if CREATE_EMBEDDING_N2V:
  result = handler.run_gds_node2vec(
                  "test_graph",
                  embedding_dim=128,
                  walk_length=80,
                  walks_per_node=10,
                  return_factor=1.0,
                  in_out_factor=1.0
              )
  embeddings_filename = f"n2v_embeddings/{GRAPH_NAME}-embeddings.json"
  save_embeddings_json(result, embeddings_filename)
```]

#figure(
  cb,
  caption: [Node2Vec embeddings Generation.],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<result-pseudo-n2v_embeddings>

#let cb1 = [
```python
if CALCULATE_SIMILARITY_N2V:
  print("Loadings embeddings...")
  embeddings_1 = similarity.load_embeddings(LOG_EMBEDDING_JSON, dtype=np.float32)
  embeddings_2 = similarity.load_embeddings(CTI_EMBEDDING_JSON, dtype=np.float32)
  
  similarity.cosine_similarity_chunked(embeddings_1, embeddings_2, n_jobs=12)
```
]

#figure(
  cb1,
  caption: [Similarity score for Node2Vec embeddings],
  supplement: [Pseudo-Code],
  kind : "Pseudo-Code"
) <first-result-N2V-comparaison>

#let cb1 = [
  ```python
  dtype = np.float64 # reduce if too much memory
  print("Calculating similarity for Word2Vec models")
  print("Loadings models...")
  model1 = w2v.load(MODEL1)
  model2 = w2v.load(MODEL2)
  vocab_list = list(set(model1.wv.index_to_key) & set(model2.wv.index_to_key))

  embeddings_1 = np.array([model1.wv[word] for word in vocab_list])
  embeddings_2 = np.array([model2.wv[word] for word in vocab_list])

  print("Calculating similarities")
  print(f" Similarity between {MODEL1} and {MODEL2} : {similarity.cosine_similarity(embeddings_1, embeddings_2)}\n")
  print(f" Similarity between {MODEL1} and {MODEL2} : {similarity.cosine_similarity_chunked(embeddings_1, embeddings_2, n_jobs=8)}\n")
  print(f" Similarity between {MODEL1} and {MODEL2} : {similarity.euclidean_similarity(embeddings_1, embeddings_2)}\n")
  print(f" Similarity between {MODEL1} and {MODEL2} : {similarity.pearson_similarity(embeddings_1, embeddings_2)}\n")
  print(f" Similarity between {MODEL1} and {MODEL2} : {similarity.spearman_similarity(embeddings_1, embeddings_2)}\n")
  ```
]
#figure(
  cb1,
  caption: [Similarity scores for Word2Vec embeddings],
  supplement: [Pseudo-Code],
  kind : "Pseudo-Code"
)<first-result-w2v-comparaison>

#heading(level: 3, outlined: false)[Cosine Similarity equivalence]

#let cb = [```python
if PROOF_COSINE_SIM_DIST:
  # Case 1 : cos_sim = 1 (identical)
  embeddings_1 = np.random.randn(1, 128)
  embeddings_2 = embeddings_1.copy()
  print(f"Case 1 : Computing cosine similarity for identical list of embeddings classic vs chunked")
  print(f"score classic == score chunked : { similarity.node2vec_cosine_similarity(embeddings_1, embeddings_2) == similarity.cosine_similarity_chunked(embeddings_1, embeddings_2)}")

  # Case 2 : cos_sim = 0 (orthogonal)
  embeddings_1 = [[1.0, 0.0, 0.0]]
  embeddings_2 = [[0.0, 1.0, 0.0]]
  print(f"Case 2 : Computing cosine similarity for orthogonal list of embeddings classic vs chunked")
  print(f"score classic == score chunked : {similarity.node2vec_cosine_similarity(embeddings_1, embeddings_2) == similarity.cosine_similarity_chunked(embeddings_1, embeddings_2)}")

  # Case 3 : cos_sim = -1 (opposite)
  embeddings_1 = [[1.0, 2.0, 3.0]]
  embeddings_2 = [[-1.0, -2.0, -3.0]]
  print(f"Case 3 : Computing cosine similarity for opposite list of embeddings classic vs chunked")
  print(f"score classic == score chunked : {similarity.node2vec_cosine_similarity(embeddings_1, embeddings_2) == similarity.cosine_similarity_chunked(embeddings_1, embeddings_2)}")
```]

#figure(
  cb,
  caption: [Demonstrating that chunked cosine similarity is equal to cosine similarity],
  supplement: [Pseudo-code],
  kind : "Pseudo-Code"
)<cosine_similarity_chunked_classic_1>

#let cb = [```sh
Case 1 : Computing cosine similarity for identical list of embeddings classic vs chunked
\_Computing cosine distances classic...
  Global Similarity between graph : 1.00000000
\_Computing cosine distances chunked...
  Global Similarity between graphs: 1.00000000
score classic == score chunked : True
  
Case 2 : Computing cosine similarity for orthogonal list of embeddings classic vs chunked
\_Computing cosine distances classic...
  Global Similarity between graph : 0.00000000
\_Computing cosine distances chunked...
  Global Similarity between graphs: 0.00000000
score classic == score chunked : True

Case 3 : Computing cosine similarity for opposite list of embeddings classic vs chunked
\_Computing cosine distances classic...
  Global Similarity between graph : -1.00000000
\_Computing cosine distances chunked...
  Global Similarity between graphs: -1.00000000
score classic == score chunked : True  
```]

#figure(
  cb,
  caption: [Comparing the type of vectors with cosine similarity],
  supplement: [Result],
  kind : "Result"
)<cosine_similarity_chunked_classic_2>

#pagebreak()
#heading(level: 2, supplement: "Appendix")[ Appendix B : Git Repositories]<appendix-b>

- #link("https://gitlab.cylab.be/cylab/mitreattack-dataset-to-json")[CTI graph from MITRE ATT&CK / MISP dataset]

- #link("https://gitlab.cylab.be/a.vinovrski/master-thesis")[Pipeline of the master thesis]

- #link("https://github.com/sbousseaden/EVTX-ATTACK-SAMPLES")[Dataset for EVTX]

- #link("https://gitlab.cylab.be/cylab/daptask/-/tree/main/Labeling/Preprocessing?ref_type=heads")[Evtx Files into CSV usable by master thesis parser]

- #link("https://github.com/liliansteven/Word-Embeddings-and-Similarity-Measures")[Inspiration for Word2Vec Embeddings comparison]

- #link("https://github.com/ChristosSmiliotopoulos/Lateral-Movement-Dataset--LMD_Collections")[Benign dataset] <benign-dataset>
- #link("https://drive.google.com/drive/folders/1PkJiGpD0Kn1rV8GC9m2b_eWvqQTSa1eH")[Google Drive link for the benign dataset]
#pagebreak()
#bibliography("references.bib")