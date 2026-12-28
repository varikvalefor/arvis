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

\title{le me'oi .Agda.\ ke co'e ja velcki be tu'a la'o zoi. \texttt{bclr}\ .zoi.\ pe la'o zoi.\ RISC-V\ .zoi.}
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

module Arvis.RV.Instruction.Bclr where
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
module bclr {b r m : ℕ} (r₁ r₂ r₃ : 𝔽 r) where
  nibarda : ℕ
  nibarda = {!!}

  modulus : ℕ
  modulus = ℕ.suc {!!}

  -- | .i jinvi le du'u filri'a fa zo'e poi mupli tu'a ke'a
  -- fa tu'a le su'u zoi zoi. bclr t0, t0, 33 .zoi. mapti
  -- zoi zoi. bclr t0, t0, 1 .zoi. va'o tu'a la'oi .RV32.
  vjn : ℕ → ℕ → ℕ
  vjn x z = x ℕ.∸_ $ 2 ℕ.^ (z % modulus)

  opf : ℕ → ℕ → ℕ
  opf *r₂ *r₃ = if iz *r₂ $ vjn *r₂ *r₃
    where
    iz = bitn *r₂ *r₃ ≡ᵇ 𝔽.zero

  open op1x3 b r m nibarda r₁ r₂ r₃ (inj₂ opf)

  bclr : ∀ {a} → {A : Set a} → Instruction A b r m
  bclr = op

  module Veritas {a} {A : Set a} (sk : Skami b r m A) where
    open f sk

    private
      -- | .i jai se djica
      bit : 𝔽 2
      bit = bitn (𝔽.toℕ *r₂) $ 𝔽.toℕ *r₃

      ra : Skami b r m A → 𝔽 r → 𝔽 $ ℕ.suc b
      ra sk r = 𝕍.lookup (Rucyca'a.reg $ Skami.rucyca'a sk) r

    b32→4 : b ≡ 32 → nibarda ≡ 4
    b32→4 = {!!}

    sk' : typeOf sk
    sk' = Instruction.f bclr sk

    pc-s : Pc-Selidne nibarda sk sk'
    pc-s = ≡.refl

    ¬x0⇒*r₁'! : ¬_ $ 𝔽.toℕ r₁ ≡ 0
               → ra sk' r₁ ≡ *r₁'!
    ¬x0⇒*r₁'! N = begin
      𝕍.lookup rx' r₁ ≡⟨ 𝕍P.lookup∘updateAt r₁ _ ⟩
      *r₁' ≡⟨ ¬≡⇒¬≡ᵇ N ▹ cong (λ b → if b (𝕍.lookup rx r₁) *r₁'!) ⟩
      *r₁'! ∎
      where
      open ≡.≡-Reasoning

    *r₁'≤*r₂ : ra sk' r₁ 𝔽.≤ ra sk r₂
    *r₁'≤*r₂ with 𝔽.toℕ r₁ ≟ 0
    ... | yes d = ≡.subst (𝔽._≤ _) 0≡*r₁' $ ℕ.z≤n
      where
      0≡*r₁' = ≡.trans dl $ ≡.sym $ 𝕍P.lookup∘updateAt r₁ _
        where
        dl :  𝔽.zero ≡ 𝕍.lookup rx r₁
        dl = ≡.subst (λ i → 𝔽.zero ≡ ra sk i) D x0'
          where
          𝔽>0 : {n : ℕ} → 𝔽 n → 0 ℕ.< n
          𝔽>0 {0} ()
          𝔽>0 {ℕ.suc n} _ = ℕ.s≤s ℕ.z≤n
          x0' = Rucyca'a.x0 (Skami.rucyca'a sk) $ 𝔽>0 r₁
          D = begin
            𝔽.fromℕ< {0} (𝔽>0 r₁) ≡⟨ {!!} ⟩
            𝔽0 r₁ ≡⟨ 𝔽0-0 d ⟩
            r₁ ∎
            where
            𝔽0-0 : {n : ℕ}
                 → {f : 𝔽 n}
                 → 𝔽.toℕ f ≡ 0
                 → 𝔽0 f ≡ f
            𝔽0-0 {ℕ.suc _} {𝔽.zero} _ = ≡.refl
            𝔽0-0 {ℕ.suc (ℕ.suc _)} {𝔽.suc _} = λ ()
            open ≡.≡-Reasoning
    ... | no N with bit ≟ 𝔽.zero
    ... | yes d = ℕP.≤-reflexive {!!}
    ... | no Nb = {!!}

    rpcs : RPc-S 𝕃.[ r₁ ] sk sk'
    rpcs = record {
      dr = λ _ N → 𝕍P.lookup∘updateAt′ _ _ (N 𝔽.zero) _;
      dv = ≡.refl;
      dm = ≡.refl
      }

    rpcsd' : 𝔽.toℕ r₁ ≡ 0 → RPc-Sd 𝕃.[] sk sk'
    rpcsd' = Veritas-S.rpcsd0 sk

    rpcsd0 : bit ≡ 𝔽.zero
           → RPc-Sd 𝕃.[ r₁ , *r₂ ] sk sk'
    rpcsd0 d0 = record {
      rpcs = rpcs;
      dr' = {!!}
      }

    module _ (N : ¬_ $ 𝔽.toℕ r₁ ≡ 0) where
      private
        *r₂- : 𝔽 $ ℕ.suc b
        *r₂- = {!!}

      *r₂-ℕ : 𝔽.toℕ *r₂- ≡ 𝔽.toℕ *r₂ ℕ.∸ (2 ℕ.^ 𝔽.toℕ *r₃)
      *r₂-ℕ = {!!}

      rpcsd : RPc-Sd 𝕃.[ r₁ , *r₁'! ] sk sk'
      rpcsd = Veritas-S.rpcsd! sk N

      rpcsd1 : bit ≡ 𝔽.suc 𝔽.zero
             → RPc-Sd 𝕃.[ r₁ , *r₂- ] sk sk'
      rpcsd1 d0 = record {
        rpcs = rpcs;
        dr' = {!!}
        }

      rpcsd-⊎ : let D = λ x → RPc-Sd 𝕃.[ r₁ , x ] sk sk' in
                D *r₂ ⊎ D *r₂-
      rpcsd-⊎ with bit | ≡.inspect (bitn $ 𝔽.toℕ *r₂) $ 𝔽.toℕ *r₃
      ... | 𝔽.zero | ≡.[ d ] = inj₁ $ rpcsd0 d
      ... | 𝔽.suc 𝔽.zero | ≡.[ d ] = inj₂ $ rpcsd1 d

    d0 : bit ≡ 𝔽.zero → ra sk' r₁ ≡ *r₂
    d0 d = RPc-Sd.dr' (rpcsd0 d) 𝔽.zero ▹ ≡.sym

bclr = bclr.bclr
\end{code}
\end{document}
