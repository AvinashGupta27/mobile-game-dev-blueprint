# References and verification policy

The source documentation pack recorded the following official references as checked on **16 December 2026**. On **17 December 2026**, the official Godot download archive showed Godot 4.8 stable (released 10 December 2026) as the current stable release. This repository pins the prototype to 4.8; re-check current documentation before installation, distribution, or commercial use.

| Ref | Topic | Official source | Re-check when |
|---|---|---|---|
| S0 | Godot 4.8 stable archive and release date | https://godotengine.org/download/archive/ | Before engine upgrades |
| S1 | Godot license | https://godotengine.org/license/ | Before redistributing engine builds or notices |
| S2 | Godot Android export | https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html | Before installing JDK / Android SDK or exporting |
| S3 | Godot system requirements | https://docs.godotengine.org/en/stable/about/system_requirements.html | Before choosing devices / renderer |
| S4 | Godot renderers | https://docs.godotengine.org/en/stable/tutorials/rendering/renderers.html | When choosing Mobile / Forward+ / Compatibility |
| S5 | Godot 3D performance | https://docs.godotengine.org/en/stable/tutorials/performance/optimizing_3d_performance.html | During profiling and optimization |
| S6 | Godot license compliance | https://docs.godotengine.org/en/stable/about/complying_with_licenses.html | Before packaging third-party notices |
| S7 | Unity plans / eligibility | https://unity.com/products | Before relying on Unity Personal eligibility |
| S8 | Google Colab FAQ | https://research.google.com/colaboratory/faq.html | Before using a free runtime or GPU |
| S9 | Google Play Console registration | https://support.google.com/googleplay/android-developer/answer/6112435 | Before account creation / publishing |
| S10 | AdMob rewarded ads | https://developers.google.com/admob/android/rewarded | Before integrating ads or test units |
| S11 | GitHub plans | https://docs.github.com/en/get-started/learning-about-github/githubs-plans | Before relying on a plan-specific feature |

## Verification rules

1. Prefer primary documentation from the engine vendor, platform owner, or regulator.
2. Record the URL and access date next to any dynamic claim.
3. Distinguish documented requirements from project choices and performance hypotheses.
4. Preserve third-party license text and exact attribution requirements. Never infer a license from a download button or search-result image.
5. For an implemented feature, record the actual version, device, steps, logs, and outcome.


## Additional compliance references (reviewed 17 December 2026)

| Subject | Official source | Note |
|---|---|---|
| India DPDP Rules 2025 and notices | https://www.meity.gov.in/documents/act-and-policies/digital-personal-data-protection-rules-2025-gDOxUjMtQWa | Review commencement notifications and amendments; do not assume every provision commenced together. |
| EU GDPR text | https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng/ | Primary legislative text. Check national child-consent ages and current regulator guidance. |
| EU child data guidance | https://www.edpb.europa.eu/topics/key-gdpr-concepts/children_en | EDPB resources and guidance for child personal data. |
| UK Children's Code | https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/childrens-information/childrens-code-guidance-and-resources/introduction-to-the-childrens-code | ICO guidance includes online services and games likely to be accessed by children. |
| US COPPA Rule | https://www.ftc.gov/legal-library/browse/rules/childrens-online-privacy-protection-rule-coppa | Re-check the current rule and the 2025 amendments before designing child-directed features. |
| Google Play policy centre | https://support.google.com/googleplay/android-developer/topic/9858052 | Check current target audience, Data safety, ads, billing and user-data policies. |

These links are issue-spotting starting points only. Obtain qualified legal review for the target markets and the actual feature/data design.
