# Poster - [CHTC Researcher Forum 2026](https://chtc.cs.wisc.edu/uw-research-computing/researcher-forum-2026)

This repository contains the source for a research poster titled _A Custom Executor for Scaling Nextflow Pipelines Across the Open Science Pool_, presented at the [CHTC Researcher Forum 2026](https://chtc.cs.wisc.edu/uw-research-computing/researcher-forum-2026) by Nicholas R. Minor (me!).

The poster presents [`nf-ospool`](https://github.com/nrminor/nf-ospool), an open-source Nextflow executor plugin that enables Nextflow pipelines to run across the Open Science Pool (OSPool) via HTCondor. The plugin addresses OSPool-specific requirements around shared filesystem staging and job submission locations that conflict with Nextflow's default execution model. It is available on the [Nextflow plugin registry](https://registry.nextflow.io/plugins/nf-ospool@0.1.0) and on [GitHub](https://github.com/nrminor/nf-ospool).

## Building the poster

The poster is written in [Typst](https://typst.app/). Install the Typst CLI by following the [official installation instructions](https://github.com/typst/typst?tab=readme-ov-file#installation), then compile with:

```sh
typst compile poster.typ
```

For live reloading during editing, use `typst watch poster.typ`.
