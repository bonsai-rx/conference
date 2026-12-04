---
layout: page
title:  Program
permalink: /program/
---

All times are in Lisbon time. Remote participants can follow the conference via Zoom and Discord, see [registration]({{ '/registration/' | relative_url }}) for the links.

|             | Monday                       | Tuesday           | Wednesday              |
|:-----------:|:----------------------------:|:-----------------:|:----------------------:|
| 09:00-10:45 | [Present and Future of Bonsai](#present-and-future-of-bonsai) | [Machine Learning and Quantifying Behavior](#machine-learning-and-quantifying-behavior) | [Task Control and Reproducible Research Practices](#task-control-and-reproducible-research-practices) |
| 11:00-12:45 | [Community Projects](#community-projects) | [Immersive Environments](#immersive-environments) | [Hardware: ONIX and Device Integration](#hardware-onix-and-device-integration) |
| 12:45-14:00 | Lunch                        | Lunch             | Lunch                  |
| 14:00-16:00 | [Hardware: Harp](#hardware-harp) | [Developing Bonsai with AI](#developing-bonsai-with-ai) | [Hackathon](#hackathon) |

#### Present and Future of Bonsai

**Moderators**: Gonçalo Lopes

**Abstract**: Bonsai has become a powerful platform for real-time data acquisition and closed-loop experimentation, widely used in neuroscience and other scientific domains. We will open the Bonsai Developer Conference by presenting the most recent developments in the language, visual editor, and package ecosystem, including the redesigned editor navigation and package manager introduced in Bonsai 2.9, and share the roadmap toward Bonsai 3, from a modern .NET runtime to a cross-platform editor. We will also discuss how the project is governed: how changes to the language and ecosystem are proposed and decided, how packages are distributed and signed, and the role of the Bonsai Foundation in supporting a growing community of contributors.
<br>
<br>

#### Community Projects

**Moderators**: Bruno Cruz

**Abstract**: One of the main goals of the Bonsai Developer Conference is to promote collaborations and sharing across the Bonsai community. This session opens the floor to everyone attending to share workflows, packages, devices, and experiments built with Bonsai, in a format we will announce closer to the conference. Placing it early in the program gives everyone a chance to meet and find common interests that can carry over into the discussions of the following days. We strongly encourage anyone participating in the conference to propose a contribution in the registration form.
<br>
<br>

#### Hardware: Harp

**Moderators**: Artur Silva, Shawn Tan, Bruno Cruz

**Abstract**: Harp is an open standard for hardware-timestamped data acquisition and experimental control, designed from the outset to interface with Bonsai. In this session we will present the current state of the Harp ecosystem: the first tagged release of the specification and progress toward Harp 2.0, firmware cores for both ATxmega and RP2040 microcontrollers, and a growing family of devices developed across institutions. We will demonstrate the new command-line toolkit for checking a device against the specification, updating firmware, and generating firmware, Bonsai, and Python interfaces from a single device description, together with the Harp Python packages for reading recorded data. We will finish with a discussion of how the standard is evolving and how new devices and contributors can join.
<br>
<br>

#### Machine Learning and Quantifying Behavior

**Moderators**: Nicholas Guilbeault, Anna Sadnicka

**Abstract**: The potential for closed-loop experiments is most limited by our ability to measure the behavior of interest in real time. In this session we will present new developments for online machine learning and computer vision in Bonsai. We will show how the Bonsai.ML packages are being rebuilt around TorchSharp for deep learning, how industry standards like ONNX Runtime can significantly improve the performance of existing models, and how brand new foundation models can be brought into Bonsai much more quickly. We will then discuss how these developments open the way to low-cost systems for tracking human movement disorders, from their clinical motivation to synchronized multi-camera rigs that scale from mice to humans, integrating 3D tracking into a setup that can be shared across clinics and research teams.
<br>
<br>

#### Immersive Environments

**Moderators**: Andrew Erskine, Gonçalo Lopes

**Abstract**: Real-time closed-loop immersive environments are fundamental for next-generation understanding of brain function and behavior, and also one of the most fun ways to learn reactive programming. In this session we will discuss how to create immersive environments in Bonsai, from audiovisual domes combining BonVision with multichannel spatial audio, to measuring and minimizing end-to-end latency in closed-loop stimulus presentation. As rigs scale to large environments with many cameras, foraging patches, nests, and other modules, a dataflow alone can no longer represent them intelligibly, so we will also show how a rig can be laid out as a 3D model in Blender and exported directly to the configuration files that drive its workflow. Finally, we will take Bonsai beyond the lab, with interactive visualizations built for public events and art projects.
<br>
<br>

#### Developing Bonsai with AI

**Moderators**: Hugo Marques, João Frazão

**Abstract**: AI coding assistants have made it easier than ever to write new Bonsai operators, packages, and workflows, but code that is quick to produce is not necessarily easy to review, maintain, or trust. In this session we will discuss how to use these tools productively in Bonsai development, and how project templates, continuous integration, documentation, and shared repository standards can keep the results consistent and maintainable. We will also look at how agents can work with Bonsai, how strong specifications can ground them, and how agentic pipelines can be coordinated.
<br>
<br>

#### Task Control and Reproducible Research Practices

**Moderators**: João Frazão, Tom Ryan

**Abstract**: Bonsai is increasingly used not only to acquire data but to specify the logic of complex experiments. In this session we will show how code generation tools such as Bonsai.Sgen turn schemas into typed configuration and metadata for both Bonsai workflows and Python analysis, so that task structures and rig configurations can be specified in external files instead of being fixed inside workflows. We will then compare how three systems from different institutions build on this approach to control tasks, configure rigs, and record experimental metadata, provenance, and standard data formats alongside acquisition. We will finish with a discussion of overlapping requirements, current limitations, and best practices for reproducible research with Bonsai.
<br>
<br>

#### Hardware: ONIX and Device Integration

**Moderators**: Cecilia Herbert, Gonçalo Lopes

**Abstract**: ONIX is an open-source acquisition platform from Open Ephys for electrophysiology and other neural recordings in freely moving animals, integrated with Bonsai through the OpenEphys.Onix1 package. In this session we will present recent developments, including support for Neuropixels 2.0 probes, probe configuration through standard ProbeInterface files, efficient logging of acquisition data to Apache Arrow, and new tools for visualizing neural data in real time. We will then look at how hardware interface packages for cameras and data acquisition boards are being modernized, so that they no longer depend on one specific driver version and can be developed and tested without the hardware attached. We will finish with a discussion of how standards and shared tooling can accelerate the integration of new and custom devices into experiments.
<br>
<br>

#### Hackathon

**Hosts**: Gonçalo Lopes, João Frazão, Hugo Marques

**Abstract**: We will close the conference with a hackathon in the Teaching Lab. Bring a problem, a workflow, a device, or an idea for a new package, and work on it together with other participants and the Bonsai developers. There will be no talks. The afternoon is entirely for building, fixing, and learning from each other.
