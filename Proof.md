# Sharp certificates for simple-path parity under mixed vertex and edge failures

**Review draft · version 1.** Codex GPT-6 and its research agents developed this manuscript and the accompanying Lean proofs. The formal targets are the sharp size thresholds for arbitrary inputs with and without a cap. The algorithm, running time and extremal classification are separate mathematical arguments. No human peer review is claimed.

**Abstract.** We consider a spanning subgraph that preserves the set of length parities realized by vertex-simple paths, for all surviving pairs under every set of at most \(f\) vertex and edge failures in total. In a multigraph each edge failure removes one specified copy. For every order and multiplicity cap we determine the worst-case minimum number of retained identities, classify the extremal inputs and count their minimum certificates. A fixed Vandermonde representation of the hyperconnectivity matrix gives a deterministic polynomial construction. Grouping support edges by the first dimension at least two in which their rows are coloops gives the sharp bound and an exact decomposition of its deficit. The certificate supports path recovery in linear time for fixed \(f\).

## 1. Results

Let \(G\) be a finite undirected multigraph. Every edge has its own identity and contributes one to path length. For \(s,t\in V(G)\) put
\[
 \mathcal P_G(s,t)=\{|E(P)|\bmod 2:P\text{ is a vertex-simple }s,t\text{-path in }G\}.
\]
For equal ends we allow only the zero-edge path, so the answer is \(\{0\}\). For distinct disconnected ends it is empty. Thus loops may be discarded. The **support** of a multigraph has one simple edge for each distinct nonloop pair of positive multiplicity. After failures we take the support of the surviving copies.

Fix an integer \(f\ge0\). A **certificate** is a spanning submultigraph \(S\subseteq G\) such that
\[
 \mathcal P_{S-X-F}(s,t)=\mathcal P_{G-X-F}(s,t)                  \tag{1}
\]
for every \(X\subseteq V(G)\), \(F\subseteq E(G)\) with \(|X|+|F|\le f\) and every \(s,t\in V(G)\setminus X\).
Removing an identity absent from \(S\) has no effect on it. In particular, the same choice of \(S\) serves all fault sets and all pairs. We count retained edge identities.

Write \(\tau(G)\) for the minimum number of identities in a certificate, suppressing the parameter \(f\), and \(m_G(e)\) for the number of copies of the unordered pair \(e\). Loops may be added to any input and occur in no minimum certificate. We omit them throughout.

Call a graph **irredundant** if it has no proper spanning certificate. Every minimum certificate \(S\) of \(G\) is irredundant. Indeed, a certificate of \(S\) is a certificate of \(G\) by restricting a failure record of \(G\) to the identities of \(S\). Moreover, if a proper certificate exists, deleting any one identity outside it is safe, by inclusion of the surviving path sets. Thus every identity of an irredundant graph has a failure record witnessing its necessity.

Let \(\mu\) be a positive integer or \(\infty\). We require \(m_G(e)\le\mu\) for every nonloop pair. Thus \(\mu=1\) gives the simple graph problem. For integers \(d\ge2\) put \(g_d(r)=\sum_{j=1}^r\min(d,j-1)\). For \(2\le d\le f+2\) define
\[
 w_d=\min\{\mu,f+3-d\},\qquad q_d=dw_d.
\]
For \(2\le d\le r\) we have \(g_d(r)=dr-\binom{d+1}{2}\). This is the size of
\[
 J_{d,r}=K_d\vee\overline K_{r-d},
\]
the join of a clique \(C\) of order \(d\) and an independent set \(I\) of order \(r-d\).

**Theorem 1 (size and construction).** Put \(M_{f,\mu}(0)=M_{f,\mu}(1)=0\), and for \(r\ge2\) put
\[
 \boxed{\displaystyle
 M_{f,\mu}(r)=
 \max_{2\le d\le\min(r,f+2)}
 \min\{\mu,f+3-d\}\left(dr-\binom{d+1}{2}\right).}               \tag{2}
\]
For \(r\ge1\), the maximum of \(\tau(G)\) over connected inputs of order \(r\) equals \(M_{f,\mu}(r)\). For prescribed component orders \(r_1,\ldots,r_c\) the answer is \(\sum_i M_{f,\mu}(r_i)\). For arbitrary graphs of order \(n\) it is \(M_{f,\mu}(n)\).

A certificate within this bound can be constructed deterministically in polynomial time. For fixed \(f\), a query specifying the failures, two surviving vertices and a parity can be answered in \(O_f(n)\) word operations on an \(n\)-vertex input, including the return of a realizing path if one exists. We use explicit edge lists and word-sized indices for vertices and identities. The size guarantee is a worst-case bound. The algorithm need not minimize the certificate of its particular input.

For \(r\ge3\) abbreviate
\[
 k=\min(f+2,r-1),\qquad M_d=w_dg_d(r),\qquad
 M=M_{f,\mu}(r)=\max_{2\le d\le k}M_d.
\]
Indeed, if \(d=r\) is available in (2), its support is also \(J_{r-1,r}\), with \(g_r(r)=g_{r-1}(r)\) and \(w_r\le w_{r-1}\). We call \(d\) *maximizing* if \(2\le d\le k\) and \(M_d=M\). This convention counts the complete support only once.

**Theorem 2 (extremal inputs).** Let \(r\ge3\). Up to relabelling, the irredundant graphs of size \(M\) are exactly the multigraphs on \(J_{d,r}\) with \(w_d\) copies of every support edge, where \(d\) is maximizing.

An input \(G\) of order \(r\) satisfies \(\tau(G)=M\) if and only if one of the following cases holds for a maximizing \(d\).

1. The support of \(G\) is \(J_{d,r}\) and \(w_d\le m_G(e)\le\mu\) independently on every support edge. The minimum certificates retain any \(w_d\) identities of each support pair. Their number is
\[
 \prod_{e\in E(J_{d,r})}\binom{m_G(e)}{w_d}.
\]
2. We have \(r=d+2\), \(w_d=1\) and complete support \(K_r\), with arbitrary positive allowed multiplicities. Each minimum certificate omits one pair and retains one identity on every other pair. All these choices work, giving
\[
 \sum_{e\in E(K_r)}\ \prod_{a\in E(K_r)\setminus\{e\}}m_G(a)
\]
minimum certificates.

For \(r\ge3\) the second case is the only way an extremal input can have a support pair absent from a minimum certificate. Even if several dimensions maximize (2), all minimum certificates of a fixed extremal input have the same dimension and weight.

**Simple graphs.** For \(r\ge2\) and \(\mu=1\), the factor \(g_d(r)\) in (2) increases by \(r-d-1\) on going from \(d\) to \(d+1\). With \(d_r=\min(r,f+2)\) the worst-case value is
\[
                        b_f(r)=d_r r-\binom{d_r+1}{2}.
\]
The same worst case is forced using vertex failures alone. If \(r\le f+3\), every edge of a simple input is compulsory. Keep its ends and at most one further vertex by failing the other vertices of the component. The edge itself is then the only odd simple path between its ends.

For \(r\ge3\) the maximizing dimension in Theorem 2 is uniquely \(d=\min(f+2,r-1)\). The extremal simple inputs up to isomorphism are \(J_{d,r}\) and, only when \(r=f+4\), also \(K_r\). The same classification and minimum certificates on these inputs hold under vertex failures alone. We justify this restriction in Section 8.

**Examples.** For two failures a simple component on six vertices needs at most \(4\cdot6-10=14\) edges. A four-clique with two additional nonadjacent vertices joined to the clique attains this bound. For \(r=7,\ f=3,\ \mu=\infty\), the four terms of (2) are
\[
 \begin{array}{c|rrrr}
 d&2&3&4&5\\ \hline
 f+3-d &4&3&2&1\\
 dr-\binom{d+1}{2}&11&15&18&20\\
 \text{product}&44&45&36&20
 \end{array}
\]
Here an extremal graph has a triangle joined to four independent vertices and three copies of each pair in its support. Testing one copy uses one vertex failure and two edge failures. Already on two vertices (2) gives \(\min(\mu,f+1)\), illustrating why the identities matter.

### Related results

Kalai introduced hyperconnectivity [1]. The matrix and monomial specialization appear in Crespo Ruiz and Santos [2, Definition 1.3, Lemma 2.3, Definition 2.4 and the proof of Theorem 2.5]. Their Lemma 4.7 and Corollary 4.9 treat complete bipartite ranks. The generic complete-graph rank is recorded in [3, Lemma 1.1].

In the generic setting the strict decrease of positive rank increments follows from exterior algebraic shifting [4, Theorems 2.1(2), 2.2(7) and §§2.7–2.8], [5, §2.2, Theorem 2.1(5,7) and Remark 3.2]. Indeed the lexicographic prefix with smaller endpoint at most \(i\) counts the rank in dimension \(i\) in the shifted graph. If row \(i+1\) is nonempty, row \(i\) contains all its larger endpoints and also \(i+1\). This argument requires genericity. Our construction uses prescribed distinct rational labels, so we give a direct proof for those labels. For related stress constructions and generic exterior-power duality see [6, Lemma 3.5] and [7, Theorem 1.1(2), Definition 2.2 and p. 8].

The clique joined to an independent set occurs in the redundant-rigidity construction of Kaszanitzky and Király [8, Lemma 8.4 and Figure 4] and in the induced-subgraph spanning-tree problem of Sorkin, Steger and Zenklusen [9, pp. 2–4]. Király [10, Lemma 16] covers failed edges by endpoints away from a specified pair. Jordán [11, §4, equation (8) and the opening of the proof of Theorem 4.3] uses coning to descend one dimension in matroid closure. The theorem there concerns matroid connectivity. Here an explicit polynomial map handles the fixed labels. The count groups support pairs by the first dimension at least two in which their rows are coloops.

Berg and Jordán [12, Theorem 1.4] study mixed connectivity with cut cost \(\ell |Z|+|E(A,B)|\) and multiplicities bounded by \(\ell\), where \(Z\) is the vertex cut and \(A,B\) are the two remaining sides. Unit vertex cost in that model forces simplicity. In (1) the vertex cost is one independently of multiplicity, and the required information includes all surviving simple-path parities.

The two-parity property inside a nonbipartite block is a special case of the group-labelled path results of Kawase, Kobayashi and Yamaguchi [13, Lemmas 4, 6–7 and Proposition 8]. Linear-time even-path search in undirected graphs is classical [14]. We include the path arguments because a parity-preserving walk can repeat a cut vertex. For example, a triangle attached only at the middle of a two-edge path supplies an odd walk between its ends, although their only simple path is even.

Lochet et al. [15, pp. 47:3–47:4, Lemma 1.2] study lengths of paths modulo an integer between specified terminals after arc failures. Their bound counts retained vertices in a restricted class of directed graphs. In (1) we count edge identities and use both parities, all surviving pairs and one joint budget for vertices and edges.

## 2. Small orders and lower bounds

Orders zero and one have minimum zero, with the empty edge set as the unique minimum certificate. At order two, with \(m\) copies of the unique potential pair, the minimum is \(\min(m,f+1)\). If fewer are retained, failing them leaves an input edge and no certificate edge. Conversely \(f\) failures cannot remove \(f+1\) retained copies. Equality in the worst-case bound therefore requires \(m\ge w_2\), and each minimum certificate chooses \(w_2\) copies in that case. Thus there are \(\binom m{w_2}\) choices at equality. The irredundant extremal input has exactly \(w_2\) copies.

Fix \(2\le d\le\min(r,f+2)\) and take a multigraph of support \(J_{d,r}\) with at least \(w_d\) copies of every pair in the support. Suppose a certificate retains fewer than \(w_d\) identities on one such pair. Fail all its retained identities on that pair and delete \(d-2\) vertices of \(C\) as specified below. The total cost is at most \(w_d+d-3\le f\), and at least one input copy of the tested pair survives.

For a clique pair keep just its two ends from \(C\). The input still has their odd edge, while in the certificate the two ends lie on the same side of a bipartition. For a pair \(ay\) with \(a\in C\) and \(y\in I\), keep \(a\) and another clique vertex \(b\). The input has the even path \(b,a,y\). In the certificate the only possible neighbor of \(y\) is \(b\), which precludes an even simple path from \(b\) to \(y\). Thus every support pair requires at least \(w_d\) identities.

Taking exactly \(w_d\) copies on every support pair gives an irredundant connected input with \(w_d[\binom d2+d(r-d)]=w_dg_d(r)\) identities. Maximizing proves the lower bound in (2). For simple graphs none of the tests uses an edge failure.

## 3. A two-coordinate test for safe insertion

Choose distinct rational labels \(t_v\), one per vertex. Let \(p_i(v)=(t_v^j)_{j=0}^{i-1}\) be a column vector for \(i\ge1\). For an oriented pair \(uv\), the row \(R_i(uv)\) has blocks \(p_i(v)^{\mathsf T}\) at \(u\) and \(-p_i(u)^{\mathsf T}\) at \(v\), and zeros elsewhere. Reversing orientation negates the row. For a simple support \(H\), use one row per pair and write \(\rho_i(H)\) for their rank over \(\mathbb Q\).

For any \(2\le d\le r-1\), the complete graph on \(r\) vertices has rank at most \(g_d(r)\). Indeed the assignments \(x_v=Bp_d(v)\) for symmetric \(d\times d\) matrices \(B\) annihilate the rows, and the \(p_d(v)\) span \(\mathbb Q^d\). Thus these assignments form a kernel subspace of dimension \(\binom{d+1}2\) in \(dr\) coordinates. The join \(J_{d,r}\) has \(g_d(r)\) independent rows. In a dependence, inspecting the block of each vertex of \(I\) first kills the coefficients on its \(d\) incident edges by Vandermonde independence. The clique then has at most \(d-1\) neighbors per vertex, so all remaining coefficients vanish. We call a simple support with exactly \(g_d(r)\) edges and independent rows a **basis in dimension \(d\)**. Such a basis spans the complete graph in that dimension.

We use two elementary path facts about finite simple graphs. A graph is 2-connected if it has at least three vertices and stays connected upon deletion of any one vertex. The following two-unit flow argument will also give a path algorithm. In a network with nonnegative integral capacities, start at zero flow and augment one unit along a residual source-to-sink path until two units are sent. If this fails, the residual reachable set defines a cut of capacity at most one, since all forward arcs across the cut are saturated and the reverse flow is zero. A flow of value two gives two paths by repeatedly extracting a simple path of positive flow and subtracting one unit. Discard leftover circulations. Keep residual reverse arcs separate from original arcs in the opposite direction. Since the second augmentation may cancel flow along the first, extract the paths from the final flow.

* Two connected nonadjacent vertices with no single separating vertex lie on a cycle. Split each internal vertex into input and output joined by a unit arc, with the two ends unsplit. Represent each edge by arcs in both directions of capacity two from outputs to inputs. A cut of capacity below two would disconnect the ends after removal of at most one internal vertex. Hence two internally disjoint paths exist, and their union is a cycle.
* In a nonbipartite 2-connected graph, any two distinct vertices \(s,t\) admit simple paths of both parities. Find an odd cycle \(Q\) from a same-color edge in a failed two-coloring by tree-depth parity and the corresponding tree path. Split **all** vertices with unit capacities. Connect a source to the inputs of \(s,t\) and the outputs of vertices of \(Q\) to a sink. Give these arcs and both directions of graph edges capacity two. A cut of capacity below two could use only split arcs and remove at most one vertex. A surviving start could still reach a surviving cycle vertex by 2-connectivity, contradicting the cut. Unit capacities at all vertices force the two extracted paths to use distinct starts and to give vertex-disjoint connectors. Truncate at the first vertex of \(Q\), allowing length zero for a start on \(Q\). They end at distinct vertices of \(Q\) and have no internal vertex on \(Q\). The two arcs of the odd cycle complete them to simple paths of opposite parity.

**Lemma 3 (insertion).** Suppose \(a,b\) are distinct nonadjacent vertices of \(H\) and \(R_2(ab)\) is in the span of the rows of \(H\) at dimension two. Then inserting \(ab\) preserves every set \(\mathcal P_H(s,t)\).

**Proof.** Write \(p_v=p_2(v)\). Every column assignment \(x_v\in\mathbb Q^2\) satisfying
\[
                          p_v^{\mathsf T}x_u=p_u^{\mathsf T}x_v
                          \quad(uv\in E(H))                       \tag{3}
\]
must also satisfy (3) at \(ab\). A symmetric matrix \(B\) gives such an assignment by \(x_v=Bp_v\).

If \(a,b\) are disconnected, use \((1,0)^{\mathsf T}\) on the component of \(a\) and zero elsewhere. This contradicts (3) at \(ab\). If \(z\ne a,b\) separates them, put \(h=(-t_z,1)^{\mathsf T}\) and use \(x_v=hh^{\mathsf T}p_v\) on the component of \(a\) in \(H-z\), zero elsewhere. This works across \(z\) since \(h^{\mathsf T}p_z=0\), yet the discrepancy at \(ab\) is \((t_a-t_z)(t_b-t_z)\ne0\).

By the first path fact take a maximal 2-connected subgraph \(C\) containing a cycle through \(a,b\), including all edges induced by its vertices. Each component outside \(C\) touches at most one vertex of \(C\). Two attachments would yield a path joining them with all interior vertices outside. Adding that path preserves connectivity after deletion of any one vertex, contradicting maximality.

If \(C\) is bipartite with \(a,b\) on the left, set \(x_v=(t_v,0)^{\mathsf T}\) on the left and \((0,1)^{\mathsf T}\) on the right. These values satisfy (3) on \(C\). At an attachment \(z\) with \(x_z=(u,v)^{\mathsf T}\), the symmetric matrix
\[
                        B_z=\begin{pmatrix}u-vt_z&v\\v&0\end{pmatrix}
\]
sends \(p_z\) to \(x_z\). Extend by this matrix on the attached component and by zero on unrelated components. The discrepancy at \(ab\) is \(t_a-t_b\ne0\), again impossible. Hence a bipartite \(C\) keeps its coloring on insertion.

In any simple path using \(ab\), the segment from the first to the last vertex of \(C\) stays in \(C+ab\). An outside excursion would repeat its attachment. The segment has distinct ends. Replace it by a simple path in \(C\) of the same parity, using the coloring if \(C\) is bipartite and the second path fact otherwise. The exterior pieces have no other vertices in \(C\), so the resulting path is simple. This proves the lemma. \(\square\)

## 4. Constructing the certificate

Work separately in each original component of order \(r\ge2\), retaining no edges on isolated vertices. For each pair of multiplicity \(m\), retain exactly \(\min(m,f+1)\) copies initially. Whenever this drops a copy, at least one retained copy survives any permitted edge failures if both ends survive.

Let \(H\) denote the current simple support, and let \(m_e\) be the current multiplicity of \(e=ab\). Set
\[
                            k_e=f+3-m_e\ge2.
\]
Call a support edge a *coloop at dimension \(i\)* if its \(R_i\) row lies outside the span of the other support rows. Whenever \(e\) is not a coloop at \(k_e\), delete one copy of \(e\). Update the multiplicities and support and repeat until no test permits a deletion. A fixed order on the edge identities makes all choices deterministic.

**Lemma 4 (deletion).** Each deletion preserves (1).

**Proof.** Restrict an arbitrary original failure record to this component, allowing identities already absent. The supports before and after the step coincide unless the tested copy and both ends survive and all \(m_e-1\) other current copies of \(e\) fail. This leaves at most \(f-(m_e-1)=k_e-2\) other faults.

Form \(Z\) from the failed vertices and, for every failed identity on another current pair, one endpoint outside \(\{a,b\}\). Such an endpoint exists because the pair differs from \(ab\). Hence \(|Z|\le k_e-2\) and \(a,b\notin Z\). The extra vertices in \(Z\) are used only in the proof.

Set \(P(T)=\prod_{z\in Z}(T-t_z)\), with empty product one. Let \(U\) have as rows the coefficients of \(P(T)\) and \(TP(T)\) in increasing powers through degree \(k_e-1\), padded by zeros. In every row multiply the vertex block at \(v\) on the right by \(P(t_v)U^{\mathsf T}\). Since \(Up_{k_e}(v)=P(t_v)p_2(v)\), the same map for all rows gives
\[
                    R_{k_e}(uv)\longmapsto
                      P(t_u)P(t_v)R_2(uv).                       \tag{4}
\]
Apply it to a representation of \(R_{k_e}(ab)\) by the **other pairs** of \(H\). The left multiplier is nonzero. Every nonzero term on the right is supported by a surviving pair after the deletion. Drop the zero blocks for the failed vertices only. Keep every surviving vertex, including the auxiliary endpoints in \(Z\). The relation now uses rows of the actual surviving support, allowing zero coefficients for pairs incident with \(Z\). This gives the span condition in Lemma 3. That lemma compares exactly the two surviving supports. Since the failure record was arbitrary, the argument composes over all deletions. \(\square\)

**One basis suffices for simple graphs.** Set \(i=f+2\). If \(r\le i\), keep the entire component. Otherwise retain the original edges indexing any row basis of its dimension-\(i\) matrix. Its size is at most \(g_i(r)\) by Section 3. Every omitted surviving pair admits the projection (4) at dimension \(i\) from this fixed basis, because no failed edge is parallel to the omitted pair. Insert the surviving omitted pairs in any order and apply Lemma 3 at each step. This proves the simple upper bound directly. For multigraphs an individual failed copy may have both endpoints on the tested pair. The separate charge for the other copies in Lemma 4 is essential.

## 5. Counting copies and locating equality

**Lemma 5 (fixed labels).** Fix one simple support \(H\) on \(r\ge2\) vertices. Write \(\rho_0=0\), \(\rho_i=\rho_i(H)\) and \(\Delta_i=\rho_i-\rho_{i-1}\). Then
\[
              \Delta_{i+1}>0\quad\Longrightarrow\quad
              \Delta_i\ge\Delta_{i+1}+1 \qquad(i\ge1).             \tag{5}
\]
In particular, if the rows at dimension \(d-1\) are dependent, \(d\ge2\), then
\[
                     \frac{\rho_{d-1}}{d-1}-\frac{\rho_d}{d}
                        \ \ge\ \frac12 .                          \tag{6}
\]

**Proof.** Let \(T=\operatorname{diag}(t_v)\) and \(b_j=T^j\mathbf1\). Identify a coefficient vector of the support rows with a skew-symmetric matrix \(\Omega\) having zeros off the support. For the chosen orientation \(uv\), put the coefficient in entry \(uv\) and its negative in \(vu\). Grouping coordinates by powers, the resulting row combination in dimension \(i\) has columns \(\Omega b_0,\ldots,\Omega b_{i-1}\). The possible last columns when the earlier ones vanish therefore form a space
\[
       L_i=\{\Omega b_{i-1}:\Omega b_j=0 \text{ for }0\le j<i-1\},
       \qquad \dim L_i=\Delta_i .
\]
The dimension identity follows by projecting the space of combinations onto the earlier columns.

For \(y=\Omega b_i\in L_{i+1}\), both \(T\Omega+\Omega T\) and \(T\Omega T\) are skew-symmetric on the same support. They kill \(b_0,\ldots,b_{i-2}\) and send \(b_{i-1}\) to \(y,Ty\), respectively. Thus \(L_i\supseteq L_{i+1}+TL_{i+1}\). Since \(\Omega\mathbf1=0\) for the matrices representing \(L_{i+1}\), \(L_{i+1}\) lies in \(\mathbf1^\perp\). A nonzero invariant subspace of \(T\) contains a coordinate vector. Indeed, applying the polynomial
\[
                       \prod_{w\ne v}\frac{T-t_wI}{t_v-t_w}
\]
to a vector nonzero at \(v\) isolates that coordinate. No coordinate vector lies in \(\mathbf1^\perp\). Thus for nonzero \(L_{i+1}\) the sum \(L_{i+1}+TL_{i+1}\) strictly contains \(L_{i+1}\), proving (5).

At dimension \(r-1\) the support rows are independent. At each vertex a dependence would give a zero combination of at most \(r-1\) distinct Vandermonde vectors of its neighbors. All incident coefficients must vanish. Consequently dependence at \(d-1\) implies a positive increment at some index at least \(d\). Applying (5) backwards gives \(\Delta_d>0\) and \(\Delta_j\ge\Delta_d+d-j\) for \(1\le j<d\). Summing yields
\(\rho_{d-1}\ge(d-1)\Delta_d+\binom d2\). Dividing the excess over \((d-1)\Delta_d\) by \(d(d-1)\) gives (6). \(\square\)

**Counting on one support.** On \(r\ge3\) vertices let \(S\) be either an output of the deletion procedure or an irredundant graph. The conclusion for an empty edge set is immediate, so assume that its simple support \(H\) is nonempty. Put \(m_e=m_S(e)\) and \(k_e=f+3-m_e\). At termination \(m_e\le f+1\) and \(e\) is a coloop at \(k_e\). Both conclusions hold for any irredundant graph as well, since otherwise the initial truncation or Lemma 4 permits a deletion. These arguments work for a disconnected support because the row coordinates of different components are disjoint.

A coloop stays a coloop at higher dimensions, since truncating a relation preserves its coefficients. For each \(e\in E(H)\) let \(d_e\) be the first dimension **among integers at least two** at which it is a coloop. By independence at \(r-1\) we have
\[
 2\le d_e\le\min(k_e,r-1)\le k,\qquad
 m_e\le w_{d_e}=\min(\mu,f+3-d_e).                               \tag{7}
\]

Put \(D=\max_e d_e\), let \(A_d=\{e:d_e=d\}\), and let \(H_d\) have edge set \(\{e:d_e\ge d\}\) on the original vertex set. In particular \(H_2=H\) and \(H_{D+1}\) has no edges.

At dimension \(d\), the rows of \(A_d\) are independent modulo the rows of \(H_{d+1}\), since every dependence on \(H\) has zero coefficients on coloops. Thus
\[
                   |A_d|=\rho_d(H_d)-\rho_d(H_{d+1}).
\]
For \(3\le d\le D\) the rows of \(H_d\) at dimension \(d-1\) are dependent. Choose any edge in \(H_d\). It occurs with nonzero coefficient in a dependence on \(H\) at \(d-1\). Every edge outside \(H_d\) is already a coloop there, so that very dependence is supported on \(H_d\). This works even if \(A_d\) is empty.

Divide the rank differences by \(d\) and shift the second sum by one index. Each parenthesis below compares ranks on one fixed support, allowing (6). The symmetric-matrix kernel in dimension two gives \(\rho_2(H)\le2r-3\). Hence
\[
 \begin{aligned}
 \sum_{d=2}^D\frac{|A_d|}{d}
   &=\frac{\rho_2(H)}2+
      \sum_{d=3}^D\left(\frac{\rho_d(H_d)}d
                        -\frac{\rho_{d-1}(H_d)}{d-1}\right)\\
   &\le\frac{2r-3}{2}-\frac{D-2}{2}
    =r-\frac{D+1}{2}.
 \end{aligned}
\]

Write \(\eta=r-(D+1)/2-\sum_e1/d_e\), which is nonnegative by this inequality.

Choose the **least** \(h\) maximizing \(q_j\) over \(2\le j\le D\). Using \(M_h=q_h(r-(h+1)/2)\) and \(q_{d_e}/d_e=w_{d_e}\) gives the exact identity
\[
\begin{aligned}
 M-|E(S)|={}&(M-M_h)+\frac{q_h(D-h)}2+q_h\eta\\
 &+\sum_{e\in E(H)}
   \left(\frac{q_h-q_{d_e}}{d_e}+w_{d_e}-m_e\right).
\end{aligned} \tag{8}
\]
Every displayed summand is nonnegative. This proves \(|E(S)|\le M\). At equality \(h=D\) and \(M_D=M\). The least-index choice forces \(q_j<q_D\) for every \(2\le j<D\). Hence **every** support pair has \(d_e=D\) and \(m_e=w_D\). In particular \(|E(H)|=g_D(r)\), and its rows are independent at dimension \(D\) because each one is a coloop.

**Stability of the count.** For \(r\ge3\), if \(S\) is a nonempty minimum certificate of any \(G\) and \(\varepsilon=M-\tau(G)\), (8) gives
\[
 M-M_h\le\varepsilon,\qquad
 D-h\le\frac{2\varepsilon}{q_h},\qquad
 \sum_e(w_{d_e}-m_e)\le\varepsilon,\qquad
 |\{e:q_{d_e}<q_h\}|\le k\varepsilon .
\]
The last bound follows because a positive difference of two integral \(q_j\) is at least one and \(d_e\le k\). It leaves ties in \(q_j\) unresolved. These estimates concern the pairs and multiplicities retained in \(S\). The input may have arbitrarily many extra copies even at zero deficit when \(\mu=\infty\), as the first case of Theorem 2 will show. The support classification at zero deficit requires a further argument using the necessity of individual identities.

**Combining components.** A certificate restricted to one original component must be a certificate there, since a test confined to that component can spend the full budget. Conversely the union of component certificates works for every record. The optima therefore add, and disjoint unions of the examples of Section 2 attain the sum. For an arbitrary total order, write
\[
 M_{f,\mu}(r)=\max_{2\le d\le f+2} w_dg_d(r).
\]

For \(d>r\ge2\), \(g_d(r)=g_r(r)\) and \(w_d\le w_r\), which proves the formula also with this fixed index range. It holds directly for \(r=0,1\). Each \(g_d(r)/r\) is nondecreasing for \(r>0\), being an average of nondecreasing increments. The same holds for \(M_{f,\mu}(r)/r\), giving \(M_{f,\mu}(a)+M_{f,\mu}(b)\le M_{f,\mu}(a+b)\). Together with Section 2 this proves the size assertions of Theorem 1.

## 6. Construction time and path queries

Use distinct integer labels \(1,\ldots,n\) across the input, with \(n=|V(G)|\). Test a coloop by comparing ranks with and without its row. On a component of order \(r\ge2\), at dimensions at least \(r-1\) return the coloop answer immediately by Vandermonde independence, even for a large binary-encoded budget. There are at most as many successful passes as input edges, and each pass tests at most the current number of support pairs. The matrices have polynomial dimensions and entries of polynomial bit length. In elimination with pivoting, each entry of a remaining Schur complement is a bordered minor divided by the pivot minor, by the block determinant identity. The determinant expansion bounds all these bit lengths polynomially, so reduced rational arithmetic suffices. This proves deterministic polynomial construction time for explicitly listed identities.

### 6.1. Filtering by identity

Let \(m=|E(G)|\) with identities counted, \(a=|E(S)|\), and \(h\) be the number of distinct surviving nonloop pairs of \(S\). Store the certificate once, with dense indices for vertices, an immutable record for each retained identity and one list per pair represented in \(S\), containing just its retained identities. The construction already groups copies by pair. A query receives the two surviving ends, requested bit, and lists \(X,F\) as in (1). The query is promised to be valid, so it need not check membership of a supplied identifier in the original input.

One word must hold an original identity, for instance an index in the explicit input using enough bits to address \(n+m+1\) items. A return of literal identifiers of unbounded bit length has a separate output cost. A table of original edges of length \(m\) need never be cleared or scanned during a query. External vertex names, if used, can be indexed once and translated for the \(|X|+2\) supplied vertices by binary search.

1. For equal surviving ends return the length-zero path for bit zero and reject bit one. A failed end lies outside the query domain. Mark \(X\) in a fresh length-\(n\) array. For each stored pair with unmarked ends, select the first retained identity outside \(F\). If there is one, create **one** undirected support-edge record pointing to that identity, with two incident list entries pointing to the same record. Discard the temporary data after the query. This leaves \(S\) intact.
2. Use only these support edges for all searches. If the distinct ends are disconnected, reject both bits. Otherwise decompose their component, obtain its chain of blocks, and choose paths as below. Keep the support-edge record on every parent edge, cycle edge and graph arc of a flow network. A reversed traversal still names the same undirected record.
3. Output the vertices in order and the selected original identity at each step. Only graph arcs contribute path edges. Source, sink and split arcs contribute none. A chosen path in the support lifts by these pointers to \(S-X-F\), and hence to \(G-X-F\), with exactly the same vertices and parity. Conversely a surviving simple path in \(S\) projects to a support path of the same length. Equation (1) then certifies a negative answer for \(G\) as well. No expansion through the sequence of certificate deletions is involved.

The order of filtering and collapse matters. On two vertices with retained copies \(i,j\) and \(F=\{i\}\) the only edge in the answer must be \(j\). A fixed choice of \(i\) with no fallback would fail. If \(F\) contains only discarded identities, including loops, no retained record is removed. Failed identities incident with a failed vertex can be ignored during filtering. The global budget in (1) remains unchanged. A pair reduced to one support edge can be a bridge even if several copies survive, since a two-edge return through parallel copies repeats a vertex.

**Fault filtering.** With indexed vertices direct comparison costs
\[
 O\bigl(n+|X|+|F|+(1+|F|)a\bigr).
\]
By (2), \(a\le (f+1)(f+2)n\) even with \(\mu=\infty\). Thus this stage costs \(O_f(n)\) word operations. The bound also covers isolated vertices and components wholly removed. For a variant with variable \(f\), a sorted permanent index of the \(a\) retained identities and a temporary failure bitmap on those records give \(O(n+a+|X|+|F|\log(2+a))\) query time with dense vertex indices. This optional variant requires no index on all \(m\) original identities.

### 6.2. Blocks and their incidence tree

In each connected component of the surviving simple support take an undirected depth-first search tree. Every nontree edge joins a descendant to an ancestor, since a search examines all edges of its subtree before returning. Write \(\operatorname{disc}(u)\) for the discovery time of \(u\). In postorder compute \(\operatorname{low}(v)\) as the minimum of \(\operatorname{disc}(v)\), the discovery times of ancestors reached by back edges from \(v\), and the low values of its children. Exclude the parent tree edge from the back-edge test. For a child \(v\) of a nonroot \(u\), link the tree edge \(uv\) to the parent edge of \(u\) exactly when
\[
                 \operatorname{low}(v)<\operatorname{disc}(u).
\]
This means a back edge from the subtree of \(v\) reaches a strict ancestor of \(u\). Equality permits a cycle returning just to \(u\). In two triangles meeting only at \(u\), with the root elsewhere in the first triangle, a weak inequality could merge the second triangle with the first.

Form the classes of linked tree edges in a second tree traversal. Process parents before children. Give a tree edge its parent's class label across a link and otherwise start a new class. Put each back edge in the class of the parent edge at its deeper end. No repeated search up a parent chain is needed.

A link joins consecutive tree edges on a fundamental cycle, and every consecutive pair along the tree part of such a cycle is linked, so the tree edges of each class form a subtree. A class consisting of one tree edge on no fundamental cycle is a bridge, as no other edge crosses its tree cut. Every other class is a union of cycles joined through shared edges. Removing any one vertex leaves these cycles connected with every such overlap still nonempty. In a component with \(r'\) vertices and \(b\) classes, the incidence graph of vertices and classes is connected and has \((r'-1)+b\) edges, since a class of \(j\) tree edges has \(j+1\) vertices. It is a tree. In particular different classes meet in at most one vertex, and that vertex separates their branches. This proves that the classes are exactly the maximal 2-connected blocks and the individual bridges.

Bucket each edge by class. Process one bucket at a time, using a vertex-indexed temporary map to create a local vertex record and its incidence edge only on first encounter in the bucket. Reset just the entries touched. Each bucket therefore has its own adjacency lists with pointers to the original support-edge records. In a component on \(r'\) vertices with \(b\) classes the local vertex count is \(r'-1+b\). Since \(b\le r'-1\), over all components the total length of local vertex lists is at most \(2n\) and that of local edge incidences is \(2h\). Clearing an entire length-\(n\) array per block would lose the bound even on a path.

### 6.3. Realizing the requested parity

**The chain.** A simple path between distinct connected ends uses edges precisely in the blocks on the unique incidence-tree chain between them. An internal vertex of a path in a chain block can itself lie off the incidence-tree chain. For instance, the two-edge route between adjacent vertices of a triangle uses its third vertex. To prove the assertion, compress every maximal run of edges in the same block of a simple path to the entry vertex, the block node and the exit vertex. The resulting incidence-tree walk has no immediate reversal. At a block the contacts are distinct by simplicity, and at a junction consecutive blocks differ by maximality. A walk without immediate reversal in a tree is the unique simple chain between its ends. Conversely distinct nonconsecutive chain blocks cannot share a vertex and consecutive ones share only their prescribed junction, by uniqueness of tree paths. Thus arbitrary simple local choices concatenate, with each junction written once.

**Parity and recovery.** In each chain block take a spanning tree rooted at its entry. Its tree route to the exit is a default simple path. Color by depth modulo two and scan edges. If the default sum modulo two matches the request, use the default routes. If it differs and all blocks pass, reject because every route in a bipartite block has the same parity between its contacts. In the remaining case reserve one block in which the coloring fails. Take a same-color edge in that block and its tree route to form an odd cycle \(Q\). Two simultaneous climbs to the common ancestor after equalizing depths suffice for that one route. A bridge always passes the coloring test.

Use the two disjoint connectors of Section 3 from the entry and exit of the reserved block to \(Q\). The two cycle arcs yield opposite parities, so one choice supplies the change. The split network is needed only in that block. It has linear size in its local lists, and the two augmentations and two extractions each take a constant number of linear searches. An endpoint already on \(Q\) has a zero-edge connector, even if both endpoints lie on \(Q\).

**Output cost.** A simple answer contains at most \(n-1\) identities. With the pointers above its lift costs one constant-time operation per edge. Even without pointers, scanning the retained adjacency list of each departing vertex for the next neighbor and a surviving identity costs at most \(2a\) inspected incidences over the whole simple path, since no departure vertex repeats. This second implementation also works at fixed \(f\). A fresh scan of the entire certificate per pair could cost \(\Theta(n^2)\) even on an \(n\)-vertex path with no failures. A search through the original \(m\) edges could exceed the bound even for one output edge. For the pointer implementation, total search and output work after filtering is \(O(n+h)\) with \(O(n+h)\) temporary words for the direct-comparison method. This establishes \(O_f(n)\) per query, including a realizing path with its original identities whenever one exists. No shortest-path guarantee is required. This completes the proof of Theorem 1. \(\square\)

## 7. Structure of an irredundant extremal graph

### 7.1. Surviving parities of a spanning set

Write \(\mathcal B(L)\) if every two distinct vertices of \(L\) admit simple paths of both parities.

**Lemma 6 (complete span).** Suppose a simple graph \(H\) on \(r\) vertices spans the complete graph in dimension \(d\), where \(2\le d\le r-1\). After at most \(d-2\) vertex and simple edge failures in total the surviving graph has property \(\mathcal B\). Under the same budget with vertex failures alone its rank in dimension two is \(2u-3\), where \(u\) is the number of survivors.

**Proof.** Let \(X\) be the failed vertices and \(Y\subseteq E(H)\) the failed simple edges. For any pair \(ab\notin Y\) of surviving vertices, cover each pair of \(Y\) by one endpoint outside \(\{a,b\}\). Adjoin these endpoints to \(X\) to form \(Z\). Then \(|Z|\le d-2\) and \(a,b\notin Z\). Apply (4) at dimension \(d\) to a representation of \(R_d(ab)\) by the rows of \(H\). All failed terms vanish, and the multiplier on \(ab\) is nonzero. Thus \(R_2(ab)\) lies in the span of the surviving rows. The covering set may depend on \(ab\).

Insert all missing nonfailed pairs using Lemma 3. This preserves every simple-path parity set and leaves a graph on \(u=r-|X|\ge3\) vertices with at most \(d-2-|X|\le u-3\) missing pairs. This graph is 2-connected. A separation after deleting one vertex would require at least \(u-2\) missing pairs across a cut on \(u-1\) vertices. It also contains a triangle, since for any present edge at most \(u-3\) of the \(u-2\) possible common neighbors are lost. Section 3 gives both parities for every distinct pair. If \(Y\) is empty the surviving rows span the complete graph in dimension two, which has rank \(2u-3\) by the basis \(J_{2,u}\). \(\square\)

### 7.2. Witnesses for necessary identities

Let \(S\) now be irredundant of size \(M\), with the maximizing dimension \(d\) and weight \(w=w_d\) obtained in Section 5. Its support \(H\) is a basis in dimension \(d\). If \(r=d+1\), the edge count already forces \(H=K_r\). For \(r\ge d+2\) we have
\[
 f=d+w-3. \tag{9}
\]
Indeed, if \(f+3-d>w\), the multiplicity cap binds and \(d+1\) is available with \(w_{d+1}=w\). Since \(g_{d+1}(r)-g_d(r)=r-d-1>0\), this contradicts maximality.

**Lemma 7 (witnesses).** Suppose \(r\ge d+2\). For each \(e\in E(H)\) there exists a set \(X\) of exactly \(d-2\) vertices avoiding its endpoints such that \(\mathcal B(H-X-e)\) fails. If both endpoints have degree greater than \(d\) in \(H\), then \(H-X-e\) is bipartite and its coloring puts the ends of \(e\) on the same side.

**Proof.** To witness the necessity of one identity of \(e\), its two ends and that identity must survive while its \(w-1\) other copies fail. By (9) the remaining budget is at most \(d-2\). Let \(X_0\) be the failed vertices and \(Y\) the set of other support pairs lost entirely among surviving vertices. Then \(|X_0|+|Y|\le d-2\). Before removing \(e\) the surviving support \(H-X_0-Y\) has property \(\mathcal B\) by Lemma 6. Removing \(e\) destroys that property. The resulting graph is still connected because an even simple path between the ends of \(e\) avoids \(e\).

In a connected graph lacking \(\mathcal B\), some edge \(ab\) admits no even simple path between its ends. Indeed, if every block were nonbipartite, the chain of blocks from Section 6 would supply both parities for every distinct pair. In a bipartite block, including a bridge, an edge has no even alternative inside the block and a simple path between its ends cannot leave the block and return.

Take such an \(ab\) in \(H-X_0-Y-e\). Cover the pairs of \(Y\) by endpoints outside \(\{a,b\}\), which is possible since \(ab\) survived. Add them to \(X_0\) to obtain \(X\). The graph \(H-X-e\) is a subgraph of the witness graph and still contains \(ab\) with no even alternative. If \(X\) contained an endpoint of \(e\), Lemma 6 applied to \(H-X\) would contradict this. If \(|X|<d-2\), apply the same lemma with the additional failure \(e\). Thus the size and endpoint conditions both hold.

Put \(L=H-X-e\) and \(u=r-d+2\ge4\). The even path between the ends of \(e\) in \(H-X\) implies that \(L\) is connected. Its rank in dimension two is at least \(2u-4\) by Lemma 6, as one row has been removed. A block on \(v\) vertices has rank at most \(2v-3\), including a bridge. A bipartite block other than a bridge has rank at most \(2v-4\). In addition to the three-dimensional space of symmetric-matrix assignments, its rows are annihilated by the assignment \((t_x,0)^{\mathsf T}\) on one side and \((0,1)^{\mathsf T}\) on the other. It is independent of the symmetric family. Each side of a 2-connected bipartite block contains at least two vertices. On two distinct labels of the first side, the first coordinate would force the off-diagonal entry of the symmetric matrix to be one and the second coordinate would force it to be zero.

Let \(b_0\) be the number of blocks and \(b_1\) the number of nonbridge bipartite blocks in \(L\). The block orders minus one sum to \(u-1\) by the incidence tree of Section 6. Subadditivity of rank over the block row sets gives
\[
 2u-4\le\rho_2(L)\le 2u-2-b_0-b_1.
\]
Thus \(L\) has at most two blocks. If there are two, the required bipartite block is a bridge. Its leaf end must be incident to \(e\) because \(H-X\) has property \(\mathcal B\) and hence has no bridge. That endpoint has degree two in \(H-X\) and degree at most \(d\) in \(H\). With both degrees greater than \(d\) only a single bipartite block is possible. The ends of \(e\) have the same color since adding \(e\) gives the nonbipartite graph \(H-X\). \(\square\)

### 7.3. Identifying the support

**Lemma 8 (support).** Suppose \(H\) is a basis in dimension \(d\ge2\) on \(r\ge d+1\) vertices. Assume for each edge \(e\) whose two ends have degree greater than \(d\) that there is a set \(X\) of \(d-2\) vertices avoiding its ends with \(H-X-e\) bipartite. Then \(H\) is isomorphic to \(J_{d,r}\).

**Proof.** For \(r=d+1\) the support is complete, and for \(r=d+2\) it lacks exactly one pair. Suppose \(r\ge d+3\). Every vertex has degree at least \(d\), since deleting it leaves independent rows on \(r-1\) vertices and \(g_d(r)-g_d(r-1)=d\).

We first prove that some vertex has degree exactly \(d\). Suppose all degrees are larger. Every edge \(e=uv\) then has a witness \(X\). By Lemma 6 the ends \(u,v\) have the same color in a bipartition of \(H-X-e\), since otherwise \(H-X\) would remain bipartite. Write the colors as signs \(\sigma_x\) and assign arbitrary signs on \(X\).

Use auxiliary **unsigned** rows at dimension \(d-1\), replacing the minus sign in \(R_{d-1}\) by a plus sign. Let \(c\) be the length-\(d-1\) column of coefficients of \(P(T)=\prod_{z\in X}(T-t_z)\) in increasing powers, and assign the column \(\sigma_xP(t_x)c\) to vertex \(x\). The unsigned row of \(ab\) then evaluates to
\[
 P(t_a)P(t_b)(\sigma_a+\sigma_b).
\]
This vanishes on every edge except \(e\), where its value is nonzero. Each edge has its own such test, proving that all unsigned rows are independent. The assignments \(x_v=Bp_{d-1}(v)\) for skew-symmetric \(B\) annihilate those rows and form a space of dimension \(\binom{d-1}{2}\) by Vandermonde spanning. Therefore
\[
 dr-\binom{d+1}{2}\le(d-1)r-\binom{d-1}{2},
 \qquad r\le2d-1.
\]

Put \(s=r-d\), so \(r\ge2s+1\). The complement \(L=\overline H\) has \(\binom s2\) edges and maximum degree at most \(s-2\). Take a maximum clique \(U\) of \(L\), let \(c_0=|U|\le s-1\) and put \(m=s-c_0>0\). Every nonadjacent pair \(u,v\) in \(L\) has at least \(m\) common neighbors in \(L\). In fact its witness in \(H\) leaves \(s+2\) vertices, of which at most \(c_0\) can have the color opposite \(u,v\), since they form a clique in \(L\). This leaves at least \(s-c_0=m\) other vertices on the side of \(u,v\), each a common neighbor of the pair in \(L\).

Write \(\ell_v=\deg_L(v)\). Each neighbor of \(v\) has at most \(s-3\) neighbors other than \(v\). Counting two-edge walks from \(v\) to its distinct nonneighbors therefore gives
\[
 m(r-1-\ell_v)\le (s-3)\ell_v .
\]
Sum the rearranged inequalities \(m(r-1)\le(s-3+m)\ell_v\) outside \(U\). Since
\[
 \sum_{v\notin U}\ell_v\le s(s-1)-c_0(c_0-1)=m(s+c_0-1),
\]
cancelling \(m\) yields
\[
 (r-c_0)(r-1)\le(2s-3-c_0)(s+c_0-1).
\]
Both factors on the left strictly exceed the corresponding positive factors on the right, by \(s\ge3\), \(r\ge2s+1\) and \(c_0\le s-1\). This contradiction proves existence of a vertex \(z\) of degree \(d\).

Delete \(z\). The remaining rows are independent and number \(g_d(r-1)\), so \(H'=H-z\) is again a basis. An edge whose ends still have degree greater than \(d\) already had this property in \(H\). Its witness \(X\) cannot contain \(z\). Otherwise in \(H'\) the failures \(X\setminus\{z\}\) and \(e\) together cost \(d-2\), contradicting Lemma 6 because the result is bipartite. When \(d=2\) the set \(X\) is empty to begin with. Hence the bipartition restricts to a witness in \(H'\).

By induction \(H'=J_{d,r-1}\) with clique \(C\) and independent set \(I\), where \(|I|\ge2\). If \(z\) sees \(y\in I\), then \(y\) has degree \(d+1\) in \(H\). Every \(a\in C\) has degree at least \(r-2>d\). Consider the witness for \(ay\). At least two clique vertices survive. If at least three survive, any three form a triangle avoiding \(ay\). If exactly two survive, every deleted vertex lies in \(C\), so a vertex of \(I\setminus\{y\}\) completes a triangle with the two survivors, again avoiding \(ay\). Both conclusions contradict bipartiteness. Thus \(z\) sees only \(C\), and its degree forces it to see all of \(C\). This proves the lemma. \(\square\)

Lemmas 7 and 8 identify the support of every irredundant graph of size \(M\). Its multiplicities are fixed by (8). The converse follows from Section 2. The remaining task is to determine which larger inputs admit such a graph as a minimum certificate.

## 8. Extremal inputs and minimum certificates

**The join.** Suppose the support is \(J_{d,r}\) for a maximizing \(d\), with at least \(w=w_d\) copies of every support edge. The pair tests of Section 2 force at least \(w\) identities on each such pair. Theorem 1 supplies the matching upper bound \(M\), so every optimum retains exactly \(w\) per pair. Permuting identities within a pair preserves (1) under the corresponding permutation of all failure records. Thus every such choice works, giving the product in Theorem 2.

**The only possible additional pair.** Conversely suppose \(\tau(G)=M\) and let \(S\) be any minimum certificate. Its support is \(H=J_{d,r}\) with weight \(w=w_d\) for a maximizing \(d\). If there is an additional support pair \(xy\) in \(G\), then \(x,y\in I\), so (9) holds. Choose a clique edge \(e=uv\). Replace one identity of \(e\) in \(S\) with one identity of \(xy\) in \(G\), obtaining \(S'\) of the same size.

The auxiliary simple graph \(H'=H-e+xy\) is a basis in dimension \(d\). On \(C\cup\{x,y\}\) it is a complete graph on \(d+2\) vertices missing just \(uv\), hence another \(J_{d,d+2}\). Each remaining vertex adds \(d\) independent rows in its own coordinates, giving \(g_d(r)\) independent rows altogether.

For a fixed failure record the surviving support of \(S'\) contains that of \(S\) unless \(u,v\) and the removed identity survive and all the other \(w-1\) identities of \(e\) fail. To handle the exceptional records, fix one representative per pair of \(H'\) in \(S'\) before applying any failures. They exclude \(e\), even when \(S'\) still contains copies of \(e\). By (9), at most \(d-2\) further failures can affect the vertices or these representatives, including the new identity of \(xy\). Each failed representative costs one simple edge failure in \(H'\). Lemma 6 therefore gives both parities for every distinct surviving pair. In the other records inclusion between the surviving supports of \(S\) and \(G\) suffices. Thus \(S'\) is also a minimum certificate.

If \(w\ge2\), the multiplicities in \(S'\) are unequal, contrary to Section 5. If \(w=1\), the support of \(S'\) has \(g_d(r)\) edges and must be a join \(J_{j,r}\) by the irredundant classification. Since \(g_j(r)\) strictly increases up to \(r-1\), this forces \(j=d\). For \(|I|\ge3\) the exchange leaves exactly \(d-2\) universal vertices. The two formerly universal ends of \(e\) have lost their adjacency, and \(x,y\) still miss another vertex of \(I\). This contradicts the \(d\) universal vertices of \(J_{d,r}\). The only remaining case is \(|I|=2\) and \(w=1\), where the extra pair completes \(K_r\).

**Attainment in the exception.** Here \(f=d-2=r-4\). In an input of complete support delete all but any four vertices. The certificate must have both parities for every distinct pair on them, requiring at least five support edges. A connected simple graph on four vertices with at most four edges either has a bridge or is a four-cycle. Neither has the required property. Any two missing pairs would fit in some four-set, so at least \(\binom r2-1=g_d(r)=M\) identities are necessary. Conversely, choosing one identity on every pair except any one yields a basis \(J_{d,d+2}\), which works by Lemma 6 since \(f=d-2\). This proves the sum formula in Theorem 2.

For a join input the pair tests fix the support and multiplicity of every minimum certificate. In the exception the four-set tests fix its support size and force all retained multiplicities to be one. The strict increase of \(g_j(r)\) through \(r-1\) fixes the dimension in either case. This completes the proof of Theorem 2. \(\square\)

### Boundary cases

Orders zero, one and two were treated in Section 2. At \(r=3\) the sole index in Theorem 2 is \(d=2\), the extremal support is \(K_3\) and \(M=3w_2\). At \(r=4\) the term \(5w_2\) comes from \(K_4\) minus an edge. The term \(6w_3\) from \(K_4\) is available exactly when \(f\ge1\). For \(f=0\) every complete support on four vertices is extremal by the exception in Theorem 2. In the simple case it has six minimum certificates. For \(f\ge1\) an extremal complete support on four vertices must satisfy the first case of Theorem 2. Indeed \(w_2=1\) would force \(\mu=1\), in which case \(6w_3>5w_2\). As a check on ties, at \(r=4,\ f=5,\ \mu=\infty\) the terms are \(5\cdot6=6\cdot5=30\). The two extremal supports then require respectively six and five retained identities per support edge.

For prescribed component orders apply Theorem 2 and the small cases separately by the additivity in Section 5. With only the total order prescribed, every extremal input of order at least two is connected.

**Simple inputs and vertex failures alone.** When \(\mu=1\), every available \(w_d\) equals one. For \(r\ge3\), the strict increase of \(g_d(r)\) through \(r-1\) gives the unique maximizing dimension in Section 1 and the condition \(r=f+4\) for the additional complete input. Under vertex failures alone the optimum cannot exceed the mixed optimum. All lower tests for these simple inputs use vertex failures alone, so the list of extremal inputs stays the same. In a join the tests force every edge. In the complete exception the four-set tests force all but at most one edge, and every one-edge omission works already for mixed failures. Thus the minimum certificates of these extremal simple inputs are unchanged. The argument makes no such reduction for parallel copies.

### Which dimensions tie?

For \(r\ge3\), use the range \(2\le d\le k\) of Theorem 2. There is either one maximizing index or a tie between two consecutive indices. For \(2\le d<k\), write \(s=r-d-1\) and \(T=\binom{d+1}{2}\). The indices \(d,d+1\) tie for the maximum precisely when
\[
 s\mid T,\qquad f=2d-2+T/s,\qquad \mu\ge d+1+T/s.
\]

Indeed, the ratios
\[
 \frac{M_{d+1}}{M_d}
 =\frac{w_{d+1}}{w_d}\left(1+\frac{r-d-1}{g_d(r)}\right)
\]
strictly decrease along the range where they are defined. The weight ratio is initially one if the cap binds twice, and thereafter has the form \(1-1/w_d\) with the denominator decreasing. The second factor strictly decreases. Equality of consecutive terms requires a drop of one in weight and then reads
\[
 (w_d-1)s=g_d(r)=ds+T.
\]
At a drop we have \(w_d=f+3-d\le\mu\), giving the three conditions. Conversely those conditions give precisely this drop and equality. Strict decrease of the ratios makes such an equality global. The term \(d=r\) in (2), when available, represents the same complete support as \(d=r-1\) and has been excluded from the comparison.

The exceptional complete input in Theorem 2 occurs exactly when \(f=0,r=4\) with any allowed cap, or when \(\mu=1,r=f+4\). These parameter descriptions overlap at \((f,r,\mu)=(0,4,1)\) and describe the same case there. In fact \(r=d+2,w_d=1\) at a maximizing index forces \(f=d-2\) by (9). If \(d\ge3\) and \(\mu\ge2\), then
\[
 M_{d-1}=2\bigl(g_d(r)-2\bigr)>g_d(r)=M_d
\]
because \(g_d(d+2)\ge9\). This leaves \(d=2\) or \(\mu=1\), and in both cases \(d=f+2\) is maximizing under the stated conditions. In this exception \(k=r-2\), so the complete support cannot also occur as a join input in the first case of the theorem.


## Formal statements and boundary checks

The two comparison targets in the accompanying Lean files concern (2) for all finite inputs. Each quantifies over two types, one for vertices and one for edge identities, and two maps giving the endpoints. An exhaustive list without repetitions witnesses each cardinality condition. An edge can be used in either direction. No adjacency table or auxiliary ordering is assumed.

For fixed \(r,f,\mu,k\), the capped statement says that every input of order \(r\) with the indicated cap has a certificate of length at most \(k\) if and only if the maximum in (2) is at most \(k\). The uncapped statement omits the pair bound and uses weight \(f+3-d\). In both statements the retained list of distinct identities is chosen before the failure lists and endpoint queries. At an individual input the minimum can be smaller. For example, a graph with no nonloop edges always has a certificate of size zero.

The formal cap includes \(\mu=0\) as an additional case. All edges are then loops and the answer for every surviving pair is unchanged by deleting all identities. There is no connected example of order at least two at this cap. The positive-cap hypothesis in the connected and structural assertions remains essential.

At \(r=6,f=2\), the three support sizes for \(d=2,3,4\) are \(9,12,14\). The sharp budgets for cap one, cap two and no cap are respectively \(14,24,27\). At \(r=6,f=3,\mu=4\), the four weighted sizes are \(36,36,28,15\). Distinct support dimensions can therefore realize the same worst-case size.

The type comparison checks the two uniform size equivalences. The path recovery routine, the analysis of its running time and the characterization and enumeration of all equality cases are argued in the text.

## References

1. Gil Kalai. [Hyperconnectivity of graphs](https://link.springer.com/article/10.1007/BF02582930). *Graphs and Combinatorics* **1** (1985), 65–79.
2. Luis Crespo Ruiz and Francisco Santos. [Bar-and-joint rigidity on the moment curve coincides with cofactor rigidity on a conic](https://escholarship.org/content/qt7n514431/qt7n514431_noSplash_b6eed3ec5708c28d18d4282289f8a9bb.pdf#page=3). *Combinatorial Theory* **3**(1) (2023), article 15. See p. 3, Definition 1.3, pp. 5–6, Lemma 2.3, Definition 2.4 and Theorem 2.5, and [pp. 9–10, Lemma 4.7 and Corollary 4.9](https://escholarship.org/content/qt7n514431/qt7n514431_noSplash_b6eed3ec5708c28d18d4282289f8a9bb.pdf#page=9).
3. Dániel Garamvölgyi, Bill Jackson, Tibor Jordán and Soma Villányi. [Sufficient conditions for bipartite rigidity, symmetric completability and hyperconnectivity of graphs](https://arxiv.org/pdf/2511.00298v2#page=2). arXiv:2511.00298v2 (2026), pp. 2–3, Lemma 1.1.
4. Gil Kalai. [Algebraic shifting](https://math.huji.ac.il/~kalai/japan.pdf#page=14). See pp. 14–16, Theorems 2.1(2) and 2.2(7), and §§2.7–2.8.
5. Guterman and Nevo. [Matroids arising from algebraic shifting](https://arxiv.org/pdf/2512.03294v1#page=3). arXiv:2512.03294v1 (2025), pp. 3–5, §2.2, Theorem 2.1(5,7) and Remark 3.2.
6. Luis Crespo Ruiz. [Realizations of multiassociahedra via bipartite rigidity](https://arxiv.org/pdf/2303.15776v2#page=11). arXiv:2303.15776v2 (2023), p. 11, Lemma 3.5.
7. Brakensiek, Dhar, Gao, Gopi and Larson. [arXiv:2405.00778v2](https://arxiv.org/pdf/2405.00778v2#page=8) (2026), p. 3, Theorem 1.1(2), p. 6, Definition 2.2, and the proof on p. 8.
8. Viktória E. Kaszanitzky and Csaba Király. [On minimally highly vertex-redundantly rigid graphs](https://egres.elte.hu/tr/egres-14-08.pdf#page=13). EGRES TR-2014-08, pp. 12–13, Lemma 8.4 and Figure 4. For the rigidity bounds see also [p. 6, Lemma 5.1 and Theorem 5.2](https://egres.elte.hu/tr/egres-14-08.pdf#page=7).
9. Gregory B. Sorkin, Angelika Steger and Rico Zenklusen. [A tight bound on the collection of edges in MSTs of induced subgraphs](https://arxiv.org/pdf/0705.2439v1#page=2). arXiv:0705.2439v1 (2007), pp. 2–4, Theorem 1, Definition 4 and Theorems 5–6.
10. Csaba Király. [On the size of highly redundantly rigid graphs](https://cs.bme.hu/jh2023/kotet23.pdf#page=270). 2023, §4, p. 270, Lemma 16 and Theorem 17.
11. Tibor Jordán. [Connectivity-critical edges in rigidity matroids](https://arxiv.org/pdf/2612.18588v1#page=5). arXiv:2612.18588v1 (2026), §4, pp. 5–6, equation (8) and the [proof of Theorem 4.3](https://arxiv.org/pdf/2612.18588v1#page=6).
12. Alex R. Berg and Tibor Jordán. [Sparse certificates and removable cycles in \(\ell\)-mixed \(p\)-connected graphs](https://egres.elte.hu/tr/egres-04-04.pdf#page=2). EGRES TR-2004-04, pp. 1–3, Lemma 1.2 and Theorem 1.4.
13. Yasushi Kawase, Yusuke Kobayashi and Yutaro Yamaguchi. [Finding a Path with Two Labels Forbidden in Group-Labeled Graphs](https://arxiv.org/pdf/1807.00109v2#page=8). arXiv:1807.00109v2, pp. 8–10, Lemmas 4, 6–7 and Proposition 8.
14. Andrea S. LaPaugh and Christos H. Papadimitriou. [The even-path problem for graphs and digraphs](https://collaborate.princeton.edu/en/publications/the-evenpath-problem-for-graphs-and-digraphs/). *Networks* **14** (1984), 507–513.
15. William Lochet, Daniel Lokshtanov, Pranabendu Misra, Saket Saurabh, Roohani Sharma and Meirav Zehavi. [Fault Tolerant Subgraphs with Applications in Kernelization](https://doi.org/10.4230/LIPIcs.ITCS.2020.47). *ITCS 2020*, LIPIcs **151**, article 47.
