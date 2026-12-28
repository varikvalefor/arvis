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

module Arvis.RV.Instruction.Bset where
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
module bset {b r m : ℕ} (r₁ r₂ r₃ : 𝔽 r) where
  nibarda : ℕ
  nibarda = {!!}

  modulus : ℕ
  modulus = ℕ.suc {!!}

  smj : ℕ → ℕ → ℕ
  smj x z = x ℕ.+_ $ 2 ℕ.^ (z % modulus)

  opf : ℕ → ℕ → ℕ
  opf *r₂ *r₃ = if iz (smj *r₂ *r₃) *r₂
    where
    iz = bitn *r₂ *r₃ ≡ᵇ 𝔽.zero

  open op1x3 b r m nibarda r₁ r₂ r₃ (inj₂ opf)

  bset : ∀ {a} → {A : Set a} → Instruction A b r m
  bset = op

  module Veritas {a} {A : Set a} (sk : Skami b r m A) where
    open f sk

    sk' : Skami b r m A
    sk' = Instruction.f bset sk

    pc-s : Pc-Selidne nibarda sk sk'
    pc-s = ≡.refl

    rpcs : RPc-S 𝕃.[ r₁ ] sk sk'
    rpcs = record {
      dr = λ _ N → 𝕍P.lookup∘updateAt′ _ _ (N 𝔽.zero) _;
      dv = ≡.refl;
      dm = ≡.refl
      }

    N0-d : ¬_ $ 𝔽.toℕ r₁ ≡ 0
         → (let ra = Rucyca'a.reg ∘ Skami.rucyca'a in
            _≡_
             (𝕍.lookup (ra sk') r₁)
             ((_mod _)
               (opf
                 (𝔽.toℕ $ 𝕍.lookup (ra sk) r₂)
                 (𝔽.toℕ $ 𝕍.lookup (ra sk) r₃))))
    N0-d = N0-d-s _ _ _ _ ≡.refl

    *r₁'≥*r₂ : (𝔽._≥_
                 (𝕍.lookup (Rucyca'a.reg $ Skami.rucyca'a sk') r₁)
                 (𝕍.lookup (Rucyca'a.reg $ Skami.rucyca'a sk) r₂))
    *r₁'≥*r₂ = {!!}

    private
      bit : 𝔽 2
      bit = bitn (𝔽.toℕ *r₂) $ 𝔽.toℕ *r₃

    module _ where
      open ≡.≡-Reasoning

      private
        *r₂ℕ : ℕ
        *r₂ℕ = 𝔽.toℕ *r₂
        iz : Data.Bool.Bool
        iz = bitn *r₂ℕ (𝔽.toℕ *r₃) ≡ᵇ 𝔽.zero
        2^r₃ : ℕ
        2^r₃ = 2 ℕ.^_ $ 𝔽.toℕ *r₃ % modulus

        iF : _ → 𝔽 $ ℕ.suc b
        iF d = (_mod _) $ if d (smj *r₂ℕ $ 𝔽.toℕ *r₃) *r₂ℕ

      d0 : bit ≡ 𝔽.zero
         → (_≡_
             *r₁'!
             ((_mod ℕ.suc b)
               (ℕ._+_
                 (𝔽.toℕ *r₂)
                 (2 ℕ.^_ $ 𝔽.toℕ *r₃ % modulus))))
      d0 d = begin
        *r₁'! ≡⟨ ≡.refl ⟩
        (opf *r₂ℕ $ 𝔽.toℕ *r₃) mod ℕ.suc b ≡⟨ ≡.refl ⟩
        iF iz ≡⟨ ≡⇒≡ᵇ d ▹ cong iF ⟩
        (smj *r₂ℕ $ 𝔽.toℕ *r₃) mod ℕ.suc b ≡⟨ ≡.refl ⟩
        (*r₂ℕ ℕ.+ 2^r₃) mod ℕ.suc b ∎

      d1 : bit ≡ 𝔽.suc 𝔽.zero → *r₁'! ≡ *r₂
      d1 N = begin
        *r₁'! ≡⟨ ≡.refl ⟩
        (opf *r₂ℕ $ 𝔽.toℕ *r₃) mod ℕ.suc b ≡⟨ ≡.refl ⟩
        iF iz ≡⟨ ¬≡⇒¬≡ᵇ (1⇒¬0 N) ▹ cong iF ⟩
        (𝔽.toℕ *r₂) mod ℕ.suc b ≡⟨ {!!} ⟩
        *r₂ ∎
        where
        1⇒¬0 : {f : 𝔽 2} → f ≡ 𝔽.suc 𝔽.zero → ¬_ $ f ≡ 𝔽.zero
        1⇒¬0 {𝔽.zero} ()
        1⇒¬0 {𝔽.suc _} _ ()

      d0' : ¬_ $ 𝔽.toℕ r₁ ≡ 0
          → bit ≡ 𝔽.zero
          → (let ra = Rucyca'a.reg ∘ Skami.rucyca'a in
             let rai = 𝕍.lookup ∘ ra in
             _≡_
             (rai f r₁)
             ((_mod ℕ.suc b)
               (ℕ._+_
                 (𝔽.toℕ $ rai sk r₂)
                 (2 ℕ.^_ $ 𝔽.toℕ (rai sk r₃) % modulus))))
      d0' N = ≡.trans (N0-d N) ∘ d0

      d1' : ¬_ $ 𝔽.toℕ r₁ ≡ 0
          → bit ≡ 𝔽.suc 𝔽.zero
          → (let ra = Rucyca'a.reg ∘ Skami.rucyca'a in
             let rai = λ r i → 𝕍.lookup (ra r) i in
             rai sk' r₁ ≡ rai sk r₂)
      d1' N = ≡.trans (N0-d N) ∘ d1

    rpcsd-1 : ¬_ $ 𝔽.toℕ r₁ ≡ 0
            → bit ≡ 𝔽.suc 𝔽.zero
            → (let rxra = Rucyca'a.reg ∘ Skami.rucyca'a in
               let *r₂ = 𝕍.lookup (rxra sk) r₂ in
               RPc-Sd 𝕃.[ r₁ , *r₂ ] sk sk')
    rpcsd-1 N d = record {
      rpcs = rpcs;
      dr' = λ {𝔽.zero → d1' N d ▹ ≡.sym}
      }
\end{code}
\end{document}
