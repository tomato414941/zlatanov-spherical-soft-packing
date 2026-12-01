# Asymptotic Spherical Soft-Packing Energy in the Orthoplex-Bound Range (Zlatanov Conjecture 1)

This note gives a self-contained mathematical proof of the asymptotic Gaussian soft-packing energy limit $\lim_{t \to +\infty} V_t(n + k, n) = 4k(k - 1)$ across the full orthoplex-bound range $2 \le k \le n$, formalized in Lean 4 (`v4.35.0`) in this repository. Each definition and result is annotated with its corresponding Lean declaration name in `SphericalSoftPacking`.

---

## 1. Statement and Context

On $\mathbb{R}^n$ (represented as `Fin n → ℝ`), let $\langle x, y \rangle := \sum_{j=1}^n x_j y_j$ (`SphericalSoftPacking.innerProd`) and $\|x\|^2 := \langle x, x \rangle$ (`SphericalSoftPacking.normSq`). For integers $M, n \ge 1$, a labeled $M$-point spherical codebook (`SphericalSoftPacking.SphericalCode`) is a tuple $C = (c_1, \dots, c_M) \in (S^{n-1})^M$ satisfying $\langle c_i, c_i \rangle = 1$ for every $i$. At scale $t \in \mathbb{R}$, its zero-centered Gaussian soft-packing energy (`SphericalSoftPacking.softPackingEnergy`) and minimum energy (`SphericalSoftPacking.minSoftPackingEnergy`) are
$$G_t(C) := \sum_{i=1}^M \sum_{j \neq i} \exp\bigl(t \langle c_i, c_j \rangle\bigr), \qquad V_t(M, n) := \inf_{C \in (S^{n-1})^M} G_t(C),$$
counting all $M(M - 1)$ ordered off-diagonal pairs. For $n \ge 1$, the set $(S^{n-1})^M$ is nonempty and $G_t(C) \ge 0$, so $V_t(M, n)$ is a finite nonnegative real number (`SphericalSoftPacking.softPackingEnergy_nonneg`, `SphericalSoftPacking.bddBelow_range_softPackingEnergy`, `SphericalSoftPacking.nonempty_sphericalCode`, `SphericalSoftPacking.minSoftPackingEnergy_le`).

**Theorem 1 (Full orthoplex-bound limit)** (*Lean:* `SphericalSoftPacking.orthoplex_soft_packing_limit`).
*For all integers $n, k \in \mathbb{N}$ with $2 \le k \le n$ (in particular $n \ge 2$),*
$$\lim_{t \to +\infty} V_t(n + k, n) = 4k(k - 1).$$

**Corollary 1 (Zlatanov Conjecture 1, soft-packing energy limit)** (*Lean:* `SphericalSoftPacking.zlatanov_conjecture_1`).
*For all integers $n \ge 4$ and $3 \le k \le n - 1$,*
$$\lim_{t \to +\infty} V_t(n + k, n) = 4k(k - 1).$$

**Literature context.** For $M = n + k$ unit vectors in $\mathbb{R}^n$ with $2 \le k \le n$, Rankin's orthoplex bound (Rankin 1955) gives optimal maximum off-diagonal correlation $\rho^*_{n+k, n} = 0$ (Zlatanov 2026, Eq. 66). In Nikola Zlatanov (`arXiv:2608.25805v1`, August 2026), the Gaussian soft-packing energy at signal-to-noise ratio $\gamma > 0$ is defined by $\mathcal{G}_\gamma(\mathcal{C}) = \sum_{i \neq j} \exp\{\frac{n\gamma}{4}(\langle c_i, c_j \rangle - \rho^*_{M, n})\}$ (Eq. 27) with minimum $V_\gamma(M, n) = \min_{\mathcal{C}} \mathcal{G}_\gamma(\mathcal{C})$ (Eq. 30). Under the rescaling $t = n\gamma/4$ and $\rho^*_{n+k,n} = 0$, these coincide verbatim with $G_t(C)$ and $V_t(n + k, n)$. Zlatanov's Theorem 2 (Eq. 35) proves that the optimal high-SNR leading error-probability coefficient $K^*_{M,n}$ for AWGN spherical codes satisfies $K^*_{M,n} = \lim_{\gamma \to \infty} V_\gamma(M, n)$.

Within the orthoplex-bound range $2 \le k \le n$, Zlatanov proved $K^{\mathrm{fix}}_{n+k,n} = 4n(k-1)$ for fixed packing-optimal codes (Proposition 4, Eq. 68), constructed a multiscale moving family showing $K^*_{n+k,n} \le 4k(k - 1)$ for $2 \le k < n$ (Proposition 5, Eqs. 70–76), proved exact equality at the terminal endpoint $k = n$ for every finite $\gamma > 0$ (Theorem 4, Eq. 78) and at the left endpoint $k = 2$ (Theorem 5, Eqs. 83–84), and posed Conjecture 1 (Eq. 92): $K^*_{n+k,n} = 4k(k - 1)$ for all $n \ge 4$ and $3 \le k \le n - 1$. Xiaojian Zeng (`ArtificialZeng/AI-Has-Taste`, `BW2-B40-P04`, September 2026) gave an unformalized proof of the single smallest intermediate case $(n, k) = (4, 3)$ ($K^*_{7, 4} = 24$).

**Scope boundary.** The Lean theorems in `Challenge.lean` and `Solution.lean` prove Theorem 1 and Corollary 1 directly for the Gaussian soft-packing energy limit $\lim_{t \to +\infty} V_t(n + k, n) = 4k(k - 1)$. In addition, `SphericalSoftPacking/NegativeGram.lean` proves the standalone elementary Z-matrix balanced-component decomposition (Section 3) and `SphericalSoftPacking/GramEnergy.lean` proves a standalone convex-kernel Gram energy lower bound (Section 6). The AWGN maximum-likelihood error-probability reduction identifying $K^*_{n+k,n}$ with $\lim_{\gamma \to \infty} V_\gamma(n + k, n)$ remains Theorem 2 of Zlatanov (`arXiv:2608.25805v1`) and is not formalized in this repository. Finite-$t$ lower bounds for $2 \le k < n$ are also not formalized here.

**Why the rank-drop regime $3 \le k \le n - 2$ is hard.** In any bounded-energy limit $u = (u_1, \dots, u_{n+k}) \in (S^{n-1})^{n+k}$ with nonpositive off-diagonal Gram matrix, the strict-negativity graph produces $s$ pairwise orthogonal dependent ("balanced") components $V_1, \dots, V_s$ (Section 3). Each balanced component satisfies $|V_a| \ge 2$ (because its kernel probability vector obeys $p_a(i) \le 1/2$), while rank-nullity gives $n + k \le n + s$. Hence
$$k \le s \le \left\lfloor \frac{n + k}{2} \right\rfloor.$$
When $k \in \{n - 1, n\}$, this forces $s = k$, so the limiting kernel subspace $U_0 \subseteq \mathbb{R}^s$ of dimension $d \ge k$ must equal all of $\mathbb{R}^s$ (full rank on $u$). Starting at $(n, k) = (5, 3)$, however, $k \le n - 2$ permits rank drops with $s > k$: for example, four orthogonal antipodal pairs in $\mathbb{R}^4 \subset \mathbb{R}^5$ give $s = 4 > 3 = k$ and $\dim U_0 = 3 < 4$. Then a coordinate-restricted subspace $U_I \subseteq U_0$ need not contain any nonzero nonnegative vector (Case B). Our converse resolves this by pairing a $\delta$-perturbed cross-cut log inequality (Section 5.2) with elementary Gordan separation and adjoint dimension boosting (Section 5.3), raising $\dim U_0$ by $1$ per Case B step until Case A vertex peeling (Section 4) applies.

**Proof of Theorem 1 and Corollary 1.** Given $\varepsilon > 0$, Proposition 2.1 (`SphericalSoftPacking.eventually_minSoftPackingEnergy_le`) and Theorem 5.1 (`SphericalSoftPacking.eventually_le_minSoftPackingEnergy`) yield $T \in \mathbb{R}$ such that $|V_t(n + k, n) - 4k(k - 1)| < \varepsilon$ for all $t \ge T$. Corollary 1 is the restriction of Theorem 1 to $n \ge 4$ and $3 \le k \le n - 1$. $\blacksquare$

---

## 2. Constructive Upper Bound

**Proposition 2.1 (Unified upper bound)** (*Lean:* `SphericalSoftPacking.eventually_minSoftPackingEnergy_le`).
*For all $2 \le k \le n$ and every $\varepsilon > 0$, eventually as $t \to +\infty$,*
$$V_t(n + k, n) \le 4k(k - 1) + \varepsilon.$$

*Proof.* Let $e_0, \dots, e_{n-1}$ be the standard basis of $\mathbb{R}^n$ (`SphericalSoftPacking.stdBasis`). We split into $k = n$ and $2 \le k < n$.

### 2.1 Terminal endpoint $k = n$ (full cross-polytope)

Take the fixed $2n$-point cross-polytope $C_{\mathrm{cross}} = \{\pm e_0, \dots, \pm e_{n-1}\}$ (`SphericalSoftPacking.crossPolytope`). Every vector has inner product $-1$ with its unique antipodal partner and $0$ with the remaining $2(n - 1)$ codewords. Summing over all $2n$ rows yields (`SphericalSoftPacking.softPackingEnergy_crossPolytope`)
$$G_t(C_{\mathrm{cross}}) = 2n\bigl(2(n - 1) + e^{-t}\bigr) = 4n(n - 1) + 2n e^{-t} \xrightarrow[t \to +\infty]{} 4n(n - 1).$$
Since $V_t(2n, n) \le G_t(C_{\mathrm{cross}})$, the upper bound follows immediately for $k = n$.

### 2.2 Nonterminal range $2 \le k < n$ (multiscale family)

Put $d := n - k \ge 1$. For any real $q$ satisfying $0 < q < \frac{1}{2d}$, set
$$h := 1 - (d - 1)q > \frac{1}{2}, \qquad \alpha := \sqrt{1 + q}, \qquad s_H := \sqrt{h}, \qquad \beta := \frac{\alpha - s_H}{d},$$
$$p := \frac{d q^2}{h} < \frac{1}{2}, \qquad r := \sqrt{1 - p}.$$
Define $n + k = d + 2k$ vectors in $\mathbb{R}^n$ (`SphericalSoftPacking.multiscaleVec`, `SphericalSoftPacking.multiscaleCode`):
- **Auxiliary block** ($d$ vectors, $0 \le i < d$):
  $$a_i := \alpha e_i - \beta \sum_{j=0}^{d-1} e_j.$$
- **Shifted cross-polytope block** ($2k$ vectors, $0 \le a < k$, $\sigma \in \{+1, -1\}$):
  $$b_{a, \sigma} := -\frac{q}{s_H} \sum_{j=0}^{d-1} e_j + \sigma r e_{d + a}.$$

By definition of $\beta$, $\alpha - d\beta = s_H$, and hence
$$-2\alpha\beta + d\beta^2 = \frac{(\alpha - d\beta)^2 - \alpha^2}{d} = \frac{h - (1 + q)}{d} = -q.$$
Direct expansion checks unit norms and every off-diagonal inner product:
- For $0 \le i < d$: $\|a_i\|^2 = (\alpha - \beta)^2 + (d - 1)\beta^2 = \alpha^2 + (-2\alpha\beta + d\beta^2) = (1 + q) - q = 1$.
- For $0 \le i \neq j < d$: $\langle a_i, a_j \rangle = 2(\alpha - \beta)(-\beta) + (d - 2)\beta^2 = -2\alpha\beta + d\beta^2 = -q$.
- For $0 \le a < k$, $\sigma \in \{\pm 1\}$: $\|b_{a,\sigma}\|^2 = d(q/s_H)^2 + r^2 = p + (1 - p) = 1$.
- For $0 \le i < d$ and any $(a, \sigma)$: $\langle a_i, b_{a,\sigma} \rangle = \bigl(-(\alpha - \beta) + (d - 1)\beta\bigr)(q/s_H) = -(\alpha - d\beta)(q/s_H) = -q$.
- For distinct $(a, \sigma) \neq (a', \sigma')$:
  $$\langle b_{a,\sigma}, b_{a',\sigma'} \rangle = \begin{cases} p - r^2 = 2p - 1 & \text{if } a = a' \text{ and } \sigma = -\sigma', \\ p & \text{if } a \neq a'. \end{cases}$$

Counting ordered off-diagonal pairs (each of the $d$ auxiliary vectors sees $d + 2k - 1$ pairs at correlation $-q$; each of the $2k$ shifted vectors sees $d$ pairs at $-q$, $1$ antipodal pair at $2p - 1$, and $2(k - 1)$ orthogonal-axis pairs at $p$) yields the exact closed form (`SphericalSoftPacking.softPackingEnergy_multiscaleCode`):
$$G_t(C_q) = 4k(k - 1)\, e^{t p} + 2k\, e^{t(2p - 1)} + d(d + 4k - 1)\, e^{-t q}.$$

This is the geometric construction of Zlatanov (Proposition 5, Eqs. 70–73). Whereas Zlatanov selects $q_\gamma = \log(n\gamma)/(n\gamma)$ (Eq. 74), our formalization sets the purely algebraic scale (`SphericalSoftPacking.multiscaleQ`)
$$q(t) := \bigl(\sqrt{t}\,\sqrt{\sqrt{t}}\bigr)^{-1} = t^{-3/4}.$$
For $t > 0$, this separates $1/t \ll q(t) \ll 1/\sqrt{t}$ cleanly:
$$q(t) \to 0, \qquad t\, q(t) = t^{1/4} \to +\infty, \qquad t\, q(t)^2 = t^{-1/2} \to 0 \qquad (t \to +\infty)$$
(`SphericalSoftPacking.tendsto_multiscaleQ_zero`, `SphericalSoftPacking.tendsto_mul_multiscaleQ_atTop`, `SphericalSoftPacking.tendsto_mul_multiscaleQ_sq_zero`). Therefore, for all sufficiently large $t$, $0 < q(t) < \frac{1}{2d}$, $h(t) \to 1$, $t p(t) = d \cdot t q(t)^2 / h(t) \to 0$, $t(2p(t) - 1) = 2 t p(t) - t \to -\infty$, and $-t q(t) \to -\infty$. Hence
$$V_t(n + k, n) \le G_t(C_{q(t)}) \xrightarrow[t \to +\infty]{} 4k(k - 1) \cdot 1 + 2k \cdot 0 + d(d + 4k - 1) \cdot 0 = 4k(k - 1). \qquad \square$$

---

## 3. Elementary Z-Matrix Nullity and Balanced Components

Let $u = (u_1, \dots, u_M) \in (S^{n-1})^M$ satisfy $\langle u_i, u_j \rangle \le 0$ for all $i \neq j$. Define the strict-negativity adjacency $i \sim j$ iff $i \neq j$ and $\langle u_i, u_j \rangle < 0$ (`SphericalSoftPacking.negAdj`), its reflexive transitive closure (`SphericalSoftPacking.negRel`), and the connected component $V = \mathrm{negComp}(u, i_0) \subseteq \mathrm{Fin}\,M$ (`SphericalSoftPacking.negComp`). Pairs in distinct components satisfy $\langle u_i, u_j \rangle = 0$ (`SphericalSoftPacking.innerProd_eq_zero_of_not_negRel`), so distinct components span mutually orthogonal subspaces of $\mathbb{R}^n$. Consequently, for the evaluation map $C_0(w) := \sum_{i=1}^M w_i u_i$ (`SphericalSoftPacking.evalLinMap`), $C_0(w) = 0$ holds iff $\sum_{i \in V} w_i u_i = 0$ on every connected component $V$.

Without appealing to general Perron-Frobenius theory, we analyze each connected component directly via a squared-norm inequality.

**Lemma 3.1 (Strict uniform sign on a connected component)** (*Lean:* `SphericalSoftPacking.component_ker_strict_sign`).
*Let $V = \mathrm{negComp}(u, i_0)$. If $v : \mathrm{Fin}\,M \to \mathbb{R}$ satisfies $\sum_{i \in V} v_i u_i = 0$ and $v_j \neq 0$ for some $j \in V$, then:*
1. $\sum_{i \in V} |v_i| u_i = 0$;
2. $v_i \neq 0$ *for every $i \in V$; and*
3. $v_i v_j > 0$ *for all $i, j \in V$.*

*Proof.* Expanding the squared norm on $V$ and using $\|u_i\|^2 = 1$, $v_i v_j \le |v_i|\,|v_j|$, and $\langle u_i, u_j \rangle \le 0$ ($i \neq j$) gives
$$\left\|\sum_{i \in V} |v_i| u_i\right\|^2 = \sum_{i \in V} |v_i|^2 + \sum_{i \in V} \sum_{j \in V \setminus \{i\}} |v_i|\,|v_j|\,\langle u_i, u_j \rangle \le \sum_{i \in V} v_i^2 + \sum_{i \in V} \sum_{j \in V \setminus \{i\}} v_i v_j \langle u_i, u_j \rangle = \left\|\sum_{i \in V} v_i u_i\right\|^2 = 0.$$
Thus $\sum_{i \in V} |v_i| u_i = 0$, proving (1), and equality holds term-by-term across all off-diagonal pairs: whenever $a \sim b$ in $V$, we must have $v_a v_b \ge 0$ (otherwise $|v_a|\,|v_b|\,\langle u_a, u_b \rangle < v_a v_b \langle u_a, u_b \rangle$ would make the sum inequality strict).

If some $i \in V$ had $v_i = 0$, then along a path in $V$ from $i$ to $j$ ($v_j \neq 0$) there would exist a single edge $a \sim b$ with $v_a = 0$ and $v_b \neq 0$. Taking the inner product of (1) with $u_a$ gives
$$0 = |v_a| + \sum_{l \in V \setminus \{a\}} |v_l|\,\langle u_a, u_l \rangle \le |v_b|\,\langle u_a, u_b \rangle < 0,$$
a contradiction. This proves (2). Hence $v_a v_b > 0$ along every edge $a \sim b$, and induction along paths yields (3). $\square$

**Lemma 3.2 (Uniqueness and the $1/2$ coordinate bound)** (*Lean:* `SphericalSoftPacking.component_ker_unique`, `SphericalSoftPacking.prob_coord_le_half_of_sum_zero`).
1. *If $p, w$ satisfy $\sum_{i \in V} p_i u_i = \sum_{i \in V} w_i u_i = 0$ on $V = \mathrm{negComp}(u, i_0)$ and $p_{i_0} \neq 0$, then $w_i = (w_{i_0}/p_{i_0})\, p_i$ for all $i \in V$.*
2. *For any probability vector $p$ on $V$ ($p_i \ge 0$, $\sum_{i \in V} p_i = 1$) with $\sum_{i \in V} p_i u_i = 0$, every $i \in V$ satisfies $p_i \le 1/2$.*

*Proof.* For (1), the difference $d := w - (w_{i_0}/p_{i_0})\, p$ lies in the component kernel and satisfies $d_{i_0} = 0$, so Lemma 3.1(2) forces $d_i = 0$ on $V$. For (2), taking the inner product of $\sum_{h \in V} p_h u_h = 0$ with $u_i$ and applying $\langle u_i, u_h \rangle \ge -1$ (`SphericalSoftPacking.neg_one_le_innerProd_of_unit`) gives
$$0 = p_i + \sum_{h \in V \setminus \{i\}} p_h \langle u_i, u_h \rangle \ge p_i - \sum_{h \in V \setminus \{i\}} p_h = 2p_i - 1. \qquad \square$$

**Proposition 3.3 (Balanced-component decomposition)** (*Lean:* `SphericalSoftPacking.BalancedDecomposition`, `SphericalSoftPacking.buildBalancedDecomposition`).
*Let $V_1, \dots, V_s \subseteq \mathrm{Fin}\,M$ enumerate the dependent connected components of $u$ (those admitting a nonzero kernel vector). Normalizing $|v|$ on each $V_a$ produces canonical vectors $p_1, \dots, p_s \in \mathbb{R}^M$ such that:*
1. *$V_1, \dots, V_s$ are nonempty and pairwise disjoint;*
2. *for each $a \in \mathrm{Fin}\,s$, $0 < p_a(i) \le 1/2$ on $V_a$, $p_a(i) = 0$ outside $V_a$, $\sum_{i \in V_a} p_a(i) = 1$, and $\sum_{i=1}^M p_a(i) u_i = 0$;*
3. *the vectors $p_1, \dots, p_s$ are pairwise orthogonal with $\|p_a\|^2 > 0$ (`SphericalSoftPacking.BalancedDecomposition.innerProd_p_eq_zero`, `SphericalSoftPacking.BalancedDecomposition.innerProd_p_pos`);*
4. *$\ker C_0 = \operatorname{span}\{p_1, \dots, p_s\}$, so the coordinate map $\Phi(\alpha) := \sum_{a=1}^s \alpha_a p_a$ (`SphericalSoftPacking.coordMap`) maps $\mathbb{R}^s$ isomorphically onto $\ker C_0$ (`SphericalSoftPacking.coordMap_injective`); and*
5. *$M \le n + s$ (by rank-nullity on $C_0 : \mathbb{R}^M \to \mathbb{R}^n$, since $\dim \operatorname{range} C_0 \le n$ and $\dim \ker C_0 \le s$).*

In particular, when $M = n + k$, we have $s \ge k$.

---

## 4. Orthonormal Frames, Elementary Gordan Separation, and Case A Vertex Peeling

For a subspace $U \subseteq \mathbb{R}^N$, let $U^\perp := \{x \in \mathbb{R}^N : \forall y \in U,\ \langle x, y \rangle = 0\}$ (`SphericalSoftPacking.orthoComp`). Induction on $d = \dim U$ via rank-nullity on $x \mapsto \langle x, e_0 \rangle$ constructs an orthonormal frame $e_1, \dots, e_d$ spanning $U$ (`SphericalSoftPacking.exists_orthonormal_frame`), with orthogonal projection $\mathrm{projFrame}_e(x) := \sum_{r=1}^d \langle x, e_r \rangle e_r$ (`SphericalSoftPacking.projFrame`, `SphericalSoftPacking.projFrame_ortho`, `SphericalSoftPacking.innerProd_eq_projFrame_add_perp`, `SphericalSoftPacking.projFrame_eq_self_of_span`).

We prove Gordan's alternative directly from minimum-norm optimality on a compact projected simplex, without Hahn-Banach imports.

**Lemma 4.1 (Elementary Gordan separation on a coordinate subset)** (*Lean:* `SphericalSoftPacking.gordan_separation_on_finset`).
*Let $I \subseteq \mathrm{Fin}\,s$ be nonempty and let $U \subseteq \mathbb{R}^s$ be a subspace containing no nonzero nonnegative vector supported on $I$ (that is, $\alpha \in U$, $\alpha_a \ge 0$ on $I$, and $\alpha_a = 0$ off $I$ imply $\alpha = 0$). Then there exists $u \in U^\perp$ such that $u_a > 0$ for every $a \in I$.*

*Proof.* Let $P_\perp x := x - \mathrm{projFrame}_e(x)$ be the orthogonal projection onto $U^\perp$ (using an orthonormal frame $e$ of $U$), and let $\Delta_I := \{x \in \mathbb{R}^s : x_a \ge 0\ \forall a \in I,\ x_a = 0\ \forall a \notin I,\ \sum_{a \in I} x_a = 1\}$. The set $\Delta_I$ is a closed subset of $[0, 1]^s$, hence compact and convex, so its linear image $K := P_\perp(\Delta_I)$ is nonempty, compact, and convex. Therefore $\|y\|^2$ (`SphericalSoftPacking.continuous_normSq`) attains its minimum on $K$ at $u = P_\perp x_{\min}$ for some $x_{\min} \in \Delta_I$.

If $u = 0$, then $x_{\min} = \mathrm{projFrame}_e(x_{\min}) \in U \cap \Delta_I$, contradicting the hypothesis because $\sum_{a \in I} x_{\min}(a) = 1 \neq 0$. Thus $\|u\|^2 > 0$. By first-order optimality of a minimum-norm point in a convex set (`SphericalSoftPacking.innerProd_minNorm_le`: if $\langle u, y \rangle < \|u\|^2$ for some $y \in K$, moving along $(1 - \tau)u + \tau y$ for small $\tau > 0$ strictly lowers the squared norm), every standard basis vector $e_a \in \Delta_I$ ($a \in I$) satisfies
$$0 < \|u\|^2 \le \langle u, P_\perp e_a \rangle = \langle u, e_a \rangle = u_a,$$
and $u = P_\perp x_{\min} \in U^\perp$. $\square$

Next we state the combinatorial engine that peels one vertex from a subspace satisfying the cross-cut inequality.

**Lemma 4.2 (Case A vertex peeling)** (*Lean:* `SphericalSoftPacking.caseA_vertex_peeling`).
*Let $I \subseteq \mathrm{Fin}\,s$, let $U_I \subseteq \mathbb{R}^s$ be a subspace supported on $I$ with $d' := \dim U_I \ge 2$, and let $H : \mathrm{Fin}\,s \times \mathrm{Fin}\,s \to \mathbb{R}$ satisfy the cross-cut inequality*
$$0 \le \sum_{a \in I} \sum_{b \in I} \max(0, \alpha_a)\,\max(0, -\alpha_b)\, H(a, b) \tag{$\star$}$$
*for every sign-changing $\alpha \in U_I$ (having some $a \in I$ with $\alpha_a > 0$ and some $b \in I$ with $\alpha_b < 0$). Suppose **Case A** holds: $U_I$ contains a nonzero nonnegative vector on $I$. Then there exists $a^* \in I$ that is active on $U_I$ ($\exists \lambda \in U_I$ with $\lambda_{a^*} \neq 0$) such that*
$$\sum_{b \in I \setminus \{a^*\}} \exp\bigl(H(a^*, b)\bigr) \ge d' - 1.$$

*Proof.*
1. **Minimal-support normalization.** Among all nonzero nonnegative vectors in $U_I$ supported on $I$, choose $\lambda_0$ minimizing the size $|T|$ of its strict support $T := \{a \in I : \lambda_0(a) > 0\} \neq \emptyset$. Set $\lambda := (\sum_{a \in T} \lambda_0(a))^{-1} \lambda_0 \in U_I$, so $\lambda_a > 0$ on $T$, $\lambda_a = 0$ off $T$, and $\sum_{a \in T} \lambda_a = 1$.
2. **Projection onto $\bar{T} := I \setminus T$.** Let $\pi : U_I \to \mathbb{R}^s$ be coordinate restriction to $\bar{T}$: $(\pi \alpha)_b = \alpha_b$ for $b \in \bar{T}$ and $0$ otherwise. We claim $\ker \pi = \mathbb{R}\lambda$. Suppose $\beta \in \ker \pi$ is not a scalar multiple of $\lambda$. Pick $a_0 \in T$ and form $\delta := \beta - (\beta_{a_0}/\lambda_{a_0})\lambda \in U_I \setminus \{0\}$, which is supported in $T$ and satisfies $\delta_{a_0} = 0$. Pick $\eta \in \{\delta, -\delta\}$ having at least one strictly positive coordinate on $T$, and let $t := \min\{\lambda_a / \eta_a : a \in T,\ \eta_a > 0\} > 0$, attained at $a_{\min} \in T$. Then $\lambda' := \lambda - t\eta \in U_I$ is nonnegative on $I$, satisfies $\lambda'_{a_0} = \lambda_{a_0} > 0$, and vanishes at $a_{\min}$ as well as off $T$, so its strict support is a proper subset of $T$, contradicting minimality of $|T|$. Hence $\dim(\ker \pi) \le 1$, and rank-nullity gives $\dim(\operatorname{range} \pi) \ge d' - 1$.
3. **Asymptotic linearization of $(\star)$.** For $b \in \bar{T}$, set $h(b) := \sum_{a \in T} \lambda_a H(a, b)$. We claim that every $\gamma = \pi(\alpha) \in \operatorname{range} \pi$ with some coordinate $\gamma_b < 0$ ($b \in \bar{T}$) satisfies
   $$S := \sum_{b \in \bar{T}} \max(0, -\gamma_b)\, h(b) \ge 0.$$
   Assume for contradiction that $S < 0$. Define $M_0 := \sum_{a \in T} |\alpha_a|/\lambda_a \ge 0$,
   $$C := \sum_{a \in T}\sum_{b \in \bar{T}} |\alpha_a|\max(0, -\gamma_b)|H(a, b)| + \sum_{a \in \bar{T}}\sum_{b \in \bar{T}} \max(0, \alpha_a)\max(0, -\gamma_b)H(a, b),$$
   and $R := \max\bigl(M_0 + 1,\ (|C| + 1)/(-S)\bigr) > 0$. Then $\beta := R\lambda + \alpha \in U_I$ satisfies $\beta_a = R\lambda_a + \alpha_a > 0$ for every $a \in T$ and $\beta_b = \gamma_b$ for every $b \in \bar{T}$, so $\beta$ is sign-changing on $I$ and $\max(0, -\beta_b) = 0$ for all $b \in T$. Applying $(\star)$ to $\beta$ and splitting the outer sum over $I = T \cup \bar{T}$ gives
   $$0 \le R S + \sum_{a \in T}\sum_{b \in \bar{T}} \alpha_a \max(0, -\gamma_b) H(a, b) + \sum_{a \in \bar{T}}\sum_{b \in \bar{T}} \max(0, \alpha_a)\max(0, -\gamma_b) H(a, b) \le R S + C \le R S + |C| < 0,$$
   a contradiction.
4. **Cardinality bound on $B_+ := \{b \in \bar{T} : h(b) \ge 0\}$.** We claim $|B_+| \ge \dim(\operatorname{range} \pi) \ge d' - 1$. Otherwise, the restriction map $\rho : \operatorname{range} \pi \to \mathbb{R}^{B_+}$ has positive nullity, yielding a nonzero $\gamma \in \operatorname{range} \pi$ vanishing on $B_+$ and outside $\bar{T}$. Replacing $\gamma$ by $\gamma' \in \{\gamma, -\gamma\}$ with some $b_1 \in \bar{T} \setminus B_+$ satisfying $\gamma'_{b_1} < 0$, every term $\max(0, -\gamma'_b)\, h(b)$ ($b \in \bar{T}$) is nonpositive and the $b_1$ term is strictly negative (since $h(b_1) < 0$), contradicting Step 3.
5. **Jensen and averaging.** For every $b \in B_+$, convexity of $\exp$ (Jensen 1906) gives
   $$1 \le \exp\bigl(h(b)\bigr) = \exp\!\left(\sum_{a \in T} \lambda_a H(a, b)\right) \le \sum_{a \in T} \lambda_a \exp\bigl(H(a, b)\bigr).$$
   Summing over $b \in B_+ \subseteq \bar{T} \subseteq I \setminus \{a\}$ (for $a \in T$) and swapping sums yields
   $$d' - 1 \le |B_+| \le \sum_{a \in T} \lambda_a \sum_{b \in I \setminus \{a\}} \exp\bigl(H(a, b)\bigr).$$
   Choosing $a^* \in T$ maximizing $\sum_{b \in I \setminus \{a\}} \exp(H(a, b))$ gives $\lambda_{a^*} > 0$ (so $a^*$ is active on $U_I$) and $\sum_{b \in I \setminus \{a^*\}} \exp(H(a^*, b)) \ge d' - 1$. $\square$

---

## 5. Asymptotic Converse

**Theorem 5.1 (Asymptotic converse)** (*Lean:* `SphericalSoftPacking.eventually_le_minSoftPackingEnergy`).
*For all $2 \le k \le n$ and every $\varepsilon > 0$, eventually as $t \to +\infty$,*
$$V_t(n + k, n) \ge 4k(k - 1) - \varepsilon.$$

### 5.1 Compactness reduction, projected operators, and `BoostState`

Suppose Theorem 5.1 fails for some $\varepsilon > 0$. Then for every $j \in \mathbb{N}$ there exist $t_j \ge j + 1$ and $C^{(j)} = (c_1^{(j)}, \dots, c_{n+k}^{(j)}) \in (S^{n-1})^{n+k}$ with
$$G_{t_j}(C^{(j)}) < 4k(k - 1) - \frac{\varepsilon}{2}.$$
Put $B := 4k(k - 1) + 1 > 0$. Every coordinate $c_i^{(j)}(a)$ lies in $[-1, 1]$ (`SphericalSoftPacking.abs_coord_le_one_of_unit`), and every off-diagonal weight $X_{ih}^{(j)} := \exp(t_j \langle c_i^{(j)}, c_h^{(j)} \rangle)$ lies in $[0, B]$. By sequential compactness on the finite product box $[-1, 1]^{(n+k) \times n} \times [0, B]^{(n+k) \times (n+k)}$ (`exists_subseq_box`, private in `LowerBound.lean`), pass to a common subsequence along which $t_j \to +\infty$, $c_i^{(j)} \to u_i$, and $X_{ih}^{(j)} \to L_{ih}$ for all $i \neq h$.

Immediately, $u_i \in S^{n-1}$, $L_{ih} = L_{hi} \ge 0$, and $\langle u_i, u_h \rangle \le 0$ for all $i \neq h$ (because $\langle u_i, u_h \rangle > 0$ would force $X_{ih}^{(j)} \to +\infty$). Since $\sum_{i \neq h} L_{ih} = \lim_j G_{t_j}(C^{(j)}) \le 4k(k - 1) - \varepsilon/2$, it suffices to prove (`limiting_energy_ge`, private in `LowerBound.lean`)
$$\sum_{i \neq h} L_{ih} \ge 4k(k - 1). \tag{1}$$

Apply Proposition 3.3 (`SphericalSoftPacking.buildBalancedDecomposition`) to $u$ to obtain its balanced decomposition $D$ with $s \ge k$ balanced components $V_1, \dots, V_s \subseteq \mathrm{Fin}(n+k)$ and canonical probability vectors $p_1, \dots, p_s$.

For an orthonormal frame $v = (v_1, \dots, v_m)$ in $\mathbb{R}^n$, define the perpendicular projection $\mathrm{projPerp}_v(x) := x - \mathrm{projFrame}_v(x)$ (`SphericalSoftPacking.projPerp`, symmetric and idempotent via `SphericalSoftPacking.innerProd_projPerp_comm`, `SphericalSoftPacking.projPerp_idem`), the projected evaluation operator $A(c, v)(w) := \mathrm{projPerp}_v(\sum_i w_i c_i)$ (`SphericalSoftPacking.projOp`), and its formal adjoint $A^*(c, v)(y)_i := \langle c_i, \mathrm{projPerp}_v(y) \rangle$ (`SphericalSoftPacking.projOpAdj`), satisfying $\langle A(c, v)w, y \rangle = \langle w, A^*(c, v)y \rangle$ (`SphericalSoftPacking.innerProd_projOp_eq_adj`). Two elementary linear-algebra identities support dimension boosting:
- **Adjoint surjectivity** (`SphericalSoftPacking.exists_range_preimage_projOpAdj`, via `SphericalSoftPacking.finrank_orthoComp_add`): $A^*(c, v)$ maps $\operatorname{range} A(c, v)$ bijectively onto $(\ker A(c, v))^\perp$.
- **Rank-one kernel boost** (`SphericalSoftPacking.finrank_ker_projOp_cons`): prepending a unit vector $v_{\mathrm{new}} \in \operatorname{range} A(c, v)$ to an orthonormal frame $v$ preserves orthonormality, satisfies $\ker A(c, v) \subseteq \ker A(c, v')$, and raises $\dim \ker A(c, v') = \dim \ker A(c, v) + 1$.

A **`BoostState`** (`SphericalSoftPacking.BoostState`) on an active subset $I \subseteq \mathrm{Fin}\,s$ records:
1. a subsequence $(t_j, c^{(j)})$ with $t_j > 0$, $c^{(j)} \to u$, and $\exp(t_j \langle c_i^{(j)}, c_h^{(j)} \rangle) \to L_{ih}$ ($i \neq h$);
2. $m$ orthonormal vectors $v_1^{(j)}, \dots, v_m^{(j)} \in \mathbb{R}^n$, positive scales $\sigma_l^{(j)} > 0$, and limit vectors $z_l \in \mathbb{R}^M$ ($M = n + k$) such that $\sigma_l^{(j)} \langle c_i^{(j)}, v_l^{(j)} \rangle \to z_l(i)$ for all $i$ and $\langle p_a, z_l \rangle > 0$ for all $l \in \mathrm{Fin}\,m$ and $a \in I$; and
3. a $d$-dimensional orthonormal frame $e_1^{(j)}, \dots, e_d^{(j)} \in \mathbb{R}^M$ spanning $\ker A(c^{(j)}, v^{(j)})$ and converging to an orthonormal frame $e_1^{(0)}, \dots, e_d^{(0)}$ inside $\ker C_0$.

Define $U_0^{\mathrm{full}} := \operatorname{span}\{e_1^{(0)}, \dots, e_d^{(0)}\} \subseteq \ker C_0$ (`SphericalSoftPacking.BoostState.U0Full`), its component-coordinate preimage $U_0 := \Phi^{-1}(U_0^{\mathrm{full}}) \subseteq \mathbb{R}^s$ (`SphericalSoftPacking.BoostState.U0`), and the subset-supported subspace $U_I := \{\alpha \in U_0 : \alpha_a = 0\ \forall a \notin I\}$ (`SphericalSoftPacking.BoostState.U_I`). Because $\Phi$ is an isomorphism onto $\ker C_0$, $\dim U_0 = \dim U_0^{\mathrm{full}} = d \le s$ (`SphericalSoftPacking.BoostState.finrank_U0Full`, `SphericalSoftPacking.BoostState.finrank_U0`, `SphericalSoftPacking.BoostState.d_le_s`).

**Initialization ($m = 0$, $I = \mathrm{Fin}\,s$).** Shift $j$ so $t_j > 0$. By pigeonhole on $\dim \ker C^{(j)} \in \{0, \dots, n + k\}$ (`exists_subseq_const_fin`, private in `LowerBound.lean`), pass to a subsequence with constant nullity $d_0$. Rank-nullity on $C^{(j)} : \mathbb{R}^{n+k} \to \mathbb{R}^n$ gives $d_0 \ge k$. Choose orthonormal frames $e^{(j)}$ spanning $\ker C^{(j)}$ and extract a convergent subsequence $e^{(j)} \to e^{(0)}$ on $[-1, 1]^{d_0 \times (n+k)}$; continuity of $C_0$ gives $C_0 e_r^{(0)} = \lim_j C^{(j)} e_r^{(j)} = 0$. This yields an initial state $st_0$ on $I = \mathrm{Fin}\,s$ with $m = 0$ and $\dim(st_0.U_{\mathrm{univ}}) = d_0 \ge k$.

### 5.2 Sign-consistent cross-cut log inequality

For $a, b \in \mathrm{Fin}\,s$ and any $\delta > 0$, define the block energy (`SphericalSoftPacking.BoostState.compEnergy`) and the finite $\delta$-perturbed log matrix (`SphericalSoftPacking.BoostState.perturbedLogMatrix`):
$$M_{ab} := \sum_{i \in V_a} \sum_{h \in V_b} L_{ih}, \qquad H_\delta(a, b) := \log\!\left(\frac{M_{ab} + \delta}{4}\right).$$

**Proposition 5.2 (Sign-consistent cross-cut inequality)** (*Lean:* `SphericalSoftPacking.BoostState.sign_consistent_implies_star`).
*For every `BoostState` on $I$, every $\delta > 0$, and every sign-changing $\alpha \in U_I$,*
$$0 \le \sum_{a \in I} \sum_{b \in I} \max(0, \alpha_a)\,\max(0, -\alpha_b)\, H_\delta(a, b).$$

*Proof.* Write $w_0 := \Phi(\alpha) = \sum_{a \in I} \alpha_a p_a = \sum_{r=1}^d \gamma_r e_r^{(0)} \in U_0^{\mathrm{full}}$, and lift to $w^{(j)} := \sum_{r=1}^d \gamma_r e_r^{(j)} \in \ker A(c^{(j)}, v^{(j)})$, so $w^{(j)} \to w_0$. Split $w^{(j)} = w_+^{(j)} - w_-^{(j)}$ with $w_+^{(j)}(i) := \max(0, w^{(j)}(i))$ and $w_-^{(j)}(i) := \max(0, -w^{(j)}(i))$. On each $V_a$ ($a \in I$), positivity of $p_a$ and disjointness of $\{V_a\}$ give $w_0^+(i) = \max(0, \alpha_a)\,p_a(i)$ and $w_0^-(i) = \max(0, -\alpha_a)\,p_a(i)$, while both vanish outside $\bigcup_{a \in I} V_a$.

For every $l \in \mathrm{Fin}\,m$,
$$\sigma_l^{(j)} \bigl\langle C^{(j)} w_+^{(j)},\, v_l^{(j)} \bigr\rangle = \sum_{i=1}^M w_+^{(j)}(i)\,\sigma_l^{(j)}\langle c_i^{(j)}, v_l^{(j)} \rangle \xrightarrow[j \to \infty]{} \sum_{a \in I} \max(0, \alpha_a)\,\langle p_a, z_l \rangle > 0,$$
and similarly $\sigma_l^{(j)} \langle C^{(j)} w_-^{(j)}, v_l^{(j)} \rangle \to \sum_{b \in I} \max(0, -\alpha_b)\,\langle p_b, z_l \rangle > 0$, because $\alpha$ changes sign on $I$ and $\langle p_a, z_l \rangle > 0$ for all $a \in I$. Since $\sigma_l^{(j)} > 0$, both inner products are strictly positive for all sufficiently large $j$. Meanwhile, $w^{(j)} \in \ker A(c^{(j)}, v^{(j)})$ forces $\mathrm{projPerp}_{v^{(j)}}(C^{(j)} w_+^{(j)}) = \mathrm{projPerp}_{v^{(j)}}(C^{(j)} w_-^{(j)})$. Decomposing along $v^{(j)}$ and its orthogonal complement (`SphericalSoftPacking.innerProd_eq_projFrame_add_perp`) yields, for all sufficiently large $j$,
$$\bigl\langle C^{(j)} w_+^{(j)},\, C^{(j)} w_-^{(j)} \bigr\rangle = \sum_{l=1}^m \bigl\langle C^{(j)} w_+^{(j)}, v_l^{(j)} \bigr\rangle \bigl\langle C^{(j)} w_-^{(j)}, v_l^{(j)} \bigr\rangle + \bigl\|\mathrm{projPerp}_{v^{(j)}}(C^{(j)} w_-^{(j)})\bigr\|^2 \ge 0.$$

Multiply by $t_j > 0$. Since $w_+^{(j)}(i)\, w_-^{(j)}(i) = 0$, all diagonal terms $h = i$ vanish, and $t_j \langle c_i^{(j)}, c_h^{(j)} \rangle = \log X_{ih}^{(j)} \le \log(X_{ih}^{(j)} + \delta/4)$ gives
$$0 \le \sum_{i=1}^M \sum_{h \neq i} w_+^{(j)}(i)\, w_-^{(j)}(h)\, \log\!\bigl(X_{ih}^{(j)} + \delta/4\bigr).$$
Since $L_{ih} + \delta/4 > 0$ for $i \neq h$, taking $j \to \infty$ and grouping by blocks $V_a \times V_b$ (noting that diagonal blocks $a = b$ carry $\max(0, \alpha_a)\max(0, -\alpha_a) = 0$) yields
$$0 \le \sum_{a \in I} \sum_{b \in I} \max(0, \alpha_a)\,\max(0, -\alpha_b) \sum_{i \in V_a} \sum_{h \in V_b} p_a(i)\, p_b(h)\, \log\!\bigl(L_{ih} + \delta/4\bigr).$$
For every $a \neq b$, $q_{ih} := p_a(i)\, p_b(h)$ is a probability distribution on $V_a \times V_b$ with $q_{ih} \le \frac{1}{2} \cdot \frac{1}{2} = \frac{1}{4}$ by Proposition 3.3(2). Concavity of $\log$ on $(0, \infty)$ (Jensen 1906) yields
$$\sum_{(i,h) \in V_a \times V_b} q_{ih} \log\!\bigl(L_{ih} + \delta/4\bigr) \le \log\!\left(\sum_{(i,h) \in V_a \times V_b} q_{ih} L_{ih} + \frac{\delta}{4}\right) \le \log\!\left(\frac{M_{ab} + \delta}{4}\right) = H_\delta(a, b). \qquad \square$$

### 5.3 Case B adjoint dimension boosting

**Proposition 5.3 (Case B dimension boost)** (*Lean:* `SphericalSoftPacking.BoostState.caseB_dimension_boost`).
*Let $st$ be a `BoostState` on a nonempty subset $I \subseteq \mathrm{Fin}\,s$, and suppose **Case B** holds: $U_I$ contains no nonzero nonnegative vector on $I$. Then there exists a `BoostState` $st'$ on the same subset $I$ with $d' = d + 1$ and $U_0 \subseteq U_0'$.*

*Proof.*
1. **Gordan separation on $U_0$.** Case B states that $U_0$ contains no nonzero nonnegative vector supported on $I$. Apply Lemma 4.1 (`SphericalSoftPacking.gordan_separation_on_finset`) directly to $U_0$ to obtain $u_{\mathrm{vec}} \in U_0^\perp$ with $u_{\mathrm{vec}}(a) > 0$ for every $a \in I$.
2. **Lift to $\ker C_0 \cap (U_0^{\mathrm{full}})^\perp$.** Set
   $$z_{\mathrm{new}} := \sum_{a=1}^s \frac{u_{\mathrm{vec}}(a)}{\|p_a\|^2}\, p_a \in \ker C_0.$$
   By `SphericalSoftPacking.BalancedDecomposition.innerProd_comb_p`, $\langle p_a, z_{\mathrm{new}} \rangle = u_{\mathrm{vec}}(a)$ for every $a \in \mathrm{Fin}\,s$ (strictly positive on $I$). For every frame vector $e_r^{(0)} = \Phi(\alpha) \in U_0^{\mathrm{full}}$ ($\alpha \in U_0$), $\langle z_{\mathrm{new}}, e_r^{(0)} \rangle = \sum_a \alpha_a \langle p_a, z_{\mathrm{new}} \rangle = \langle u_{\mathrm{vec}}, \alpha \rangle = 0$.
3. **Project and pull back through $A_j^*$.** Define $z_{\mathrm{seq}}^{(j)} := z_{\mathrm{new}} - \mathrm{projFrame}_{e^{(j)}}(z_{\mathrm{new}}) \in (\ker A_j)^\perp$, where $A_j := A(c^{(j)}, v^{(j)})$. Since $\langle z_{\mathrm{new}}, e_r^{(j)} \rangle \to \langle z_{\mathrm{new}}, e_r^{(0)} \rangle = 0$, we have $z_{\mathrm{seq}}^{(j)} \to z_{\mathrm{new}}$. Fixing $a_0 \in I$, $\langle p_{a_0}, z_{\mathrm{seq}}^{(j)} \rangle \to u_{\mathrm{vec}}(a_0) > 0$, so $z_{\mathrm{seq}}^{(j)} \neq 0$ for all $j \ge J_0$. Shift indices by $J_0$. By `SphericalSoftPacking.exists_range_preimage_projOpAdj`, each $j$ admits $y^{(j)} \in \operatorname{range}(A_j) \setminus \{0\}$ with $A_j^* y^{(j)} = z_{\mathrm{seq}}^{(j)}$.
4. **Rank-one kernel extension.** Put $\sigma_{\mathrm{new}}^{(j)} := \|y^{(j)}\| > 0$ and $v_{\mathrm{new}}^{(j)} := (\sigma_{\mathrm{new}}^{(j)})^{-1} y^{(j)} \in \operatorname{range}(A_j) \cap S^{n-1}$. Because $y^{(j)} \in \operatorname{range}(A_j)$, $\mathrm{projPerp}_{v^{(j)}}(y^{(j)}) = y^{(j)}$, and therefore
   $$\sigma_{\mathrm{new}}^{(j)} \langle c_i^{(j)}, v_{\mathrm{new}}^{(j)} \rangle = \langle c_i^{(j)}, \mathrm{projPerp}_{v^{(j)}}(y^{(j)}) \rangle = (A_j^* y^{(j)})_i = z_{\mathrm{seq}}^{(j)}(i) \to z_{\mathrm{new}}(i).$$
   Prepending $v_{\mathrm{new}}^{(j)}$ to $v^{(j)}$ produces an orthonormal frame $v'^{(j)}$ of size $m + 1$ with $\ker A(c^{(j)}, v^{(j)}) \subseteq \ker A(c^{(j)}, v'^{(j)})$ and $\dim \ker A(c^{(j)}, v'^{(j)}) = d + 1$ (`SphericalSoftPacking.finrank_ker_projOp_cons`).
5. **Limiting frame lies in $\ker C_0$ and contains $U_0$.** Choose orthonormal frames $e'^{(j)}$ spanning $\ker A(c^{(j)}, v'^{(j)})$ and extract a convergent subsequence $e'^{(j)} \to e'^{(0)}$ on $[-1, 1]^{(d+1) \times M}$. To verify $e'^{(0)}_r \in \ker C_0$, fix $a_0 \in I$ and $l \in \mathrm{Fin}(m + 1)$. By Cauchy-Schwarz (`SphericalSoftPacking.innerProd_sq_le`),
   $$\bigl\langle C^{(j)} p_{a_0},\, v'^{(j)}_l \bigr\rangle^2 \le \|C^{(j)} p_{a_0}\|^2 \xrightarrow[j \to \infty]{} \|C_0 p_{a_0}\|^2 = 0,$$
   so $\langle C^{(j)} p_{a_0}, v'^{(j)}_l \rangle \to 0$, whereas $\sigma'^{(j)}_l \langle C^{(j)} p_{a_0}, v'^{(j)}_l \rangle \to \langle p_{a_0}, z'_l \rangle > 0$. Dividing yields $(\sigma'^{(j)}_l)^{-1} \to 0$. Since $e'^{(j)}_r \in \ker A(c^{(j)}, v'^{(j)})$ has zero perpendicular projection off $v'^{(j)}$,
   $$\|C^{(j)} e'^{(j)}_r\|^2 = \sum_{l=1}^{m+1} \left((\sigma'^{(j)}_l)^{-1} \sum_{i=1}^M e'^{(j)}_r(i)\,\sigma'^{(j)}_l \langle c_i^{(j)}, v'^{(j)}_l \rangle\right)^2 \xrightarrow[j \to \infty]{} \sum_{l=1}^{m+1} \bigl(0 \cdot \langle e'^{(0)}_r, z'_l \rangle\bigr)^2 = 0.$$
   Because $C^{(j)} e'^{(j)}_r \to C_0 e'^{(0)}_r$, we obtain $C_0 e'^{(0)}_r = 0$. Finally, every $w_0 = \sum_r \gamma_r e_r^{(0)} \in U_0^{\mathrm{full}}$ is the limit of $w^{(j)} \in \ker A(c^{(j)}, v^{(j)}) \subseteq \ker A(c^{(j)}, v'^{(j)})$, which satisfies $w^{(j)} = \mathrm{projFrame}_{e'^{(j)}}(w^{(j)})$ (`SphericalSoftPacking.projFrame_eq_self_of_span`); letting $j \to \infty$ gives $w_0 = \mathrm{projFrame}_{e'^{(0)}}(w_0) \in U_0'^{\mathrm{full}}$, so $U_0 \subseteq U_0'$. $\square$

### 5.4 Boost termination, peeling induction, and sending $\delta \to 0^+$

**Inner boost loop** (`BoostState.boost_to_caseA`, private in `LowerBound.lean`). Induct on $\mathrm{gap} \ge s - d$. When $s - d = 0$, we have $d = s$ and hence $U_0 = \mathbb{R}^s$; any coordinate basis vector $e_{a_0}$ ($a_0 \in I$, nonempty since $\dim U_I \ge 2$) belongs to $U_I$ and witnesses Case A immediately. When $s - d > 0$, either $U_I$ is already in Case A or Proposition 5.3 yields $st_1$ on $I$ with $d_1 = d + 1$ and $U_I \subseteq U_{1, I}$, reducing $s - d$ by $1$ without decreasing $\dim U_I$. Thus every `BoostState` with $\dim U_I \ge 2$ boosts in at most $s - d$ steps to a Case A state $st'$ on $I$ with $\dim U_I' \ge \dim U_I$.

**Outer vertex-peeling induction** (`BoostState.peeling_energy_bound`, private in `LowerBound.lean`). Fix $\delta > 0$. We prove by induction on $r_{\mathrm{rem}} \ge 1$ that every `BoostState` on $I \subseteq \mathrm{Fin}\,s$ with $\dim U_I \ge r_{\mathrm{rem}}$ satisfies
$$\sum_{a \in I} \sum_{b \in I \setminus \{a\}} \exp\bigl(H_\delta(a, b)\bigr) \ge r_{\mathrm{rem}}(r_{\mathrm{rem}} - 1).$$
For $r_{\mathrm{rem}} = 1$, the lower bound is $0$. For $r_{\mathrm{rem}} = r + 1 \ge 2$:
1. Boost $st$ to a Case A state $st_1$ on $I$ with $\dim(st_1.U_I) \ge r + 1$.
2. Proposition 5.2 verifies $(\star)$ for $H_\delta$ on $st_1.U_I$, so Lemma 4.2 (`SphericalSoftPacking.caseA_vertex_peeling`) produces an active vertex $a^* \in I$ with
   $$\sum_{b \in I \setminus \{a^*\}} \exp\bigl(H_\delta(a^*, b)\bigr) \ge \dim(st_1.U_I) - 1 \ge r.$$
3. Restrict $st_1$ to $I' := I \setminus \{a^*\}$ (`SphericalSoftPacking.BoostState.restrictSubset`, preserving $\langle p_a, z_l \rangle > 0$ for $a \in I' \subseteq I$). Because $a^*$ is active on $st_1.U_I$, the evaluation functional $\alpha \mapsto \alpha(a^*)$ on $st_1.U_I$ is surjective onto $\mathbb{R}$ with kernel $st'.U_{I'}$, so rank-nullity gives $\dim(st'.U_{I'}) = \dim(st_1.U_I) - 1 \ge r$.
4. Symmetry $L_{ih} = L_{hi}$ implies $M_{ab} = M_{ba}$ and hence $H_\delta(a, b) = H_\delta(b, a)$ for $a \neq b$. Splitting out row and column $a^*$ and applying the induction hypothesis on $I'$ gives
   $$\sum_{a \in I}\sum_{b \in I \setminus \{a\}} \exp\bigl(H_\delta(a, b)\bigr) = 2 \sum_{b \in I \setminus \{a^*\}} \exp\bigl(H_\delta(a^*, b)\bigr) + \sum_{a \in I'}\sum_{b \in I' \setminus \{a\}} \exp\bigl(H_\delta(a, b)\bigr) \ge 2r + r(r - 1) = (r + 1)r.$$

**Concluding (1) and Theorem 5.1.** Applying the induction to $st_0$ on $I = \mathrm{Fin}\,s$ with $r_{\mathrm{rem}} = k$ (using $k \ge 2$ and $\dim(st_0.U_{\mathrm{univ}}) = d_0 \ge k$) gives, for every $\delta > 0$,
$$k(k - 1) \le \sum_{a \neq b} \frac{M_{ab} + \delta}{4} \implies 4k(k - 1) \le \sum_{a \neq b} M_{ab} + \delta s^2.$$
Sending $\delta \to 0^+$ yields $\sum_{a \neq b} M_{ab} \ge 4k(k - 1)$. Since $V_1, \dots, V_s$ are pairwise disjoint subsets of $\mathrm{Fin}(n + k)$ and $L_{ih} \ge 0$,
$$4k(k - 1) \le \sum_{a \neq b} \sum_{i \in V_a} \sum_{h \in V_b} L_{ih} \le \sum_{i \neq h} L_{ih} \le 4k(k - 1) - \frac{\varepsilon}{2},$$
a contradiction. This proves (1) and Theorem 5.1. $\blacksquare$

---

## 6. Auxiliary Convex-Kernel Gram Energy Lower Bound

The module `SphericalSoftPacking/GramEnergy.lean` provides `SphericalSoftPacking.continuous_normSq` and `SphericalSoftPacking.innerProd_minNorm_le` to `SubspacePeeling.lean` (used in Lemma 4.1). In addition, it formalizes a standalone discrete-geometry theorem with the same minimum-norm plus vertex-peeling structure (retained as an auxiliary result, not one of the two compared theorems in `comparator.json`).

**Theorem 6.1 (Convex-kernel Gram energy lower bound)** (*Lean:* `SphericalSoftPacking.convex_kernel_gram_energy_lower_bound`).
*Let $r, s \in \mathbb{N}$ satisfy $r + 1 \le s$, let $x_1, \dots, x_s \in \mathbb{R}^r$, and let $f : \mathbb{R} \to \mathbb{R}$ be convex, monotone nondecreasing, and nonnegative. Then*
$$\sum_{a=1}^s \sum_{b \neq a} f\bigl(\langle x_a, x_b \rangle\bigr) \ge f(0)\,(s - r)(s - r - 1).$$

*Proof.* Let $K := \operatorname{conv}\{x_1, \dots, x_s\} \subset \mathbb{R}^r$, which is compact and convex. Let $v \in K$ minimize $\|y\|^2$ over $K$. By `SphericalSoftPacking.innerProd_minNorm_le`, $\langle v, x_b \rangle \ge \|v\|^2 \ge 0$ for every $b \in \mathrm{Fin}\,s$. By Carathéodory's theorem (Carathéodory 1911), $v = \sum_{a \in T} \lambda_a x_a$ is a convex combination of some subset $T \subseteq \mathrm{Fin}\,s$ with $|T| \le r + 1$. For every $b \notin T$, monotonicity of $f$ and Jensen's inequality (Jensen 1906) yield
$$f(0) \le f\bigl(\langle v, x_b \rangle\bigr) = f\!\left(\sum_{a \in T} \lambda_a \langle x_a, x_b \rangle\right) \le \sum_{a \in T} \lambda_a f\bigl(\langle x_a, x_b \rangle\bigr).$$
Summing over the $|(\mathrm{Fin}\,s) \setminus T| \ge s - r - 1$ indices $b \notin T$, swapping sums, and maximizing over $a \in T$ produces a vertex $a^* \in T$ satisfying $\sum_{b \neq a^*} f(\langle x_{a^*}, x_b \rangle) \ge f(0)(s - r - 1)$ (`SphericalSoftPacking.exists_vertex_gram_energy_ge`). Peeling $a^*$ splits out $2 \sum_{b \neq a^*} f(\langle x_{a^*}, x_b \rangle)$ plus the off-diagonal sum on $s - 1$ points, and induction on $s - r - 1$ yields $f(0)(s - r)(s - r - 1)$. $\square$

Specializing Theorem 6.1 to $f(u) = \max(0, 1 + u)$ and $f(u) = e^u$ gives the ReLU and exponential Gram-energy bounds (`SphericalSoftPacking.relu_gram_energy_lower_bound`, `SphericalSoftPacking.exp_gram_energy_lower_bound`):
$$\sum_{a \neq b} \max\bigl(0, 1 + \langle x_a, x_b \rangle\bigr) \ge (s - r)(s - r - 1), \qquad \sum_{a \neq b} \exp\bigl(\langle x_a, x_b \rangle\bigr) \ge (s - r)(s - r - 1).$$

---

## 7. Cross-Reference Table

| Mathematical Result | Lean File | Declaration (`SphericalSoftPacking.*`) |
|---|---|---|
| Core definitions, inner-product & infimum bounds | `Challenge.lean`, `SphericalSoftPacking/Defs.lean` | `innerProd`, `normSq`, `SphericalCode`, `softPackingEnergy`, `minSoftPackingEnergy`, `innerProd_sq_le`, `abs_coord_le_one_of_unit`, `neg_one_le_innerProd_of_unit`, `softPackingEnergy_nonneg`, `bddBelow_range_softPackingEnergy`, `nonempty_sphericalCode`, `minSoftPackingEnergy_le` |
| Cross-polytope upper bound ($k = n$) | `SphericalSoftPacking/UpperBound.lean` | `stdBasis`, `crossPolytope`, `softPackingEnergy_crossPolytope` |
| Multiscale upper bound ($2 \le k < n$, $q(t) = t^{-3/4}$) | `SphericalSoftPacking/UpperBound.lean` | `multiscaleQ`, `tendsto_multiscaleQ_zero`, `tendsto_mul_multiscaleQ_atTop`, `tendsto_mul_multiscaleQ_sq_zero`, `multiscaleVec`, `multiscaleCode`, `softPackingEnergy_multiscaleCode` |
| Proposition 2.1 (Unified upper bound) | `SphericalSoftPacking/UpperBound.lean` | `eventually_minSoftPackingEnergy_le` |
| Strict-negativity graph & orthogonality | `SphericalSoftPacking/NegativeGram.lean` | `negAdj`, `negRel`, `negComp`, `innerProd_eq_zero_of_not_negRel`, `evalLinMap` |
| Lemma 3.1 (Component strict uniform sign) | `SphericalSoftPacking/NegativeGram.lean` | `component_ker_strict_sign` |
| Lemma 3.2 (Uniqueness & $p_i \le 1/2$) | `SphericalSoftPacking/NegativeGram.lean` | `component_ker_unique`, `prob_coord_le_half_of_sum_zero` |
| Proposition 3.3 (Balanced decomposition) | `SphericalSoftPacking/NegativeGram.lean` | `BalancedDecomposition`, `BalancedDecomposition.innerProd_p_eq_zero`, `BalancedDecomposition.innerProd_p_pos`, `BalancedDecomposition.innerProd_comb_p`, `buildBalancedDecomposition` |
| Orthonormal frames & orthogonal projection | `SphericalSoftPacking/SubspacePeeling.lean` | `orthoComp`, `projFrame`, `projFrame_ortho`, `innerProd_eq_projFrame_add_perp`, `projFrame_eq_self_of_span`, `exists_orthonormal_frame` |
| Lemma 4.1 (Elementary Gordan separation) | `SphericalSoftPacking/SubspacePeeling.lean` | `gordan_separation_on_finset` |
| Lemma 4.2 (Case A vertex peeling) | `SphericalSoftPacking/SubspacePeeling.lean` | `caseA_vertex_peeling` |
| Projected operator, adjoint & rank-one boost | `SphericalSoftPacking/LowerBound.lean` | `projPerp`, `innerProd_projPerp_comm`, `projPerp_idem`, `projOp`, `projOpAdj`, `innerProd_projOp_eq_adj`, `finrank_orthoComp_add`, `exists_range_preimage_projOpAdj`, `finrank_ker_projOp_cons` |
| Compactness, coordinates & `BoostState` | `SphericalSoftPacking/LowerBound.lean` | `exists_subseq_box` *(private)*, `exists_subseq_const_fin` *(private)*, `coordMap`, `coordMap_injective`, `BoostState`, `BoostState.U0Full`, `BoostState.U0`, `BoostState.U_I`, `BoostState.finrank_U0Full`, `BoostState.finrank_U0`, `BoostState.d_le_s`, `BoostState.restrictSubset` |
| Proposition 5.2 (Cross-cut log inequality) | `SphericalSoftPacking/LowerBound.lean` | `BoostState.compEnergy`, `BoostState.perturbedLogMatrix`, `BoostState.sign_consistent_implies_star` |
| Proposition 5.3 (Case B dimension boost) | `SphericalSoftPacking/LowerBound.lean` | `BoostState.caseB_dimension_boost` |
| Boost loop, peeling induction & converse (Theorem 5.1) | `SphericalSoftPacking/LowerBound.lean` | `BoostState.boost_to_caseA` *(private)*, `BoostState.peeling_energy_bound` *(private)*, `limiting_energy_ge` *(private)*, `eventually_le_minSoftPackingEnergy` |
| Theorem 1 & Corollary 1 (Main limits) | `Challenge.lean`, `SphericalSoftPacking/Main.lean` | `orthoplex_soft_packing_limit`, `zlatanov_conjecture_1` |
| Theorem 6.1 (Auxiliary Gram energy lower bound) | `SphericalSoftPacking/GramEnergy.lean` | `continuous_normSq`, `innerProd_minNorm_le`, `exists_vertex_gram_energy_ge`, `convex_kernel_gram_energy_lower_bound`, `relu_gram_energy_lower_bound`, `exp_gram_energy_lower_bound` |

---

## 8. References and Verification Note

- N. Zlatanov, *Beyond Minimum Distance: The Optimal Leading Coefficient in the High-SNR Error-Probability Expansion for AWGN Spherical Codes*, arXiv:2608.25805v1 (August 2026). [arXiv:2608.25805v1](https://arxiv.org/abs/2608.25805v1)
- X. Zeng, *The Optimal High-SNR Leading Coefficient for Seven Spherical Codewords in Four Dimensions*, `ArtificialZeng/AI-Has-Taste`, `reproducible_source_code/BigWIN2/BW2-B40-P04` (September 2026). [GitHub: ArtificialZeng/AI-Has-Taste](https://github.com/ArtificialZeng/AI-Has-Taste)
- R. A. Rankin, *The Closest Packing of Spherical Caps in $n$ Dimensions*, Proc. Glasgow Math. Assoc. **2** (1955), no. 3, 139–144. [DOI: 10.1017/S2040618500033219](https://doi.org/10.1017/S2040618500033219)
- P. Gordan, *Ueber die Auflösung linearer Gleichungen mit reellen Coefficienten*, Math. Ann. **6** (1873), 23–28. [DOI: 10.1007/BF01442864](https://doi.org/10.1007/BF01442864)
- J. L. W. V. Jensen, *Sur les fonctions convexes et les inégalités entre les valeurs moyennes*, Acta Math. **30** (1906), 175–193. [DOI: 10.1007/BF02418571](https://doi.org/10.1007/BF02418571)
- C. Carathéodory, *Über den Variabilitätsbereich der Fourier'schen Konstanten von positiven harmonischen Funktionen*, Rend. Circ. Mat. Palermo **32** (1911), 193–217. [DOI: 10.1007/BF03014795](https://doi.org/10.1007/BF03014795)

**Verification and disclosure.** The complete formalization in `Challenge.lean`, `Solution.lean`, and `SphericalSoftPacking/*.lean` compiles sorry-free under Lean `v4.35.0` using only the standard axioms (`propext`, `Quot.sound`, `Classical.choice`) and is configured for Palomar Comparator verification (`comparator.json`) on the two compared theorems `SphericalSoftPacking.zlatanov_conjecture_1` and `SphericalSoftPacking.orthoplex_soft_packing_limit`. The proof and Lean formalization were developed with AI assistance under human supervision and have been reviewed by automated agents; they have not yet undergone independent human mathematical peer review.
