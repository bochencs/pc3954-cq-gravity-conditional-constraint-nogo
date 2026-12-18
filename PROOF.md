# A momentum-constraint obstruction for classical geometry coupled to Maxwell matter

## Result and scope

Consider four-dimensional canonical theories with a classical metric and a quantum Maxwell field. We prove a no-go theorem for **conditional first-moment constraints**. For these constraints, at almost every classical datum the gravitational constraint plus the conditional quantum expectation of the matter constraint must vanish. The admissible initial states include mixtures satisfying this rule, even when the individual matter vectors in the mixture carry nonzero total momentum. The evolution acts linearly and positively on the kinematic state space.

The obstruction concerns a local-in-time regularity class specified below. It includes continuous diffusions with finite local second moments, regular drift and finite rates of quantum momentum variance, with no restriction to spatially local noise or to noise in the gravitational momentum alone. It does not require a Markov composition law. The main theorem uses Einstein recovery at the level of initial mean drifts. A separate corollary treats recovery at fixed times under uniform rate bounds.

**Theorem.** Under the kinematics and admissibility in §§1–2 and the short-time conditions in §3, propagation of the conditional momentum constraints is incompatible with the Einstein–Maxwell classical limit in §4. This holds already for unit lapse and zero shift. In particular there is no completely positive, trace-preserving evolution of this class propagating all four constraints and giving foliation-independent Einstein recovery.

The proof compares two ways to correlate a small, signed photon momentum with a macroscopic, oriented electric field. At translation-symmetric data the gravitational part of the translation constraint has zero first variation. Positivity controls the effect of transitions out of a sharp quantum momentum. These two facts force a degeneracy of the gravitational drift without using any specific equation for its dependence on matter.

## 1. Canonical kinematics and physical states

Take a unit coordinate torus \(\Sigma=(\mathbb R/\mathbb Z)^3\) and units \(16\pi G=1\). Use a spatial metric \(h\), conjugate contravariant momentum density \(\pi^{ab}\), and \(z=(h,\pi)\). Write \(d=\det h\) and \(\tau=h_{ab}\pi^{ab}\). Our conventions for the gravitational Hamiltonian density and smeared spatial generator are
\[
 H_g=\frac{\pi^{ab}\pi^{cd}h_{ac}h_{bd}-\tau^2/2}{\sqrt d}
       -\sqrt d\,R(h),\qquad
 D_g[X]=\int_\Sigma \pi^{ab}(\mathcal L_X h)_{ab}\,d^3x.
\]
Indeed integration by parts gives the momentum density \(-2h_{ia}\nabla_b\pi^{ab}\). The Maxwell canonical pair is \((A_a,\Pi^a)\) with \(F_{ab}=\partial_a A_b-\partial_b A_a\) and Gauss law \(\partial_a\Pi^a=0\). The classical matter contributions are
\[
 H_m=\frac{h_{ab}\Pi^a\Pi^b}{2\sqrt d}
       +\frac{\sqrt d}{4}h^{ac}h^{bd}F_{ab}F_{cd},\qquad
 D_m[X]=\int_\Sigma X^i \Pi^a F_{ia}\,d^3x.
\]
The latter agrees on Gauss data with \(\int\Pi^a(\mathcal L_X A)_a\) since the difference integrates a gradient against \(\Pi\). In particular the matter translation generator in direction 3 is metric independent. We use the corresponding quantum translation generator \(P\) in the canonical matter representation, with
\[
 D_g[\partial_3]=G(z)=\int_\Sigma \pi^{ab}\partial_3 h_{ab}\,d^3x,
 \qquad
 P=\widehat{\int_\Sigma\Pi^a\partial_3 A_a\,d^3x}.
 \tag{1}
\]
Equation (1) fixes the spatial generator used by the class, including on nearby inhomogeneous configurations. Only its spectral projections and moments are needed on outputs.

A state is a positive trace-class operator-valued measure \(\rho(dz)\) of total trace one. Sharp classical data are allowed. Write \(\mu=\operatorname{tr}\rho\), with conditional density operators \(\rho_z\) of trace one. The physical initial data include those of §2 satisfying
\[
 \int f(z)\bigg(\int_\Sigma N H_g\,d^3x+
                 \operatorname{tr}(\rho_z\widehat H_m[N])\bigg)\,d\mu(z)=0,
 \quad
 \int f(z)\big(D_g[X]+\operatorname{tr}(\rho_z\widehat D_m[X])\big)\,d\mu(z)=0
 \tag{2}
\]
for all smooth lapse and shift smearings \(N,X\) and bounded measurable classical tests \(f\). Here \(\widehat H_m[N]\) denotes the smeared matter Hamiltonian. The integrals can be understood through quadratic-form expectations. Smooth bounded tests alone suffice in the propagation argument. Equation (2) imposes a conditional expectation on the **entire density operator** at a given geometry. It does not require the state to be supported on a joint kernel of matter operators. It also differs from imposing only (2) with \(f=1\).

We require a common kinematic linear trace-preserving positive evolution from the initial slice, in particular on the four separate kinematic inputs below. This follows for a completely positive trace-preserving kinematic channel by taking a one-dimensional spectator. Only the balanced mixtures will be used as physical inputs to constraint propagation or to the classical limit. Channels defined exclusively on a smaller cone of physical inputs without such a regular positive extension are outside the theorem.

## 2. Four preparations and the initial constraints

We specify the matter kinematics on the initial flat torus explicitly. Use source-free compact \(U(1)\) Maxwell theory in the trivial magnetic sector, with periodic zero-mode angles of period \(2\pi\), transverse free radiation modes, and translation-invariant subtraction of the radiation vacuum energy. We allow a common residual homogeneous vacuum energy density \(v_M\) tending to zero, including \(v_M=0\), and zero vacuum momentum. The initial expectation values used here can equally be defined by a symmetric Fourier cutoff and subtraction of vacuum expectations before removing the cutoff. For the vectors below the subtracted one-point functions stabilize as soon as the two excited real modes are retained. We do not assume that an arbitrary renormalization prescription or choice of admissible curved-spacetime states has these data.

Fix \(E>0\). For positive integers \(M\) let
\[
 J=\lfloor\sqrt M\rfloor,\qquad
 \hbar=\sqrt{\frac{2E}{M^2+J(J+1)}},\qquad k=2\pi,\qquad p=k\hbar.
 \tag{3}
\]
Throughout a short-time calculation \(M\) is fixed. The indices \(i=1,2\) specify the major electric axis and \(s=+1,-1\) the sign of the translation momentum.

**Electric packet.** The spatially constant part \(\theta\) of the potential is defined modulo \(2\pi\mathbb Z^3\) by large gauge transformations. The zero mode of \(\Pi\) is conjugate to \(\theta\) because the coordinate volume is one. On the normalized Haar measure of the angle torus, the Fourier vectors \(e^{i n\cdot\theta}\) have electric eigenvalues \(\hbar n\). Use the normalized vector
\[
 u_i(\theta)=(2J+1)^{-3/2}\!
     \sum_{r\in\{-J,\ldots,J\}^3}
      \exp\!\big(\mathrm i(M e_i+r)\cdot\theta\big).
\]
Its mean electric energy is \(\hbar^2(M^2+J(J+1))/2=E\), since the mean square of each centered integer component is \(J(J+1)/3\). It is invariant under spatial translations. This packet avoids any need to discard the global holonomies in taking the classical limit.

**Radiation.** In polarization \(e_1\) use the orthonormal real modes \(\sqrt2\cos(kx^3)\) and \(\sqrt2\sin(kx^3)\), with coordinates \(q_c,q_s\) and momenta \(p_c,p_s\). Their Hamiltonian and direction-3 generator before vacuum subtraction are
\[
 \tfrac12(p_c^2+p_s^2+k^2 q_c^2+k^2 q_s^2),
 \qquad k(q_s p_c-q_c p_s).
\]
These formulas follow by inserting the two modes in the canonical densities. In the Schrödinger representation \(p_a=-\mathrm i\hbar\partial_{q_a}\), take the normalized vector proportional to
\[
 (q_c-\mathrm i s q_s)\exp[-k(q_c^2+q_s^2)/(2\hbar)].
\]
The rotational derivative annihilates the Gaussian and acts on its linear prefactor with signed momentum \(sp\). Applying the oscillator Hamiltonian gives \(2\hbar k\), an excess \(p\) over the two-mode vacuum. All other transverse modes are in their translation-invariant vacuum. The direction-1 and direction-2 momenta vanish. The zero mode contributes no integrated momentum because the integral of each spatial derivative is zero.

Denote the tensor product by \(\psi_{s,i}\). Its density operator is translation invariant, since translations act on the vector by a phase. Its matter energy and momentum expectations as spatial distributions are constant, equal to the integrated values \(E+p+v_M\) and \(sp\,e_3\). Indeed, averaging any test over spatial translations replaces it by its integral. This reasoning also follows directly at each Fourier cutoff, where the zero and radiation modes are orthogonal, the other vacuum terms cancel and the chosen mode pair is closed under translations. All fields satisfy Gauss law by construction.

**Common geometry.** For all sufficiently large \(M\) choose
\[
 z_M=(I,\pi_M),\qquad
 \pi_M=\sigma_M\operatorname{diag}(1,2,3),\qquad
 \sigma_M=\tfrac12\sqrt{E+p+v_M}.
 \tag{4}
\]
The gravitational momentum constraint density vanishes. The scalar curvature is zero and
\(H_g=(14-36/2)\sigma_M^2=-(E+p+v_M)\).
Write \(\nu_{s,i}=\delta_{z_M}|\psi_{s,i}\rangle\langle\psi_{s,i}|\). All four states
\[
 \eta_{ij}=\tfrac12(\nu_{+,i}+\nu_{-,j}),\qquad i,j\in\{1,2\},
 \tag{5}
\]
obey every initial constraint in (2) for arbitrary spatial smearings. The positive and negative momentum densities cancel pointwise in expectation. The theorem requires the admissibility of (5) including the two crossed mixtures. The individual \(\nu_{s,i}\) do violate the momentum constraint. No constraint is imposed on their separate evolutions.

## 3. Regularity and propagation

Fix unit lapse and zero shift. For an output at time \(t>0\) from \(\nu_{s,i}\) denote expectation by \(\mathbb E_{s,i}\). Geometry and the spectral measure of \(P\) can be treated jointly as classical random variables for this calculation. In fact the joint law on a rectangle \(B\times A\) is \(\operatorname{tr}[\rho_t(B)\mathbf 1_A(P)]\), positive by positivity of the output and normalized by trace preservation. No measurement intervention is made.

Use the gravitational functional
\[
 S(z)=\int_\Sigma(\pi^{11}-\pi^{22})\,d^3x.
\]
For \(\epsilon>0\) take a smooth function \(\chi\) supported in \((-1,1)\), bounded in absolute value by one and equal to one near zero. Put
\[
 f_\epsilon(z)=(S(z)-S(z_M))\chi\big((S(z)-S(z_M))/\epsilon\big).
 \tag{6}
\]
Thus \(|f_\epsilon|\le\epsilon\) and the test is linear in the displacement near the initial point.

The short-time hypotheses are as follows.

1. For each of the four kinematic inputs, for some finite \(C_{s,i,M}\) independent of \(\epsilon\), at all sufficiently small \(t>0\),
   \[
       \mathbb E_{s,i}|G|+\mathbb E_{s,i}|P-sp|\le C_{s,i,M} t .
       \tag{7}
   \]
2. For the physical \(\eta_{ii}\) the local mean drifts exist and are independent of sufficiently small fixed \(\epsilon\),
   \[
      m_i(t,\epsilon)=
       \frac{\mathbb E_{+,i}f_\epsilon+\mathbb E_{-,i}f_\epsilon}{2t}
         \longrightarrow a_{i,M}\quad(t\downarrow0).
       \tag{8}
   \]

One can index (8) by all positive cutoffs by replacing \(f_\epsilon\) with \(f_{\min(\epsilon,\epsilon_0/2)}\), where (8) holds below \(\epsilon_0\). This preserves the bound by \(\epsilon\).

Here are sufficient conditions showing the extent of this class. Periodicity and the constancy of \(\pi_M\) give exactly
\[
 G=\int_\Sigma (\pi-\pi_M)^{ab}\partial_3(h-I)_{ab}\,d^3x,
 \quad
 |G|\le\tfrac12\big(\|\pi-\pi_M\|_2^2+\|\partial_3(h-I)\|_2^2\big).
 \tag{9}
\]
Consequently finite second-moment rates for these two increments suffice even if the output has no spatial symmetry. On the photon representation the direction-3 generator has spectrum in \(p\mathbb Z\). At a fixed \(M\), \(|P-sp|\le(P-sp)^2/p\) spectrally. A finite initial rate for the second moment of the momentum change therefore suffices for the other half of (7). Direct finiteness of the first absolute moment rate suffices without this spectral argument.

For example, if the classical displacements in (9) are sums of drift integrals with bounded second moments of the integrands and stochastic integrals with bounded mean squared Hilbert–Schmidt coefficients, their mean squares are \(O(t^2)+O(t)\) by Cauchy–Schwarz and the stochastic integral isometry. If \(S\) has Itô drift and variance rate with means converging to finite initial values and uniformly integrable absolute values near zero, the drift in (8) is the initial mean drift of \(S\). Indeed the two derivatives of the scalar function in (6) evaluated at the displacement approach 1 and 0 respectively in probability by continuity, and are bounded for each fixed cutoff. The Itô formula and uniform integrability then give (8). These are sufficient examples, not necessary conditions. Neither the rates nor the time neighborhoods must be uniform in \(M\).

**Rigidity lemma.** Under (7)–(8), propagation of (2) for the two crossed mixtures forces \(a_{1,M}=a_{2,M}\) at each such \(M\).

*Proof.* Set
\[
 b_{s,i}=t^{-1}\mathbb E_{s,i}\big[f_\epsilon(G+P-sp)\big],
 \qquad r_1=b_{+,1}+b_{-,2},\quad r_2=b_{+,2}+b_{-,1}.
\]
Positivity and (7) imply \(|b_{s,i}|\le \epsilon C_{s,i,M}\). Apply (2) at the output with \(X=\partial_3\) and test (6). By linearity of the evolution on (5), multiplication by \(2/t\) for \(\eta_{12}\) and \(\eta_{21}\) gives
\[
 0=\tfrac pt(\mathbb E_{+,1} f_\epsilon-\mathbb E_{-,2} f_\epsilon)+r_1,
 \qquad
 0=\tfrac pt(\mathbb E_{+,2} f_\epsilon-\mathbb E_{-,1} f_\epsilon)+r_2.
\]
Subtracting yields \(2p(m_1-m_2)+r_1-r_2=0\), hence
\[
 2p |m_1-m_2|\le \epsilon\sum_{s,i}C_{s,i,M}.
\]
First take \(t\downarrow0\) at fixed cutoff and fixed \(M\), then send \(\epsilon\downarrow0\). Since \(p>0\), the drifts coincide. No ratio was estimated uniformly as \(\hbar\) tends to zero. \(\square\)

## 4. The classical response

The classical-limit hypothesis is recovery of the Einstein–Maxwell initial mean drift for the two physical families \(\eta_{ii}\), in the indicated canonical gauge, as \(M\) grows. Equivalently one may require initial generator convergence on localized linear gravitational tests on semiclassically concentrating data including these families. This is a first-moment version of classical correspondence. Convergence of fixed positive-time distributions alone would not justify an exchange of the classical limit and a time derivative, and we make no such exchange.

We verify the concentrating data. The electric zero mode has spectral support within \(\sqrt3\hbar J\) of \(\hbar M e_i\), so it approaches \(\sqrt{2E}\,e_i\). Each angle has density relative to normalized angular measure
\[
 \frac{1}{2J+1}\left|\sum_{r=-J}^J e^{\mathrm i r\theta}\right|^2.
\]
Outside a fixed neighborhood of zero this is bounded by \(1/((2J+1)\sin^2(\theta/2))\) by the geometric sum, so each angle concentrates at zero. The radiation fields vanish in the limit on every fixed smooth linear smearing. To see this, a normalized real oscillator of frequency \(\omega\) has vacuum coordinate and momentum variances \(\hbar/(2\omega)\) and \(\hbar\omega/2\) from its Gaussian. The excited pair has zero first moments and second moments of order \(\hbar\) by rescaling its displayed wave function. The remaining independent vacuum variances sum to \(O(\hbar)\) because the Fourier coefficients of smooth smearings decrease faster than any power by repeated integration by parts. The same argument allows spatial derivatives. In particular these bounds imply convergence of finite products of the corresponding bounded Weyl observables to their classical values. For each linear field \(B\) centered at \(b\), the squared state norm of \(e^{\mathrm i B}-e^{\mathrm i b}\) is bounded by the second moment of \(B-b\). For angular characters use concentration directly. Telescope products from the right, using unitarity. This test avoids any assertion of a joint sharp quantum probability distribution for conjugate fields.

Thus both signs in \(\eta_{ii}\) have the same classical data,
\[
 h=I,\qquad \pi=\sigma\operatorname{diag}(1,2,3),\quad
 \sigma=\sqrt E/2,\qquad \Pi=\sqrt{2E}\,e_i,\qquad F=0.
 \tag{10}
\]
Here \(F=0\) refers to the spatial field strength. These data satisfy the classical gravitational and Maxwell constraints exactly by the calculation in §2. They are ordinary homogeneous initial conditions. The homogeneous Hamiltonian equations at unit lapse and zero shift are smooth ordinary differential equations while \(h\) is positive definite. Spatial derivative terms vanish on these data and throughout homogeneous evolution. The spatially constant electric momentum is conserved, the spatial field strength remains zero and the total homogeneous Hamiltonian, initially zero, is conserved by Hamilton's equations. Thus these tests concern actual local Einstein–Maxwell developments.

At (10), Hamilton's equation gives \(\dot S\) as the negative derivative of the total unit-lapse Hamiltonian under \(h\mapsto h+uB\) at \(u=0\), holding canonical momenta fixed, with \(B=\operatorname{diag}(1,-1,0)\). The metric stays constant in space along this variation, so its scalar curvature is zero. The determinant derivative is zero. The variation of the gravitational numerator is
\[
 2\sigma^2(1-4)-6\sigma^2(1-2)=0.
\]
The matter variation is \(E B_{ii}\) by the first term of \(H_m\). Consequently
\[
 \dot S\big|_{i=1}=-E,\qquad \dot S\big|_{i=2}=+E.
 \tag{11}
\]
The two axes have distinct eigenvalues of the initial mixed tensor \(\pi^{ac}h_{cb}/\sqrt d\). No isometry preserving both initial gravitational tensors exchanges them. The choice of sign of a torus translation plays no role in (11).

The equality in the rigidity lemma is inconsistent with \(a_{1,M}\to-E\) and \(a_{2,M}\to E\). Indeed at every tested \(M\), at least one of the two absolute drift errors is at least \(E\). This proves the theorem. \(\square\)

## 5. A fixed-time alternative

**Corollary.** Drop (8) and the drift correspondence requirement. Suppose instead that (7) holds on a common interval \(0<t<T\), with \(\sum_{s,i} C_{s,i,M}\le Cp\) for a constant \(C\) independent of \(M\). Then even convergence in law of \(S\) at each fixed short positive time to its value in the respective classical development is impossible.

*Proof.* Write \(\mu_{ii,t}\) for the classical output law from \(\eta_{ii}\). The same subtraction with any bounded smooth test \(f\) with \(|f|\le1\), without dividing by \(t\), gives
\[
  2p\left|\int f\,d\mu_{11,t}-\int f\,d\mu_{22,t}\right|
   \le t\sum_{s,i} C_{s,i,M}\le Cpt.
\]
By (11) the two deterministic values of \(S\) differ at all sufficiently small positive times. Fix such a time with \(t<T\) and \(Ct<2\). Choose a smooth function of \(S\) taking values in \([0,1]\), equal to 1 at the first classical value and 0 at the second. Convergence in law would give a limiting expectation difference of 1, contradicting the bound \(Ct/2\). \(\square\)

The uniform rate hypothesis in this corollary is additional. The main drift theorem does not use it.

## 6. Interpretation and limits

Two simple channels separate the local tests. The identity channel satisfies propagation and the moment hypotheses but has zero shear drift. Conversely, one can realize both required shear drifts under the regularity hypotheses alone. For large \(M\) the two electric cubes are disjoint since \(M>2J\). Define a bounded quantum observable \(Z\) equal to \(-1\) on the first cube, \(+1\) on the second and zero elsewhere, acting trivially on radiation. On the inputs at \(z_M\), use the instrument with Kraus density
\[
 K_t(y)=(2\pi t)^{-1/4}\exp[-(y-EtZ)^2/(4t)]
\]
and shift the classical momentum by \(yB/2\), leaving \(h\) unchanged. This defines a positive evolution even with any spectator, and \(\int K_t(y)^\dagger K_t(y)\,dy=I\) by the scalar Gaussian integral on each spectral subspace. The displacement of \(S\) is \(y\). Each preparation has unchanged \(P\) and \(G=0\), while \(y\) has variance \(t\) and mean \(-Et\) or \(Et\) according to its axis. For fixed cutoff, the omitted Gaussian tail contributes \(o(t)\) to the mean, giving the two required drifts. But the two Gaussian laws differ at every \(t>0\), so the signed conditional momentum measure of a crossed input is nonzero. This example only illustrates the local tests. It makes no claim of Einstein recovery beyond the two shear responses.

The contradiction uses one smeared momentum constraint on outputs and **all** Hamiltonian and momentum constraints on the initial mixtures. Changing the lapse algebra, adding nonlocal correlations or changing decoherence rates cannot restore propagation for this class while retaining the stated regularity. The argument also applies if the output translation constraint includes a correction whose absolute first moment on each kinematic preparation is \(O(t)\) in (7), provided the same initial mixtures remain physical. Its contribution is absorbed into the same cutoff estimate.

This is a class-specific obstruction. It leaves open constraints that change the admissible mixtures, constraints tested only after averaging over geometry, formulations with different spatial generators, singular momentum transitions, jumps violating drift locality, or theories with only a weaker classical limit. No implication from mere covariance to the conditional constraint (2) is used.
