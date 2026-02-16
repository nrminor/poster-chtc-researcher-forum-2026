// Assign text for the header
#let title = [
  A Custom Executor for Scaling Nextflow Pipelines Across the Open Science Pool
]
#let authors = [
  Nicholas R. Minor#super[1], William K. Gardner#super[2], David H. O'Connor#super[1,2]
]
#let institutions = [
  _1 - University of Wisconsin-Madison School of Medicine and Public Health, 2 - Wisconsin National Primate Research Center_
]
#let header_height = 14.5cm
#let footer_height = 5cm
#let left_margin = 4cm
#let right_margin = 4cm
#let uwmadison_red = rgb("#C5050C")

// Set up the header, where the title will be placed
#set page(
  width: 48in,
  height: 36in,
  columns: 3,
  margin: (top: 4cm, left: left_margin, right: right_margin),
  background: {
    // header band
    align(top + left)[
      #rect(
        width: 100%,
        height: header_height,
        fill: uwmadison_red,
      )
    ]

    // footer band
    align(bottom + left)[
      #rect(width: 100%, height: footer_height, fill: uwmadison_red)
    ]
  },
  foreground: {
    place(
      top + left,
      float: true, // doesn't matter here, but harmless
      dx: 112cm,
      dy: 1cm,
      [
        #image("assets/uw-crest-color-web-digital.svg", width: 8cm)
      ],
    )
    place(
      bottom + center,
      dy: -2.5cm,
      text(fill: white, size: 0.8em, style: "italic")[
        This poster is open-source! Review the code for yourself on GitHub at *nrminor/poster-chtc-researcher-forum-2026*
        #box(move(dy: 1.5em, image(
          "assets/poster-source-qr.png",
          height: 3.5em,
        )))
      ],
    )
  },
)
#set par(justify: true)
#set text(font: "Helvetica Neue", size: 38pt)
#set super(typographic: false, size: 0.75em)
#show figure.caption: set text(size: 0.75em, style: "italic")

// Place the poster header up top
#place(
  top + left,
  scope: "parent",
  float: true,
  [
    #text(1.4em, fill: white, weight: "bold")[
      #heading(title, level: 1)
    ]
    #text(fill: white, weight: "thin")[
      #heading(authors, level: 3)
    ]
    #text(0.95em, fill: white, weight: "light")[
      #institutions
    ]
  ],
  clearance: 5em,
)

== #underline[Overview]

NextFlow @di2017nextflow is a pipeline orchestration engine and language with heavy adoption in bioinformatics. One of the benefits of implementing pipelines in NextFlow instead of conventional bash scripts is the engine bundles out-of-the-box integrations with various workload managers, including SLURM, PBS, and cloud executors like AWS Batch, allowing tasks to be implicitly parallelized into resource-managed units by the engine.

However, the particular needs of the Open Science Pool have not been adequately addressed by NextFlow’s built-in executor integrations. These needs include:

- a *partially open filesystem*: files shared across nodes may only be stored in staging directories
- *submission location requirements*: jobs may only be submitted from user-home directories

Critically, these needs fundamentally conflict with NextFlow’s typical execution model.

Here, we present an open-source NextFlow plugin, `nf-ospool`, that addresses these an other OSPool-specific needs and enables NextFlow to achieve fine-grained parallelism, spreading all tasks across HTCondor nodes.

#linebreak()

#align(
  center,
  grid(
    columns: (2fr, 1fr),
    rows: 2,
    align: horizon + center,
    grid.cell(image("assets/nextflow-logo-bg-light.svg", height: 3.75cm)),
    grid.cell(
      rowspan: 2,
      align: horizon + center,
      image("assets/OSPool_Logo.png", height: 10cm),
    ),
    grid.cell(image("assets/HTCondor_red_blk_notag.png", height: 5cm)),
  ),
)

== #underline[The `nf-ospool` Executor Plugin]

NextFlow provides a programming interface for developing executor plugins, which `nf-ospool` extends. The pipeline brings four key adjustments to NextFlow's usual execution model (configured with the syntax in @config):

1. The plugin gives users a way to inform NextFlow which file path on the cluster filesystem is accessible to nodes.
2. When specified, the plugin stages all scripts and data dependencies at that file path.
3. All code run on nodes is adjusted to reference the staged paths for data and executables.
4. Submit files are submitted from the user's home.

#figure(
  caption: "nf-ospool allows users to configure the plugin and HTCondor transparently in one place",
  image("assets/config.png"),
) <config>

Configuring the `nf-ospool` plugin requires only a light touch by NextFlow standards, with most users needing little more to download and use the executor on CHTC HTC Cluster beyong the syntax in @config.

#figure(
  caption: "A living, breathing NextFlow pipeline executing via nf-ospool (with resume support!)",
  image("assets/nvd-screenshot.png"),
) <nvd>

With these adjustments, users can take full advantage of OSPool’s high-throughput computing environment as well as reproducibility features typically taken for granted with NextFlow, including:

- containerization with Apptainer (see line 8 in @config)
- full, fine-grained resumability
- HTCondor nodes can be given global configuration across all nodes or at the per-task level
- full access to HTCondor syntax as well as normal NextFlow process configuration

This plugin has been used to process more than 150 terabytes of sequencing data as part of the O’Connor Group’s pathogen monitoring program, and is fully available to all OSPool users via GitHub and the NextFlow plugin registry.

#linebreak()

#align(
  center,

  grid(
    align: (right, left),
    columns: 2,
    grid.cell(image("assets/github repo.png", height: 5cm)),
    grid.cell(image("assets/qrcode.png", height: 5cm)),
  ),
)

== #underline[References]

#text(0.6em, [
  #bibliography("citations.yaml", title: none, style: "nature")
])

