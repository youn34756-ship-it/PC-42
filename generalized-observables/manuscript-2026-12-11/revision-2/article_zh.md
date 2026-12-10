# 时空的完备分类与计算的极限

Jing-Hong Han$^{*}$

$^{*}$作者单位与通讯信息待确认。

**广义相对论将引力场与时空几何相联系，而不是与特定坐标下的度规分量相联系。长期以来，引力理论一直试图寻找一种独立于坐标、能够区分所有不等价几何的描述 <sup>1–3</sup>。近期的不完备性定理表明，对于足够丰富的时空族，普通的完备 Borel 观测量不存在 <sup>4</sup>。本文证明，对于任意拓扑的四维光滑洛伦兹时空，仍然可以恢复分类的完备性。一个统一的 Borel 构造为每个时空赋予两组洛伦兹变换闭集；两个时空全局等距，当且仅当它们的描述位于同一洛伦兹群轨道。随后，我们证明一个独立的计算障碍：无论采用何种分类方法，都不存在能够保证判定任意两个有效描述的时空是否等距的普通算法。即使时空处处具有非零曲率、解析、测地完备并且满足真空爱因斯坦方程，其分类也能够编码一台图灵机是否对所有输入均停机的问题。因此，这一障碍并非所选群的局限，也不依赖于奇点或缺失的时空边界。这些结果区分了完备几何描述的存在性与通过计算判定几何等价性的可能性。**

## 如何识别一个时空

坐标变换的自由是广义相对论的基本特征，却也带来了一个困难：两个看起来完全不同的度规张量，可能描述的是同一个引力场。反过来，局部几何量的一致性也不一定意味着全局几何等价。一个完备的分类理论必须区分几何本身的差异——包括拓扑和全局延拓的差异——与描述几何所使用的语言的变化。这正是自20世纪50年代 Bergmann 的工作以来，寻找完备引力观测量的出发点。

这一探索形成了几条相互补充的研究路径。关系观测量通过动力学变量之间的关联来表达物理预言 <sup>5–6</sup>。关于局部引力观测量的不可能性结果以及广义局部规范不变观测量的构造，说明了局域性及度规空间限制所起的作用 <sup>7–8</sup>。引力动力学可能存在的非可积性，还促使人们考虑超出可微框架的观测量 <sup>9</sup>。2023年，Panagiotopoulos、Sparling 和 Christodoulou <sup>4</sup> 揭示了另一个不同的障碍：对于足够丰富的时空族，包括真空时空，无法通过普通 Borel 观测量取值的直接相等，实现完备分类。

然而，物理上的等价并不一定要表现为某一组数值的直接相等。例如，在狭义相对论中，物理量可以随参考系的改变而变换，却不因此失去其物理意义。真正重要的是不同描述是否确定了同一个物理对象。Panagiotopoulos 等人在讨论广义观测量时，提出允许观测量取值受到群作用 <sup>4</sup>。这种放宽能否在不改变时空物理等价标准的前提下，恢复引力理论最初追求的完备分类？

本文在全局洛伦兹几何层面给出了肯定答案。我们的结果既不是选择某套优先坐标，也不是把研究限制在一系列已知精确解中，而是将全部符合条件的时空描述为同一固定空间中的对象，再利用同一个固定群进行比较。完备性的恢复使另一个逻辑上独立的问题变得不可回避：如果完备分类存在，计算机是否总能完成这种分类？我们证明，答案是否定的，即使允许计算机完全放弃我们的构造，采用任何其他方法也不例外。

## 恢复完备性

我们考虑非空、连通、Hausdorff、第二可数、无边界的四维光滑流形，其上赋予符号为 $(-,+,+,+)$ 的光滑洛伦兹度规。不同的时空不必具有相同的底流形。记 $s=(M,g)$、$t=(M',g')$；如果存在光滑微分同胚 $\phi:M\to M'$，满足 $\phi^*g'=g$，则记为 $s\cong t$。我们的分类对象是几何本身，而不是用来描述它的坐标图、嵌入或图册。这就是通常的全局等距关系；额外的物质场或指定的定向结构并不会自动包含在度规中。

为了跨越所有拓扑建立统一的正则性定理，我们利用固定欧氏空间中的可数光滑图像图册来表示这些几何。这样的嵌入仅仅提供统一的数学语言，并不是附加的物理背景结构。所有满足相容性条件的描述构成一个标准 Borel 空间 $\mathcal S$（见方法部分及补充材料第1节）。这样便无需在比较洛伦兹几何之前先完成底流形的拓扑分类。

令 $G=\mathrm{SO}^{+}(1,3)$ 为保时向固有洛伦兹群，$\mathcal F(G)$ 为 $G$ 的所有闭子集（包括空集）构成的空间，并赋予 Fell 拓扑 <sup>10–11</sup>。这是一个紧致、可度量的空间，左平移在其上构成连续群作用。我们的第一个结果是存在统一的 Borel 映射 $\mathcal O:\mathcal S\to\mathcal F(G)^2$，满足

$$
 s\cong t\quad\Longleftrightarrow\quad
 \exists\Lambda\in G:\;\mathcal O(t)=\Lambda\cdot\mathcal O(s).
 \tag{1}
$$

群作用是对两个闭集同时作左平移。这里不要求满足某种场方程，不限制测地完备性、对称性、可定向性、拓扑或解析性。这是一个充要条件，具有不同拓扑的时空不会被错误地识别为同一种几何。它适用于真空解，也适用于存在物质或宇宙学常数的理论中的度规几何；但对于输入中并未给出的独立物质场，它不进行分类。

式（1）实现了文献 <sup>4</sup> 式（9）及问题6提出的广义完备性。现在，真正的完备不变量是所赋予闭集对的群轨道，而不是从该轨道中优先选取的某个点。轨道与描述方式无关，映入群作用空间的映射又是 Borel 的；但相应商空间不一定能赋予使该轨道分类成为普通完备不变量的标准 Borel 结构。因此，这一结果并不推翻先前的不完备性定理。我们改变的是比较完备几何描述的方式，而不是两个时空等价的含义。

洛伦兹群的出现尤为简洁：对于所有底流形，同一个有限维李群就已足够。然而，有限维比较群并不意味着几何本身只有有限维信息。矩阵闭集可以包含无限多的信息。我们的构造也没有假设弯曲时空具有全局洛伦兹对称性；群作用发生在编码后的几何描述上，而不是直接发生在时空事件上。

## 从局部几何到全局描述

为什么同一个构造能够适用于任意拓扑？局部坐标表达式不足以回答这个问题，而移动标架能够同时记录度规以及相邻点之间的联系。Cartan–Karlhede 等价方法和标量曲率不变量长期以来为识别局部几何提供了有效工具 <sup>12–13</sup>；存在标量曲率不变量全部为零的非平坦时空，则说明仅凭后者不能普遍实现完备分类 <sup>14</sup>。我们的构造考虑的是遍历整个时空的全部标架运动。

在全标架丛上，焊接形式 $\theta$ 记录运动标架中的位移，Levi-Civita 联络形式 $\omega_g$ 记录标架相对于平行输运的变化。两者共同定义了一个正定的辅助度量：

$$
 h_g=|\theta|^2+|\omega_g|^2.
 \tag{2}
$$

尽管原始时空度规是不定的，这个标架空间度量允许我们使用通常的距离比较。通过内禀重标度，可以使该长度距离成为适当距离，即闭有界球均为紧集。重标度保留了原有标架空间，并不会补上物理时空中原本缺失的点。一个固定的标架反射使我们能够统一处理可定向与不可定向流形。所得辅助距离在任意时空等距映射的自然提升下保持不变。

从任意一个标架出发，可以沿四个水平方向和十六个垂直方向运动。内禀重标度以后，这些运动对任意流时间均有定义。把有理流时间的运动进行所有有限组合，便可到达一个稠密的标架集合。记录所得标架之间的距离以及各标架中的原始度规分量，就形成了一份有根几何记录。两个这样的记录相同，会确定整个标架丛之间的保距映射；记录中的标架运动保证该映射尊重标架丛的纤维结构，并下降为底流形之间的微分同胚；最后，度规分量保证这个微分同胚是等距映射。这个论证同样适用于不同的底流形，拓扑也就与度规一起得到了恢复。

有根描述依然取决于描述的出发点。如果试图为每个时空选择唯一的规范有根描述，就可能重新遇到原来的 Borel 障碍。为此，我们提取一个非空的可数族，其中每个成员都是由实际实现的有根记录构成的紧集。该族是内禀的，并且只凭任意一个成员就可以恢复整个族。Borel 规则可以选出其中一个成员；对于同一个时空，不同的选择可以通过可逆交换彼此联系。这一步借鉴了度量空间及局部紧结构的描述集合论分类思想 <sup>15–18</sup>。关于流形分类的近期研究，包括完备双曲流形的等距关系，也说明了可数 Borel 等价关系的广泛适用性 <sup>19</sup>。本文的几何步骤在于给出统一适用于任意洛伦兹流形的忠实标架表示。

最后一步是在洛伦兹群中实现这些可数的可逆交换。洛伦兹群包含一个由两个生成元产生的闭离散自由子群 <sup>20</sup>。其中一个固定的可数秩子群 $\Gamma$ 实现上述交换，另一个闭集记录选定的紧补丁及其所有变换结果。我们得到 $\mathcal O(s)=(\Gamma,B_s)$，其中第一个集合对所有时空都相同。借助共同的洛伦兹左平移来匹配这两个集合，严格等价于匹配两个实际实现的几何记录，进而等价于全局等距。包括统一图册空间上的 Borel 正则性在内的完整构造，见补充材料第1—6节。

除此之外，还有一种无需实际形成洛伦兹闭集的直接数学比较。设 $T_s(p)$ 为第一个时空中固定标架 $p$ 的有根记录，$(C_m)$ 为第二个时空标架丛的紧集穷竭。如果在某一个 $C_m$ 上记录差异的最小值为零，则两个时空等距；反之亦然。达到的零值给出一个真正匹配的标架，从而确定全局等距映射。这也说明了完备描述与有限时间判定之间的区别：该判据涉及精确的无限记录和对紧集穷竭的搜索。或许存在另一种构造能够避免这些困难？下一个结果表明，任何替代构造都无法使精确比较普遍可判定。

## 独立于分类方法的极限

如果计算障碍只存在于某一种表示方法中，那么它的重要性是有限的，因为更好的表示或许能够消除它。为了说明障碍属于几何本身，而不属于我们所选的表示方法，我们直接建立到全局等距关系的计算归约。我们采用可计算分析中的有效度规描述 <sup>21</sup>：输入能够以任意指定精度给出紧致坐标区域上的度规系数及其导数，并提供有效的连续性信息。这是一种广泛的输入约定，并不要求度规必须以某种初等符号表达式给出。在固定底流形上，它包括统一可计算的解析度规，并且可以纳入前面使用的图像图册描述。

图灵停机问题揭示了普通计算的根本极限 <sup>22</sup>。类似的障碍出现在几何、可计算微分方程和量子多体物理中 <sup>23–25</sup>。度量空间等距问题的计算复杂度也已有直接研究 <sup>26–27</sup>。本文的问题不同于相对论超任务 <sup>28</sup>：我们研究识别给定几何所需要的计算能力，而不是机器在时空内部运行时能够完成什么计算。

令 $\mathrm{TOT}$ 表示对每个自然数输入均会停机的图灵机编号集合。该判定问题的图灵度为 $\mathbf 0''$，严格高于普通停机问题的图灵度 $\mathbf 0'$ <sup>29</sup>。对于任意机器编号 $e$，我们有效地构造一个光滑时空 $s_e$，并固定一个参考时空 $s_*$，使得

$$
 s_e\cong s_*\quad\Longleftrightarrow\quad e\notin\mathrm{TOT}.
 \tag{3}
$$

两者的度规都是解析的、处处具有非零黎曼曲率、Ricci 平坦的，并且测地完备。构造中没有移除任何边界点，也不需要知道机器未来的行为，就能够产生所需的有效描述。证明利用真空平面波的全局波形比较性质 <sup>30–32</sup>。我们把机器对其输入的有限计算进展转化为可计算序列，再将序列转化为解析波形。若进展最终停止，完整波形就是参考波形的一个平移；若进展无穷次发生，则任何平移都不可能匹配它。波的几何不变量使这一区别严格等价于全局等距（见方法部分和补充材料第7节）。文献 <sup>4</sup> 的 Bernoulli 移位构造，以及 Holland 和 Sparling 的平面波等距分析 <sup>32</sup>，提供了这里的几何背景；本文明确给出了有效编码及其判定理论归约。

假设存在任意一种算法，不论采用什么表示或比较程序，总能在有限时间内正确判断两个有效度规描述是否等距。将该算法应用于式（3）中的两个描述，再对答案取反，便能够判定全体输入停机问题，因而也能够判定普通停机问题。这是不可能的。特别地，障碍并不是计算我们的辅助度量、选择紧补丁或寻找洛伦兹变换造成的。无论新方法采用其他群、张量不变量还是完全不同的数学表示，只要声称能够进行上述普遍判定，就同样会遇到这个矛盾。在给定输入模型下，计算下界属于等价关系本身，而不属于式（1）的某种实现。

这一结论也区分了精确识别和近似计算。许多明确给出的度规可以通过简单的符号或数值方法比较。我们的结论并不否定这些方法，也不否定存在可计算的分类描述、但其相等或轨道比较不可判定的可能性。它说明的是，无论采用何种数学工具，都不可能保证对指定输入类中的每一个实例给出正确的有限时间答案。一个声称能够分类所有几何的算法，不能排除式（3）中具有可计算描述的时空而仍保留这一保证。

## 讨论

人们常常将完备性与可判定性联系起来：似乎只要有了完备描述，就应当能够识别描述的对象。我们的结果表明，对于时空，这种联系并不成立。在第一个定理中，我们改变描述的形式，但保持物理等价关系不变。在第二个定理中，我们根本不对描述的形式作任何假设。完备 Borel 轨道描述的存在与普遍算法的不可能性同时成立。

这些几何分类数据与具有操作意义的引力观测量之间仍有重要区别。群轨道构造是度规几何的一种经典数学表示，并不是一组有限实验的操作方案、正则观测量的 Poisson 代数或量子化映射。关于引力 dressing 及局部协变量子场论的研究探索了这些进一步的问题 <sup>33–34</sup>。本文为这些问题提供了一个完备的几何等价框架，但并不意味着相应的量子问题或操作性观测量问题已经解决。同样，我们的归约针对整个度规的有效描述，并不声称每一种有限符号语言都不可判定，也不声称爱因斯坦初值演化本身在模拟图灵机。二阶图灵跳跃的下界并不等于所有时空描述的精确图灵度已经得到确定。

因此，独立于坐标识别引力几何的最初目标，可以在 Borel 群轨道描述的层面得到完备实现。而计算定理则划定了这种实现以及所有其他分类方案所能作出的保证的边界：完整的几何可以不依赖优先坐标来描述，却不能总是借助普通算法判定其精确身份。这一区分，而不是某一类具体解的分类，才是本文的核心结果。

## 参考文献

1. Bergmann, P. G. Introduction of "true observables" into the quantum field equations. *Nuovo Cimento* **3**, 1177--1185 (1956).
2. Bergmann, P. G. Observables in general relativity. *Rev. Mod. Phys.* **33**, 510--514 (1961).
3. Komar, A. Construction of a complete set of independent observables in the general theory of relativity. *Phys. Rev.* **111**, 1182--1186 (1958).
4. Panagiotopoulos, A., Sparling, G. & Christodoulou, M. Incompleteness theorems for observables in general relativity. *Phys. Rev. Lett.* **131**, 171402 (2023).
5. Rovelli, C. Partial observables. *Phys. Rev. D* **65**, 124013 (2002).
6. Dittrich, B. Partial and complete observables for canonical general relativity. *Class. Quantum Grav.* **23**, 6155--6184 (2006).
7. Torre, C. G. Gravitational observables and local symmetries. *Phys. Rev. D* **48**, R2373--R2376 (1993).
8. Khavkine, I. Local and gauge invariant observables in gravity. *Class. Quantum Grav.* **32**, 185019 (2015).
9. Dittrich, B., Höhn, P. A., Koslowski, T. A. & Nelson, M. I. Can chaos be observed in quantum gravity? *Phys. Lett. B* **769**, 554--560 (2017).
10. Fell, J. M. G. A Hausdorff topology for the closed subsets of a locally compact non-Hausdorff space. *Proc. Am. Math. Soc.* **13**, 472--476 (1962).
11. Kechris, A. S. *Classical Descriptive Set Theory* (Springer, 1995).
12. Karlhede, A. A review of the geometrical equivalence of metrics in general relativity. *Gen. Relativ. Gravit.* **12**, 693--707 (1980).
13. Coley, A., Hervik, S. & Pelavas, N. Spacetimes characterized by their scalar curvature invariants. *Class. Quantum Grav.* **26**, 025013 (2009).
14. Pravda, V., Pravdová, A., Coley, A. & Milson, R. All space-times with vanishing curvature invariants. *Class. Quantum Grav.* **19**, 6213--6236 (2002).
15. Gao, S. & Kechris, A. S. *On the Classification of Polish Metric Spaces Up to Isometry*. Mem. Am. Math. Soc. **161**, no. 766 (2003).
16. Hallbäck, A., Malicki, M. & Tsankov, T. Continuous logic and Borel equivalence relations. *J. Symbolic Logic* **88**, 1725--1752 (2023).
17. Malicki, M. Isomorphism of locally compact Polish metric structures. *J. Symbolic Logic* **89**, 646--664 (2024).
18. Kechris, A. S. *The Theory of Countable Borel Equivalence Relations* (Cambridge Univ. Press, 2024).
19. Bergfalk, J. & Smythe, I. B. Manifold classification from the descriptive viewpoint. Preprint at <https://arxiv.org/abs/2512.24996> (2025).
20. Sanov, I. N. A property of a representation of a free group. *Dokl. Akad. Nauk SSSR* **57**, 657--659 (1947).
21. Weihrauch, K. *Computable Analysis: An Introduction* (Springer, 2000).
22. Turing, A. M. On computable numbers, with an application to the Entscheidungsproblem. *Proc. Lond. Math. Soc.* **42**, 230--265 (1937).
23. Nabutovsky, A. & Weinberger, S. The fractal nature of Riem/Diff I. *Geom. Dedicata* **101**, 1--54 (2003).
24. Pour-El, M. B. & Richards, J. I. The wave equation with computable initial data such that its unique solution is not computable. *Adv. Math.* **39**, 215--239 (1981).
25. Cubitt, T. S., Pérez-García, D. & Wolf, M. M. Undecidability of the spectral gap. *Nature* **528**, 207--211 (2015).
26. Melnikov, A. G. & Nies, A. The classification problem for compact computable metric spaces. In *The Nature of Computation. Logic, Algorithms, Applications* (CiE 2013), Lect. Notes Comput. Sci. **7921**, 320--328 (Springer, 2013).
27. Downey, R. G. & Melnikov, A. G. Computably compact metric spaces. *Bull. Symbolic Logic* **29**, 170--263 (2023).
28. Etesi, G. & Németi, I. Non-Turing computations via Malament--Hogarth space-times. *Int. J. Theor. Phys.* **41**, 341--370 (2002).
29. Soare, R. I. *Turing Computability: Theory and Applications* (Springer, 2016).
30. Cahen, M. & Wallach, N. Lorentzian symmetric spaces. *Bull. Am. Math. Soc.* **76**, 585--591 (1970).
31. Candela, A. M., Flores, J. L. & Sánchez, M. On general plane fronted waves. Geodesics. *Gen. Relativ. Gravit.* **35**, 631--649 (2003).
32. Holland, J. & Sparling, G. Sachs equations and plane waves II: isometries and conformal isometries. Preprint at <https://arxiv.org/abs/2405.12748> (2024).
33. Donnelly, W. & Giddings, S. B. Diffeomorphism-invariant observables and their nonlocal algebra. *Phys. Rev. D* **93**, 024030 (2016).
34. Brunetti, R., Fredenhagen, K. & Rejzner, K. Quantum gravity from the point of view of locally covariant quantum field theory. *Commun. Math. Phys.* **345**, 741--779 (2016).

## 方法

### 统一的输入描述与忠实标架记录

Whitney 光滑嵌入定理允许我们将所考虑的流形表示为 $\mathbb R^9$ 中可数个相容的局部图像。每个坐标图选取一个有理端点的有界环境空间盒、四个基坐标、一个光滑图像函数及定义在基盒上的洛伦兹度规矩阵。值域、符号、重叠相容性和连通性均是可数光滑函数空间乘积中的 Borel 条件。在开放的重叠区域内，在有理点检验的相容恒等式可以由连续性推广至整个重叠区域。这给出了式（1）中的统一标准 Borel 输入空间，无需为微分同胚等价类选取优先代表。

记 $P=\mathrm{Fr}(M)$ 为全标架丛。对于局部标架 $(x,U)$ 和切向量 $(v,W)$，式（2）中的两个形式为 $\theta=U^{-1}v$、$\omega_g=U^{-1}(W+\Gamma_g(v)U)$，其中 $\Gamma_g(v)$ 为方向 $v$ 上的联络矩阵。令 $d$ 为 $h_g$ 在各连通分支内的长度距离，跨分支的距离定义为无穷。定义紧致半径 $\rho(p)=\min(1,\sup\{r>0:\overline B_d(p,r)\text{ 为紧集}\})$。该函数为正，且在每个分支上是 1-Lipschitz 的。将线元除以 $\rho$ 得到分支内长度距离 $D$；由于 $\log\rho$ 的变化受 $D$ 长度约束，$D$ 是完备且适当的。对于右反射 $J=\operatorname{diag}(-1,1,1,1)$，令 $\widehat D(p,q)=\min\{D(p,q),1+D(p,qJ)\}$。即使标架丛有两个连通分支，它仍然是有限的适当距离。

$(\theta,\omega_g)$ 的二十个对偶向量场乘以 $\rho$ 后，具有单位 $D$ 速度的完备流。由这些流的有理时间及 $J$ 构成的可数有限词，从任意根标架出发产生稠密轨道。按固定顺序记录各词端点间的归一化 $\widehat D$ 距离、扩展 $d$ 距离以及原始标架 Gram 分量，得到 $T_s(p)$。通过可数的逐图折线路径逼近、紧集穷竭和局部常微分方程逼近，可以证明距离和流运算对变化的图像图册描述具有 Borel 依赖性。两个有根记录相等时，词端点之间的对应延拓为关于适当距离的满射等距映射。保持 $d$ 保证该映射在每个标架分支上光滑。与各个流及 $J$ 交换保证了关于整个右 $\mathrm{GL}(4,\mathbb R)$ 作用的等变性；水平场和 Gram 分量确定下降后的时空等距映射。在一个词端点重新取根，只需重新排列同一记录的索引。

### 消除根标架与固定群

在 $Z=[0,1]^{\mathbb N}$ 中固定一个可数的开柱集基。在每个开柱集的有根记录逆像内，用 $\widehat D$ 步长小于1的有限链定义分支。若某分支记录像的闭包包含在某个有界闭球的记录像中，则保留它。适当性、有根等价引理以及到有根等距轨道的1-Lipschitz 距离，保证总有一个被保留的紧补丁。对于等距输入，这个可数补丁族完全相同；对于不等距输入则不相交。稠密词上的可数有限链及紧包含检验给出 Borel 枚举与选择 $K_s$。在任意补丁中选择一个点，并对有根记录重新排列索引，即可重新生成整个补丁族。互逆枚举检验由此定义 Borel 对合，其轨道恰好是这个族。

令 $a,b$ 为 $\mathrm{PSL}(2,\mathbb R)\subset G$ 中两个非对角元为2的剪切矩阵在 $G$ 中的像。它们生成闭离散自由群 $\Delta$。其子群 $\Gamma=\langle a^jba^{-j}:j\ge0\rangle$ 以所列的可数元素为自由生成元，将这些生成元与对合一一对应。若 $(V_n)$ 为记录紧集超空间的可数开基，则编码

$$
 B_s=\{\gamma a^n:\gamma\in\Gamma,\ n\ge0,\ \gamma^{-1}\cdot K_s\in V_n\}.
$$

所有层 $\Gamma a^n$ 两两不交。由于 $\Delta$ 闭且离散，该集合是闭集，其 Fell 开集相交及紧集回避条件均为 Borel 的。对 $(\Gamma,B_s)$ 作共同平移，迫使平移元素属于 $\Gamma$；在各层的 $a^n$ 处检查成员关系即可识别选定补丁。这证明了式（1）的两个方向。完整论证见补充材料第1—6节，其中也包括逐图的 Borel 流构造与定向标记。

### 不依赖分类方法的有效归约

对于每台机器 $e$，在阶段 $n$ 记录已经观察到在 $n$ 步内全部停机、且长度不超过 $n$ 的最长初始输入段。该长度无穷次严格增长，当且仅当 $e$ 对所有输入均停机。通过逐阶段扩展中心比特块，可以统一计算出一个双向无限比特序列：每当长度严格增长时，将比特块移至固定通用词序列中的一个出现位置，并将新的最左比特设为1；其他阶段保留当前平移。此前已固定的比特保持不变。参考序列在所有负索引处为零，在非负索引处包含每个有限词。因此，有限次增长产生参考序列的一个平移；无穷次增长则在任意远的左侧产生1，因而不可能是任何平移。

对于比特序列 $t$，定义解析波形及真空度规

$$
\begin{aligned}
 p_t(u)&=1+\tfrac1{10}\sin^2(\pi u)\left[2+\sin(2\pi u)+\sum_{j\in\mathbb Z}t(j)\operatorname{sinc}^2(u-j)\right],\\
 g_t&=2\,du\,dv+dx^2+dy^2+p_t(u)(x^2-y^2)du^2,
\end{aligned}
$$

其中 $\operatorname{sinc}(z)=\sin(\pi z)/(\pi z)$，在零点连续延拓。利用复平面盒上的可求和平方反比尾界，可以证明级数及其导数在紧集上有效收敛。波形的最小值1恰在整数处达到，整数点的二阶与三阶导数分别恢复比特和破坏反射对称性。平面波的横向曲率特征值为 $\{-p_t,p_t\}$，Ricci 张量为零。测地线方程归结为全局可解的横向线性方程与积分。所有曲率自同态的公共核是平行类光直线，因而等距映射必须以仿射方式变换类光坐标 $u\mapsto au+b$。横向曲率给出 $p_t(u)=a^2p_{t'}(au+b)$。最小值、最小值集合及导数标记迫使 $a=1$ 且 $b\in\mathbb Z$，并且平移后的比特严格匹配。反之，此类平移就是全局等距映射。补充材料第7节给出了式（3）的详细证明，包括输出描述的统一可计算性。将 $\mathbb R^4$ 平凡嵌入 $\mathbb R^9$ 并选择固定有理坐标图，就能够给出同一批几何的有效图册描述。这将反面定理直接纳入正面定理的统一输入框架。

**数据可用性。** 本文不使用观测或实验数据。所有构造均为解析构造，并在正文及补充材料中给出。

**代码可用性。** 随附归档包含数学源文件、此前的有限验证程序及其运行记录。程序检验几何恒等式和有限实例，并不检验不可判定的无穷性质本身；它们没有实现预言机或普遍的有限时间分类器。

**AI 辅助说明。** ChatGPT 辅助了数学探索、代码检验和稿件撰写。作者负责在投稿前核验论证、文献和结论。

**致谢、资助、作者贡献及利益冲突。** 投稿前由作者确认。

**附加信息。** 本文附补充材料。通讯及材料索取请联系 Jing-Hong Han（联系方式待确认）。
