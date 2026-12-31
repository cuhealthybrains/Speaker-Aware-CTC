# Disentangling Speakers in Multi-Talker Speech Recognition with Speaker-Aware CTC
><em> In International Conference on Acoustics, Speech, and Signal Processing (ICASSP), 2025 
<br> Authors: Jiawen Kang, Lingwei Meng, Mingyu Cui, Yuejiao Wang, Xixin Wu, Xunying Liu, Helen Meng</em>

**[Poster](assets/poster.pdf)**  | 
[Paper PDF](assets/sactc.pdf) | 
[Arxiv](https://arxiv.org/abs/2409.12388) | 
[Paper HTML](https://arxiv.org/html/2409.12388v2) | 
[Citation](#citation)

This repository contains the core implementation of the <em>Speaker-aware CTC (SACTC) </em> algorithm for multi-talker overlapped speech recognition.

## SACTC - a Quick Preview

Speaker-aware CTC (SACTC) is a variant of CTC training objective, aims to control the CTC alighment with considering text tokens' speaker identity information.
It is built upon the [Bayesian Risk CTC](https://openreview.net/forum?id=Bd7GueaTxUz) framework but specially designed for multi-talker overlapped speech recognition.


As illustrated in the below figure, tokens <span style="color:royalblue">1</span> and <span style="color:lightcoral">2,3,4</span> are from different speakers, while <span style="color:lightgreen">green area</span> indicates encouraged alignment paths. 
<em>SACTC requires the front-end encoder to disentangle separate speakers onto specific timeframes</em> ({ $u_1$} is at $t_1-t_2$; { $u_2$, $u_3$, $u_4$} are at $t_3-t_8$).
<div align=center>
  <img src="assets/lattice.png" width=80%>
</div>

Visualizations of Conformer attention maps show the overlapped two speakers generally attend all frames in shallower blocks, while from layer 10 onwards, two speakers begin to focus on distinct temporal regions. 
In the figure below, red and blue represent attention from two speakers, and purple represents two speakers attending simultaneously.
<div align=center>
  <img src="assets/layers.png" width=80%>
</div>

## Requirements
- ESPnet and its required dependencies
- A build of `k2` compatible with your PyTorch and CUDA versions. The SACTC implementation imports both `k2` and its compiled extension `_k2`.
- Additional packages used for scoring can be found in `./scoring/requirements.txt`

## Usage
To use this code, please:
1. Replace the original ESPnet code with code under the `./espnet2-patch` directory
2. Copy `run_demo.sh`, `asr_local.sh`, `configs/` and the contents of `scoring/` into the [ESPnet 202209 LibriSpeech recipe directory](https://github.com/espnet/espnet/tree/v.202209/egs2/librispeech/asr1) and place `local/scoring.sh` in its `local/` directory.
3. Run `./run_demo.sh` from that directory. The demo starts at stage 10 and assumes the multi-talker data, tokenizer and stage 9 statistics are already prepared. The [AliMeeting-based script](https://github.com/yufan-aslp/AliMeeting/blob/692a034fd510f1720f547c2c91e0fbadc9c24bf2/asr/asr_local.sh) uses AliMeeting-specific data preparation in stage 1.
4. For permutation-invariant scoring, set `decode_root` in the copied `run_pi_scoring.sh` to the decoding directory and run `./run_pi_scoring.sh` from the recipe directory. Both scoring steps require `sclite`.

Please note that this code was developed under <b>ESPnet 202209 version</b> and might be incompatible with later versions.


## Related works
-  CSE-NET: A **SOTA** network architecture for multi-talker speech recognition [![arXiv](https://img.shields.io/badge/arXiv-2401.04152-b31b1b.svg?style=flat)](https://arxiv.org/abs/2401.04152)
 [![Static Badge](https://img.shields.io/badge/Github-CSE--NET-blue)](https://github.com/kjw11/CSEnet-ASR)
- Sidecar Separator: Convert **single-talker** speech recognition systems to **multi-talker** [![arXiv](https://img.shields.io/badge/arXiv-2302.09908-b31b1b.svg?style=flat)](https://arxiv.org/abs/2302.09908)
- Unified modeling of **multi-talker** speech recognition and **diarization** [![arXiv](https://img.shields.io/badge/arXiv-2305.16263-b31b1b.svg?style=flat)](https://arxiv.org/abs/2305.16263)
- Empowering **Whisper** for multi-talker and target-talker speech recognition [![arXiv](https://img.shields.io/badge/arXiv-2407.09817-b31b1b.svg?style=flat)](https://arxiv.org/abs/2407.09817)
 [![Static Badge](https://img.shields.io/badge/Github-Whisper--Sidecar-blue)](https://github.com/LingweiMeng/Whisper-Sidecar)
- **Insturction-based** multi-talker speech recognition with **large language model**
 [![arXiv](https://img.shields.io/badge/arXiv-2409.08596-b31b1b.svg?style=flat)](https://arxiv.org/abs/2409.08596) [![Static Badge](https://img.shields.io/badge/Github-MT--LLM-blue)](https://github.com/cuhealthybrains/MT-LLM)


## Citation
If you find our work inspiring or use our codebase in your research, please consider giving a star ⭐ and a citation.
```
@article{kang2024disentangling,
  title={Disentangling Speakers in Multi-Talker Speech Recognition with Speaker-Aware CTC},
  author={Kang, Jiawen and Meng, Lingwei and Cui, Mingyu and Wang, Yuejiao and Wu, Xixin and Liu, Xunying and Meng, Helen},
  journal={arXiv preprint arXiv:2409.12388},
  year={2024}
}
```

## Contact
Feel free to contact [me](https://kjw11.github.io/) if you have any questions.

## Acknowledgements
This repository is based on [ESPnet speech processing toolkit](https://github.com/espnet/espnet), version 202209.

Part of this implementation is revised from the open-source code of Bayesian Risk CTC in [this page](https://openreview.net/forum?id=Bd7GueaTxUz). We appreciate their kind sharing.
