// STYLING PREAMBLE

#set page("a4", numbering: "1", number-align: top + right)
#set text(size: 12pt)
#set par(justify: true)
#show title: set align(center)
#show title: set text(size: 48pt)

// I really hate how this is not the default
#set math.mat(delim: "[")

#let ink = black
#let lightgray = rgb("#F2F2F2")
#let midgray = rgb("#888888")

// IMPORTS
#import "../assets.typ": notes, definition, theorem, algorithm, example, note, section-subheading, section-emphasis

/// END STYLING PREAMBLE

// SECTION HEADER
#show: notes.with(
  title: [Hyperbolic PDEs], 
)


// SECTION SUBHEADER1

#section-subheading("1", "Overview", target: <hyperbolic-overview>)

#h(2em) // fix indent for 1st paragraph
The hyperbolic partial differential equation is one of the three main classifications of second-order linear PDEs. Given the general form of a second-order PDE

$
A (partial^2 u)/(partial x^2) + B (partial^2 u)/(partial x partial y) + C (partial^2 u)/(partial y^2) + f(x,y,u,(partial u) / (partial x), (partial u) / (partial y))
$

it can be determined to be hyperbolic by its discriminant if it follows the condition:
$
B^2 - 4 A C > 0
$

or when it is greater than 0. 

This type of equation is typically used to describe time-dependent, conservative physical processes that are not evolving towards a steady state. In other words, the kind of phenomena described by a hyperbolic PDE changes over time, and quantities such as mass, energy or momentum are conserved throughout the process. In addition, it specifically observes processes that are unlikely to reach equilibrium or a steady state where it stops changing over time. 

As such, hyperbolic PDEs are commonly used to represent processes such as wave propagation and convection. A common example is the one-dimensional wave equation, which describes the propagation of disturbances and oscillations such as displacement or electromagnetic fields through space and time at a given wave speed, denoted as $c$.