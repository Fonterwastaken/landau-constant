# Convex common-prefix mixtures (R21 pilot)

For a fixed sector j, the prefix proof supplies valid affine-interpolated
radial minorants H_s for each admissible common stopping stage s.
For every parameter x, R_theta(x)>=H_s(x) simultaneously for all s.
For any nonnegative weights q_s summing to one and independent of x,
R_theta(x)>=sum_s q_s H_s(x). This bound is affine in the interpolation
weights of the box and therefore valid by the same corner projection
argument. Each sector may choose its own q. Choosing a different stage
at each corner without this argument is not justified.

Fix a common forward normal in each sector. Optimize the q's and eight
moving disk centers simultaneously by sparse LP maximizing common
clearance, with four outward trig-rectangle support constraints per
corner. Pareto dominated stage vectors are discarded only in the
proposal LP. Round weights to nonnegative integers summing to 10^7,
centers to integer multiples of 10^-7, and use exact integer floor
on the mixed radial lower bounds. The choice of normal can be
updated from the resulting envelope. Float LP never accepts a bound.
Replay each used common prefix through R14's signed scalar radial
kernel and compare the mixed clearance exactly. One-hot choices are
the existing discrete stopping certificates and are retained if the
LP fails to improve. Pilot on one old weakest terminal per six
weakest R20 roots. No implication for global L unless composed with a
complete certified cover. Novelty relative to the literature unverified.
