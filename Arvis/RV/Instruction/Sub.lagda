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

module Arvis.RV.Instruction.Sub where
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
module sub {b r m : ℕ} (r₁ r₂ r₃ : 𝔽 r) where
  nibarda : ℕ
  nibarda = {!!}

  opf : ℕ → ℕ → ℕ
  opf x z = x ℕ.+_ $ ℕ.suc b ℕ.∸ z

  open op1x3 b r m nibarda r₁ r₂ r₃ (inj₂ opf)

  sub : ∀ {a} → {A : Set a} → Instruction A b r m
  sub = op

  module Veritas {a} {A : Set a} (sk : Skami b r m A) where
    sk' : Skami b r m A
    sk' = Instruction.f sub sk

    private
      ri : Skami b r m A → 𝔽 r → 𝔽 $ ℕ.suc b
      ri = 𝕍.lookup ∘_ $ Rucyca'a.reg ∘ Skami.rucyca'a

    rpcs : RPc-S 𝕃.[ r₁ ] sk sk'
    rpcs = Veritas-S.rpcs sk

    rpcsd : ¬_ $ 𝔽.toℕ r₁ ≡ 0
          → RPc-Sd 𝕃.[ r₁ , {!!} ] sk sk'
    rpcsd = {!!}

    rpcsd0 : 𝔽.toℕ r₁ ≡ 0 → RPc-Sd 𝕃.[] sk sk'
    rpcsd0 = {!!}

    sub⍨ : ((_≡_ on ri sk)
             r₂
             r₃)
         → 𝔽.zero ≡ _
    sub⍨ d with 𝔽.toℕ r₁ ≟ 0
    ... | yes d0 = {!!}
    ... | no N = ≡.sym $ begin
      ri sk' r₁ ≡⟨ RPc-Sd.dr' (Veritas-S.rpcsd! sk N) 𝔽.zero ▹ ≡.sym ⟩
      *r₁'! ≡⟨ ≡.refl ⟩
      (𝔽.toℕ *r₂ ℕ.+ (ℕ.suc b ℕ.∸ 𝔽.toℕ *r₃)) mod _ ≡⟨ ≡.refl ⟩
      _ ≡⟨ d ▹ ≡.sym ▹ cong (λ x → (𝔽.toℕ *r₂ ℕ.+_ $ ℕ.suc b ℕ.∸ 𝔽.toℕ x) mod _) ⟩
      (𝔽.toℕ *r₂ ℕ.+ (ℕ.suc b ℕ.∸ 𝔽.toℕ *r₂)) mod _ ≡⟨ {!!} ⟩
      (ℕ.suc b ℕ.+_ $ 𝔽.toℕ *r₂ ℕ.∸ 𝔽.toℕ *r₂) mod _ ≡⟨ ≡.refl ⟩
      _ ≡⟨ ℕP.n∸n≡0 (𝔽.toℕ *r₂) ▹ cong (λ x → (ℕ.suc b ℕ.+ x) mod _) ⟩
      (ℕ.suc b ℕ.+ 0) mod _ ≡⟨ ℕP.+-comm (ℕ.suc b) 0 ▹ cong (_mod _) ⟩
      ℕ.suc b mod _ ≡⟨ fromℕ<0 (ℕ.n%n≡0 b) (ℕ.m%n<n (ℕ.suc b) b) ⟩
      𝔽.zero ∎
      where
      open f sk
      open ≡.≡-Reasoning
      fromℕ<0 : {m n : ℕ}
              → m ≡ 0
              → (ml : m ℕ.< ℕ.suc n)
              → 𝔽.fromℕ< ml ≡ 𝔽.zero
      fromℕ<0 {0} ≡.refl _ = ≡.refl
      fromℕ<0 {ℕ.suc _} ()

    -- | .i co'e ja fegli la .varik.
    -- .i la .varik. na toldji lo nu vo'a zengau pe'a fi le ka frili fa lo nu jimpe fi ce'u
    +∘sub : ¬_ $ 𝔽.toℕ r₁ ≡ 0
          → (_≡_
              (ri sk r₂)
              ((_mod ℕ.suc b)
                (ℕ._+_
                  (𝔽.toℕ $ ri sk' r₁)
                  (𝔽.toℕ $ ri sk r₃))))
    +∘sub N = ≡.sym $ begin
      gfx (ri sk' r₁) (ri sk r₃) ≡⟨ ≡.refl ⟩
      _ ≡⟨ (_▹_
             (RPc-Sd.dr' (rpcsd! N) 𝔽.zero ▹ ≡.sym)
             (cong $ (gfx ⍨) $ ri sk r₃)) ⟩
      gfx ((opf (ri' sk r₂) $ ri' sk r₃) mod _) (ri sk r₃) ≡⟨ {!!} ⟩
      (ri' sk r₂ ℕ.+ (ℕ.suc b ℕ.∸ ri' sk r₃) ℕ.+ ri' sk r₃) mod _ ≡⟨ ≡.refl ⟩
      _ ≡⟨ ℕP.+-assoc (ri' sk r₂) _ _ ▹ cong (_mod _) ⟩
      (ri' sk r₂ ℕ.+ ((ℕ.suc b ℕ.∸ ri' sk r₃) ℕ.+ ri' sk r₃)) mod _ ≡⟨ {!!} ⟩
      (ri' sk r₂ ℕ.+ ℕ.suc b) mod _ ≡⟨ ≡.refl ⟩
      𝔽.fromℕ< {(ri' sk r₂ ℕ.+ ℕ.suc b) % ℕ.suc b} _ ≡⟨ {!!} ⟩
      𝔽.fromℕ< {((ri' sk r₂ % ℕ.suc b) ℕ.+ (ℕ.suc b % ℕ.suc b)) % ℕ.suc b} _ ≡⟨ ≡.refl ⟩
      ((ri' sk r₂ % ℕ.suc b) ℕ.+ (ℕ.suc b % ℕ.suc b)) mod _ ≡⟨ ≡.refl ⟩
      _ ≡⟨ ℕ.n%n≡0 b ▹ cong (λ d → ((ri' sk r₂ % ℕ.suc b) ℕ.+ d) mod _) ⟩
      ((ri' sk r₂ % ℕ.suc b) ℕ.+ 0) mod _ ≡⟨ ≡.refl ⟩
      _ ≡⟨ ℕP.+-comm (ri' sk r₂ % ℕ.suc b) 0 ▹ cong (_mod _) ⟩
      (ri' sk r₂ % ℕ.suc b) mod _ ≡⟨ ≡.refl ⟩
      𝔽.fromℕ< {(ri' sk r₂ % ℕ.suc b) % ℕ.suc b} _ ≡⟨ ≡.refl ⟩
      _ ≡⟨ ℕ.m≤n⇒m%n≡m {ri' sk r₂} {b} {!!} ▹ cong (λ n → 𝔽.fromℕ< {n % ℕ.suc b} $ ℕ.m%n<n n b) ⟩
      𝔽.fromℕ< {ri' sk r₂ % ℕ.suc b} _ ≡⟨ ≡.refl ⟩
      ri' sk r₂ mod _ ≡⟨ ≡.refl ⟩
      𝔽.toℕ (ri sk r₂) mod _ ≡⟨ ≡.refl ⟩
      𝔽.fromℕ< {𝔽.toℕ (ri sk r₂) % ℕ.suc b} _ ≡⟨ {!!} ⟩
      ri sk r₂ ∎
      where
      open ≡.≡-Reasoning
      gfx = λ x z → (𝔽.toℕ x ℕ.+ 𝔽.toℕ z) mod ℕ.suc b
      ri' = 𝔽.toℕ ∘₂ ri
      open Veritas-S sk
        using (
          rpcsd!
        )
\end{code}
\end{document}
