\documentclass{article}

\usepackage{ar}
\usepackage[bw]{agda}
\usepackage{ifsym}
\usepackage{xcolor}
\usepackage{amsmath}
\usepackage{amssymb}
\usepackage{parskip}
\usepackage{mathabx}
\usepackage{unicode-math}
\usepackage{newunicodechar}

\newunicodechar{λ}{\ensuremath{\mathnormal\lambda}}
\newunicodechar{∃}{\ensuremath{\mathnormal\exists}}
\newunicodechar{∄}{\ensuremath{\mathnormal\nexists}}
\newunicodechar{∷}{\ensuremath{\mathnormal\Colon}}
\newunicodechar{∨}{\ensuremath{\mathnormal\vee}}
\newunicodechar{∈}{\ensuremath{\mathnormal\in}}
\newunicodechar{∉}{\ensuremath{\mathnormal\notin}}
\newunicodechar{∋}{\ensuremath{\mathnormal\ni}}
\newunicodechar{≡}{\ensuremath{\mathnormal\equiv}}
\newunicodechar{≢}{\ensuremath{\mathnormal\nequiv}}
\newunicodechar{≈}{\ensuremath{\mathnormal\approx}}
\newunicodechar{≟}{\ensuremath{\stackrel{?}{=}}}
\newunicodechar{⟨}{\ensuremath{\mathnormal\langle}}
\newunicodechar{⟩}{\ensuremath{\mathnormal\rangle}}
\newunicodechar{∎}{\ensuremath{\mathnormal\blacksquare}}
\newunicodechar{∶}{\ensuremath{\mathnormal\colon\!\!}}
\newunicodechar{⊹}{\ensuremath{\mathnormal\dag}}
\newunicodechar{▹}{\ensuremath{\mathnormal\triangleright}}
\newunicodechar{𝕗}{\ensuremath{\mathnormal{\mathbb{f}}}}
\newunicodechar{ℙ}{\ensuremath{\mathnormal{\mathbb{P}}}}
\newunicodechar{𝔽}{\ensuremath{\mathnormal{\mathbb{F}}}}
\newunicodechar{𝕊}{\ensuremath{\mathnormal{\mathbb{S}}}}
\newunicodechar{𝕃}{\ensuremath{\mathnormal{\mathbb{L}}}}
\newunicodechar{𝕄}{\ensuremath{\mathnormal{\mathbb{M}}}}
\newunicodechar{ℕ}{\ensuremath{\mathnormal{\mathbb{N}}}}
\newunicodechar{ℝ}{\ensuremath{\mathnormal{\mathbb{R}}}}
\newunicodechar{ℂ}{\ensuremath{\mathnormal{\mathbb{C}}}}
\newunicodechar{𝔹}{\ensuremath{\mathnormal{\mathbb{B}}}}
\newunicodechar{𝕍}{\ensuremath{\mathnormal{\mathbb{V}}}}
\newunicodechar{ℤ}{\ensuremath{\mathnormal{\mathbb{Z}}}}
\newunicodechar{ν}{\ensuremath{\mathnormal{\nu}}}
\newunicodechar{μ}{\ensuremath{\mathnormal{\mu}}}
\newunicodechar{◆}{\ensuremath{\mathnormal\blackdiamond}}
\newunicodechar{∸}{\ensuremath{\mathnormal\dotdiv}}
\newunicodechar{ᵇ}{\ensuremath{\mathnormal{^\AgdaFontStyle{b}}}}
\newunicodechar{⁻}{\ensuremath{\mathnormal{^-}}}
\newunicodechar{≥}{\ensuremath{\mathnormal{\geq}}}
\newunicodechar{ϕ}{\ensuremath{\mathnormal{\phi}}}
\newunicodechar{χ}{\ensuremath{\mathnormal{\chi}}}
\newunicodechar{∧}{\ensuremath{\mathnormal{\wedge}}}
\newunicodechar{∅}{\ensuremath{\mathnormal{\emptyset}}}
\newunicodechar{∣}{\ensuremath{\mathnormal{|}}}
\newunicodechar{⁇}{\ensuremath{\mathnormal{\mathrm{?\!?}}}}
\newunicodechar{∘}{\ensuremath{\mathnormal{\circ}}}
\newunicodechar{∀}{\ensuremath{\mathnormal{\forall}}}
\newunicodechar{ℓ}{\ensuremath{\mathnormal{\ell}}}
\newunicodechar{σ}{\ensuremath{\mathnormal{\sigma}}}
\newunicodechar{₁}{\ensuremath{\mathnormal{_1}}}
\newunicodechar{₂}{\ensuremath{\mathnormal{_2}}}
\newunicodechar{₃}{\ensuremath{\mathnormal{_3}}}
\newunicodechar{₄}{\ensuremath{\mathnormal{_4}}}
\newunicodechar{₅}{\ensuremath{\mathnormal{_5}}}
\newunicodechar{ₘ}{\ensuremath{\mathnormal{_\mathsf{m}}}}
\newunicodechar{ₛ}{\ensuremath{\mathnormal{_\mathsf{s}}}}
\newunicodechar{⊤}{\ensuremath{\mathnormal{\top}}}
\newunicodechar{⊥}{\ensuremath{\mathnormal{\bot}}}
\newunicodechar{≤}{\ensuremath{\mathnormal{\leq}}}
\newunicodechar{⍉}{\ensuremath{\mathnormal{∘\hspace{-0.455em}\backslash}}}
\newunicodechar{⦃}{\ensuremath{\mathnormal{\lbrace\!\lbrace}}}
\newunicodechar{⦄}{\ensuremath{\mathnormal{\rbrace\!\rbrace}}}
\newunicodechar{ᵢ}{\ensuremath{\mathnormal{_i}}}
\newunicodechar{ₗ}{\ensuremath{\mathnormal{_l}}}
\newunicodechar{ₒ}{\ensuremath{\mathnormal{_o}}}
\newunicodechar{ₚ}{\ensuremath{\mathnormal{_p}}}
\newunicodechar{ₙ}{\ensuremath{\mathnormal{_n}}}
\newunicodechar{ᵥ}{\ensuremath{\mathnormal{_v}}}
\newunicodechar{′}{\ensuremath{\mathnormal{\prime}}}
\newunicodechar{⊎}{\ensuremath{\mathnormal{\uplus}}}
\newunicodechar{≗}{\ensuremath{\mathnormal{\circeq}}}
\newunicodechar{⇒}{\ensuremath{\mathnormal{\Rightarrow}}}
\newunicodechar{ˢ}{\ensuremath{\mathnormal{^s}}}
\newunicodechar{ʸ}{\ensuremath{\mathnormal{^y}}}
\newunicodechar{⊔}{\ensuremath{\mathnormal{\sqcup}}}
\newunicodechar{⍨}{\ensuremath{\raisebox{-0.25ex}{\ddot\sim}}}
\newunicodechar{𝔣}{\ensuremath{\mathnormal{\mathfrak f}}}

\newcommand\Sym\AgdaSymbol
\newcommand\D\AgdaDatatype
\newcommand\F\AgdaFunction
\newcommand\B\AgdaBound
\newcommand\IC\AgdaInductiveConstructor
\newcommand\OpF[1]{\AgdaOperator{\F{#1}}}

% \title{le me'oi .Agda.\ ke co'e ja velcki be tu'a la'o zoi.\ RISC-V\ .zoi.}
\author{la .varik.\ .VALefor.}

\begin{document}
\maketitle

\begin{abstract}
\noindent
% ni'o bau la .lojban.\ joi la'oi .Agda.\ la .varik.\ cu ciksi tu'a la'o zoi.\ RISC-V\ .zoi.\sds  .i na mulno pe'a
\end{abstract}

\section{le vrici}

\begin{code}
-- {-# OPTIONS --safe #-}
{-# OPTIONS --allow-unsolved-metas #-}

module Arvis.RV.Instruction.Jalr where
open import Level
  using (
    _⊔_;
    Level
  )
  renaming (
    suc to lsuc;
    zero to 0ₗ
  )
open import Data.Fin
  as 𝔽
  using (
  )
  renaming (
    Fin to 𝔽
  )
open import Data.Nat
  as ℕ
  using (
    _<?_;
    _<_;
    ℕ
  )
open import Data.Sum
  as _⊎_
  using (
    inj₁;
    inj₂;
    _⊎_
  )
open import Data.Vec
  as 𝕍
  using (
    Vec
  )
open import Function
  using (
    typeOf;
    _on_;
    _∘₂_;
    _∋_;
    _ˢ_;
    _∘_;
    _$_
  )
  renaming (
    _|>_ to _▹_;
    flip to _⍨
  )
open import Data.Bool
  using (
    false;
    true
  )
  renaming (
    if_then_else_ to if
  )
open import Data.List
  as 𝕃
  using (
    List
  )
open import Data.Unit
  using (
    tt;
    ⊤
  )
open import Data.Empty
  as ⊥
  using (
    ⊥-elim
  )
open import Data.Product
  as Σ
  using (
    _×_;
    _,_
  )
open import Data.Integer
  as ℤ
  using (
    ℤ
  )
open import Data.Nat.DivMod
  as ℕ
  using (
    _mod_;
    _%_
  )
open import Relation.Nullary
  using (
    Dec;
    yes;
    ¬_;
    no
  )
open import Data.Fin.Properties
  as DFP
  using (
    toℕ-fromℕ<
  )
open import Data.Nat.Properties
  as ℕP
  using (
    m^n≡0⇒m≡0
  )
open import Data.Vec.Properties
  as 𝕍P
  using (
  )
open import Truthbrary.Record.Eq
  using (
    _≡ᵇ_;
    _≟_;
    Eq
  )
open import Relation.Nullary.Decidable
  using (
    isYes≗does;
    dec-false;
    dec-true;
    False;
    isYes
  )
open import Relation.Binary.PropositionalEquality
  as ≡
  using (
    cong;
    _≡_
  )

open import Arvis.Base
  using (
    Skami-S
  )
open import Arvis.RV.Vrici
open Instructions
\end{code}

\begin{code}
module jalr {b r m : ℕ} (r₁ r₂ : 𝔽 r) where
  nibarda : ℕ
  nibarda = {!!}

  module f {a} {A : Set a} (sk : Skami b r m A) where

    rx : Vec (𝔽 $ ℕ.suc b) r
    rx = Rucyca'a.reg $ Skami.rucyca'a sk

    *r₂ : 𝔽 $ ℕ.suc b
    *r₂ = 𝕍.lookup rx r₂

    pc+nb : 𝔽 $ ℕ.suc b
    pc+nb = (𝔽.toℕ (Skami.pc sk) ℕ.+ nibarda) mod _

    *r₁' : 𝔽 $ ℕ.suc b
    *r₁' = if (𝔽.toℕ r₁ ≡ᵇ 0) (𝕍.lookup rx r₁) pc+nb

    rx' : typeOf rx
    rx' = 𝕍.updateAt r₁ (λ _ → *r₁') rx

    x0 : (ml : 0 ℕ.< r) → 𝔽.zero ≡ 𝕍.lookup rx' (𝔽.fromℕ< ml)
    x0 ml = x0-vrici r₁ pc+nb rx rx' ≡.refl ml x0'
      where
      x0' = Rucyca'a.x0 (Skami.rucyca'a sk) ml

    rc' : Rucyca'a b r
    rc' = record (Skami.rucyca'a sk) {reg = rx'; x0 = x0}

    f : Skami b r m A
    f = record sk {pc = *r₂; rucyca'a = rc'}

  jalr : ∀ {a} → {A : Set a} → Instruction A b r m
  jalr = record {
    nibarda = nibarda;
    f = f.f
    }

  module Veritas {a} {A : Set a} (sk : Skami b r m A) where
    open f sk

    sk' : Skami b r m A
    sk' = Instruction.f jalr sk

    dpc : (_≡_
            (𝕍.lookup rx r₂)
            (Skami.pc sk'))
    dpc = _≡_.refl

    drx : (r₄ : 𝔽 r)
        → ¬_ $ r₄ ≡ r₁
        → let rx = Rucyca'a.reg ∘ Skami.rucyca'a in
          ((_≡_ on (λ s → 𝕍.lookup (rx s) r₄))
            sk
            sk')
    drx _ N = 𝕍P.lookup∘updateAt′ _ _ N _ ▹ ≡.sym

    drx' : ¬_ $ 𝔽.toℕ r₁ ≡ 0
         → (r₄ : 𝔽 r)
         → Set ∋ {!!}
         → let rx = Rucyca'a.reg ∘ Skami.rucyca'a in
           ((_≡_ on ((𝕍.lookup ⍨) r₄ ∘ rx))
             sk
             sk')
         → ¬_ $ r₄ ≡ r₁
    drx' = {!!}

    0-dro : 𝔽.toℕ r₁ ≡ 0
          →((_≡_ on_ $ Rucyca'a.reg ∘ Skami.rucyca'a)
             sk
             sk')
    0-dro = 0-dro-s r₁ pc+nb (rvra sk) _ ≡.refl
      where
      rvra = Rucyca'a.reg ∘ Skami.rucyca'a

    rpcs : RPc-S 𝕃.[ r₁ ] sk f
    rpcs = record {
      dr = λ j N → drx j (N 𝔽.zero) ▹ ≡.sym;
      dv = ≡.refl;
      dm = ≡.refl
      }

    rpcsd : ¬_ $ 𝔽.toℕ r₁ ≡ 0
          → RPc-Sd 𝕃.[ r₁ , (𝔽.toℕ (Skami.pc sk) ℕ.+ nibarda) mod _ ] sk sk'
    rpcsd = {!!}

    rpcsd0 : 𝔽.toℕ r₁ ≡ 0 → RPc-Sd 𝕃.[] sk sk'
    rpcsd0 = {!!}
\end{code}

\begin{code}
module jr {b r m : ℕ} (r₁ : 𝔽 r) where
  f0 : 𝔽 r
  f0 = 𝔽0 r₁

  jr : ∀ {a} → {A : Set a} → Instruction A b r m
  jr = jalr.jalr f0 r₁

  module Veritas {a} {A : Set a} (sk : Skami b r m A) where
    open jalr {b} {m = m} f0 r₁
    open f sk
      renaming (
        *r₂ to *r₁
      )

    sk' : typeOf sk
    sk' = Instruction.f jalr sk

    pc-r₁ : Skami.pc sk' ≡ *r₁
    pc-r₁ = ≡.refl

    rdun : (_≡_ on Rucyca'a.reg ∘ Skami.rucyca'a) sk sk'
    rdun = 0-dro-s f0 pc+nb _ _ ≡.refl (𝔽0.Veritas.d0 _ ▹ ≡.sym)

    mdun : (_≡_ on Skami.mem) sk' sk
    mdun = ≡.refl

    vdun : (_≡_ on Skami.vrici) sk' sk
    vdun = ≡.refl

    b32→4 : ℕ.suc b ≡ 32 → nibarda ≡ 4
    b32→4 = {!!}

    rpcs : RPc-S 𝕃.[ f0 ] sk sk'
    rpcs = record {
      dr = λ _ N → 𝕍P.lookup∘updateAt′ _ _ (N 𝔽.zero) _;
      dv = ≡.refl;
      dm = ≡.refl
      }

    rpcsd0 : RPc-Sd 𝕃.[] sk sk'
    rpcsd0 = {!!}
\end{code}

\begin{code}
jalr = jalr.jalr
\end{code}
\end{document}
