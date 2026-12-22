# OpenAI Lean Results

A reference collection of 47 independent Lean experiment files based on OpenAI math sources, including variants, diagnostic and reference cases. These are not direct upstream patches or merged PRs.

## Contents

All Lean files are in the repository root. Each table row links to a related OpenAI source; multiple files can relate to the same source and are not one-to-one replacements.

- `_a` and `_x`: [FiniteMean] (finite mean squares).
- `_b` and `_y`: [CountingDiscard] (integration and discarding).
- `_c` and `_z`: [GeometricTails] (geometric tail sums).

The collection contains 40 recorded passing originals and seven recorded passing repairs. The Version column describes provenance, not directories. K18_x is excluded because its repair did not pass. Historical process logs are not included.

## Verification context

The existing records report ok=true and code=0 for the 40 originals, and ok=true and rc=0 for the seven repairs. The original source hashes matched their records. The repair records did not contain source hashes; timestamps alone do not prove identity. Lean was not rerun during this collection.

Recorded Lean: Lean (version 4.34.1, x86_64-w64-windows-gnu, commit 5045d0056413266e57c625dcd7c365b10e377c52, Release)
Recorded Mathlib commit: d13f23b723b8a846827a245b89c10fc7d3f11612
OpenAI math snapshot: https://github.com/openai/math/tree/25d68c071b4859f800ddbe07a3d51f37830104d2

The upstream Apache-2.0 license is reproduced in [UPSTREAM_LICENSE](UPSTREAM_LICENSE).

## Files

SHA-256 values below describe the files in this collection, not a new verification run.

| Case | Version | File | SHA-256 | Related upstream |
|---|---|---|---|---|
| D1_x | original | [D1_x.lean](D1_x.lean) | 78053ce6fa0b503dd24df82ad695f9cc4304136a5f70f08f173829b942c2e19d | [FiniteMean] |
| D1_y | original | [D1_y.lean](D1_y.lean) | 730ad4c3ce49f53fc64fb42445a8cd72730935249a4aee2d19bc9e52a8ab5764 | [CountingDiscard] |
| D1_z | original | [D1_z.lean](D1_z.lean) | 67cb84e03ac1da66227eefc9da6b5a00d0b82895a0cc9b29b4acb14f2a4025ef | [GeometricTails] |
| D3_x | original | [D3_x.lean](D3_x.lean) | dc11b940989091f0dfd73cc075f5d68da07c664e8068fa2357645fff0bf00db4 | [FiniteMean] |
| D3_y | original | [D3_y.lean](D3_y.lean) | 0242b7c3ab1bbdf7990e93c09712dd4936d148e3f3716d1d4f842372a856c189 | [CountingDiscard] |
| D3_z | original | [D3_z.lean](D3_z.lean) | 212e507b5c9818c9d36a16092a711cfadc1d2a8a917aac37c50c90e0d612ecaa | [GeometricTails] |
| H17_a | original | [H17_a.lean](H17_a.lean) | c247e3e309cddd416d259e99ac7d8873460a1048a24d238a9dca0a1f08c879da | [FiniteMean] |
| H17_b | original | [H17_b.lean](H17_b.lean) | cafdaa7c7802dfaccabc83f895aa7588dcef338cd773d7b71ff358e38453a07e | [CountingDiscard] |
| H17_c | original | [H17_c.lean](H17_c.lean) | d0b7ec20b7985aa04fbaec46246586f6fcafadab513a72c37c9012e69d41d2ee | [GeometricTails] |
| H24_a | original | [H24_a.lean](H24_a.lean) | 8f45a72e02d0f41f8daaaf6f3ba6e223e70fedc849285f453f44f946256a32d5 | [FiniteMean] |
| H24_b | original | [H24_b.lean](H24_b.lean) | b4711da5e2b9442b94f201cd59108624e564704925e5ba2327d272ac96c430dd | [CountingDiscard] |
| H24_c | original | [H24_c.lean](H24_c.lean) | 3a0cd1bb5baacfa4188e4c99313dbc373790539ea6ab170692549a7fac48fc36 | [GeometricTails] |
| H45_a | original | [H45_a.lean](H45_a.lean) | 3d3e5f1ea87328c1af53e8c75809119e64ce503ae1c92e28b39b8c95f2d572c4 | [FiniteMean] |
| H45_b | original | [H45_b.lean](H45_b.lean) | 85dd50ef5534404b8ac355e574c61a997cf12e42932066e6d9de83f7d40d3fa9 | [CountingDiscard] |
| H45_c | original | [H45_c.lean](H45_c.lean) | 774397ee4130e325bfdaa2ef7d11ab86c8d82721a4e15609eff2814c8c418ff7 | [GeometricTails] |
| H56_b | original | [H56_b.lean](H56_b.lean) | c1cbecfa49d5bf6d0e1ce8d04ff4272b4a2b94265e000ea00dec7cf8e628f33d | [CountingDiscard] |
| H56_c | original | [H56_c.lean](H56_c.lean) | 2892c0e48b81c568ae306e5d6c615840a5d69b40a3db4b3558a86226cff8e704 | [GeometricTails] |
| H69_b | original | [H69_b.lean](H69_b.lean) | 75f168dd78be3c868a511e3f0d371fc409dcd7e75a6f5908d2d8176406c13aaa | [CountingDiscard] |
| H72_a | original | [H72_a.lean](H72_a.lean) | 4fcb9e4ae9a27448a91190a093f6860845ef30860d1ec3169c57194108624da1 | [FiniteMean] |
| H72_b | original | [H72_b.lean](H72_b.lean) | 2a1b9cbbfe43424a4e317721c0dd753ba403f4424c56220abfd860ad60ab15a1 | [CountingDiscard] |
| H72_c | original | [H72_c.lean](H72_c.lean) | 85bdf4afaadab58a0c71d6887c1645d7a2884c8ef3e7c10b2fa8268b90aae142 | [GeometricTails] |
| H83_b | original | [H83_b.lean](H83_b.lean) | 0042db628da8b9b006bb879233c097e9b75a4b5fc2cd8343e481211bef87689a | [CountingDiscard] |
| H83_c | original | [H83_c.lean](H83_c.lean) | 667f4717aa6272e3db773639ba9983066008e6c570e058b9ce7650a4119424f4 | [GeometricTails] |
| H91_a | original | [H91_a.lean](H91_a.lean) | 611770cedea762df1e3331012062d562938d992566fcf88a46491e60ccc299fe | [FiniteMean] |
| H91_b | original | [H91_b.lean](H91_b.lean) | f0711ac2e01960c42967e33af86d275511d34ba53198a4cc82d339bb0890c8d3 | [CountingDiscard] |
| H91_c | original | [H91_c.lean](H91_c.lean) | 309d5b083c72051f7cbe856b3389040b5f345098d64057852ed91212791c108a | [GeometricTails] |
| K18_z | original | [K18_z.lean](K18_z.lean) | 2ecc918cebe60ce162344d1f1d364dc482b87a054898ae01127f8168e2a29538 | [GeometricTails] |
| K32_x | original | [K32_x.lean](K32_x.lean) | 33b022a1c49d047486a16e9f89c106b1bf2f5a3f0d4ab43aa3eb74d92a65131f | [FiniteMean] |
| K32_y | original | [K32_y.lean](K32_y.lean) | adb85f19321f79d480fc0c9f47164302ee215d8b1ebbb6448185d7744832eb37 | [CountingDiscard] |
| K32_z | original | [K32_z.lean](K32_z.lean) | 25e4402fa56b664bf35a162e5c570a498eedaef9234bc80575009c4c9aa37459 | [GeometricTails] |
| K49_a | original | [K49_a.lean](K49_a.lean) | 623f7d0f1d5f36e997761d0b23dc7bf354d8e968ba694c9edc275b7c7702bf17 | [FiniteMean] |
| K49_b | original | [K49_b.lean](K49_b.lean) | 6727bab11953afae7b5f938c74e2644d005daff7ec0113710a51ffb355464c45 | [CountingDiscard] |
| K49_c | original | [K49_c.lean](K49_c.lean) | 8f47a69233d2bcb6ed98d88ab5d81d73cd5e95bad684aafa1076bb779c42d809 | [GeometricTails] |
| K86_c | original | [K86_c.lean](K86_c.lean) | 2aae9720f12e28db42fbc688658767c6389c2e4972696c91244d7c2945d42114 | [GeometricTails] |
| Ref_a | original | [Ref_a.lean](Ref_a.lean) | 83005dd23e8c0c7cc03c78416bd6a211518e3aa52d4c3a2848030019d56fa5c9 | [FiniteMean] |
| Ref_b | original | [Ref_b.lean](Ref_b.lean) | bf097804359436eb9b7cd127734ed0e0d0195275df5269c03b65eef83801932b | [CountingDiscard] |
| Ref_c | original | [Ref_c.lean](Ref_c.lean) | 244bfa227de438862cff1846e2ffdb32e644f31049779f349d7db0b39a6896af | [GeometricTails] |
| Ref_x | original | [Ref_x.lean](Ref_x.lean) | 9e74375cd168abff531153b72d461c8c3b08f6833a9013d850f50f3d5cf926fb | [FiniteMean] |
| Ref_y | original | [Ref_y.lean](Ref_y.lean) | 0d87e1bfc678421d7a1ff8008fda65e08ae4cfa8e224a51782207e7edb00956a | [CountingDiscard] |
| Ref_z | original | [Ref_z.lean](Ref_z.lean) | 778b166f6d53b87e9940533be90d13e9ef2351d2fa5600a332e414f6f328904c | [GeometricTails] |
| H56_a | repaired | [H56_a.lean](H56_a.lean) | 46ce33098bad7856dec31556177c8bd417f564b46ed15bd53eac4337aa063405 | [FiniteMean] |
| H69_a | repaired | [H69_a.lean](H69_a.lean) | dcf28e3d76c9a3930c660dc092499c215c4f80930cc99cf5c6fa46d81dba6c8b | [FiniteMean] |
| H69_c | repaired | [H69_c.lean](H69_c.lean) | 026a81fe16911c788f2f45e62668421218eb38a3d0fc6ca28f122b046b5d88d6 | [GeometricTails] |
| H83_a | repaired | [H83_a.lean](H83_a.lean) | 7829249a6527c3d2fb87e8679f0a4dbf4a6630401381f92500c768221a792a05 | [FiniteMean] |
| K18_y | repaired | [K18_y.lean](K18_y.lean) | b856eca3d388e078372bc26bfb791f6656d710ccb13447e26b7c1bb2da234c44 | [CountingDiscard] |
| K86_a | repaired | [K86_a.lean](K86_a.lean) | 07c8b3db8f4729921f9ecf4872c2688a8a4c4eb533c3421c468b33a1aa07aa3a | [FiniteMean] |
| K86_b | repaired | [K86_b.lean](K86_b.lean) | 7532f3142759e103a2b7d0ab809e11044e876a01b3320397c49ec497d805b7e7 | [CountingDiscard] |

[FiniteMean]: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/FiniteMean.lean
[CountingDiscard]: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/LipschitzHilbert/Estimates/CountingDiscard.lean
[GeometricTails]: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/lean/OAI/Analysis/IrrationalRotation/Analysis/GeometricTails.lean
