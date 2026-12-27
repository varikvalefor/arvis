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

\begin{code}
-- {-# OPTIONS --safe #-}
{-# OPTIONS --allow-unsolved-metas #-}

module Arvis.RV.Instruction.Xor where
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
module xor {b r m : ℕ} (r₁ r₂ r₃ : 𝔽 r) where
  module 𝔣_sivni where
    ℕ⊔𝔽 : (m n : ℕ)
        → let T = 𝔽 $ 1 ℕ.+_ $ m ℕ.⊔ n in
          T × T
    ℕ⊔𝔽 m n = 𝔽.fromℕ< {m} mlm , 𝔽.fromℕ< {n} mln
      where
      mlm = {!!}
      mln = {!!}

    xorB : 𝔽 2 → 𝔽 2 → ℕ
    xorB x z = if (x ≡ᵇ z) 0 1

    𝔣' : {n : ℕ} → 𝔽 n → 𝔽 n → ℕ
    𝔣' {n} m o = 𝕃.sum $ 𝕃.map (Σ.uncurry xorB ∘ ith) $ 𝕃.allFin $ log n 2
      where
      ith : 𝔽 $ log n 2 → 𝔽 2 × 𝔽 2
      ith x = bitn (𝔽.toℕ m) (𝔽.toℕ x) , bitn (𝔽.toℕ o) (𝔽.toℕ x)

  𝔣 : ℕ → ℕ → ℕ
  𝔣 = Σ.uncurry 𝔣' ∘₂ ℕ⊔𝔽
    where
    open 𝔣_sivni

  open op1x3 b r m {!!} r₁ r₂ r₃ (inj₂ 𝔣)

  xor : ∀ {a} → {A : Set a} → Instruction A b r m
  xor = op

  module Veritas {a} {A : Set a} (sk : Skami b r m A) where
    module 𝔣 where
      module Sivni where
        open 𝔣_sivni

        ℕ⊔𝔽₁ : (m n : ℕ) → m ≡ 𝔽.toℕ (Σ.proj₁ $ ℕ⊔𝔽 m n)
        ℕ⊔𝔽₁ _ _ = toℕ-fromℕ< _ ▹ ≡.sym

        ℕ⊔𝔽₂ : (m n : ℕ) → n ≡ 𝔽.toℕ (Σ.proj₂ $ ℕ⊔𝔽 m n)
        ℕ⊔𝔽₂ _ _ = toℕ-fromℕ< _ ▹ ≡.sym

        xorB⍨ : (x z : 𝔽 2) → xorB x z ≡ xorB z x
        xorB⍨ _ _ = cong (λ b → if b 0 1) ≡≡≡ʸ
          where
          ≡≡≡ʸ : ∀ {a} → {A : Set a}
               → ⦃ _ : Eq A ⦄
               → {x z : A}
               → (_≡_
                   (isYes $ x ≟ z)
                   (isYes $ z ≟ x))
          ≡≡≡ʸ = {!!}

        𝔣'⍨ : {n : ℕ} → (x z : 𝔽 n) → 𝔣' x z ≡ 𝔣' z x
        𝔣'⍨ = {!!}

      xor∘xor : (m n : ℕ) → n ≡_ $ 𝔣 m $ 𝔣 m n
      xor∘xor = {!!}

      xor⍨ : (m : ℕ) → 0 ≡ 𝔣 m m
      xor⍨ = {!!}

      xor0 : (m : ℕ) → m ≡ 𝔣 m 0
      xor0 = {!!}

      xor⍨₂ : (m n : ℕ) → 𝔣 m n ≡ 𝔣 n m
      xor⍨₂ = {!!}

      xor-nth : (m n i : ℕ)
              → (_≡_
                  (bitn (𝔣 m n) i)
                  (if (bitn m i ≡ᵇ bitn n i) (𝔽.# 0) $ 𝔽.# 1))
      xor-nth = {!!}

      xor-a : (m n o : ℕ)
            → (_≡_
                (𝔣 m $ 𝔣 n o)
                (𝔣 (𝔣 m n) o))
      xor-a = {!!}

    sk' : Skami b r m A
    sk' = Instruction.f xor sk

    private
      ri : Skami b r m A → 𝔽 r → 𝔽 $ ℕ.suc b
      ri = 𝕍.lookup ∘_ $ Rucyca'a.reg ∘ Skami.rucyca'a

    -- | .i zu'edji tu'a lo su'u filri'a lo nu ciksi
    -- fo lo zmadu be fi le ka ce'u cmalu
    Vrc : (P₁ : ℕ → ℕ → Set)
        → (P₂ : ℕ → Set)
        → ((m n : ℕ) → P₁ m n → P₂ $ 𝔣 m n)
        → (P₁ on 𝔽.toℕ ∘ ri sk) r₁ r₂
        → {!!} ∋ Set
        → P₂ $ 𝔽.toℕ $ ri sk' r₁
    Vrc = {!!}

    xor0 : ¬_ $ 𝔽.toℕ r₁ ≡ 0
         → ri sk r₃ ≡ 𝔽.zero
         → ri sk' r₁ ≡ ri sk r₂
    xor0 N d = begin
      ri sk' r₁ ≡⟨ {!!} ⟩
      𝔣 (rix r₂) (rix r₃) mod _ ≡⟨ ≡.refl ⟩
      _ ≡⟨ d ▹ cong (λ x → 𝔣 (rix r₂) (𝔽.toℕ x) mod _) ⟩
      𝔣 (rix r₂) 0 mod _ ≡⟨ ≡.refl ⟩
      _ ≡⟨ 𝔣.xor0 (rix r₂) ▹ ≡.sym ▹ cong (_mod _) ⟩
      rix r₂ mod _ ≡⟨ ≡.refl ⟩
      𝔽.fromℕ< {rix r₂ % ℕ.suc b} (ℕ.m%n<n (rix r₂) b) ≡⟨ ≡.refl ⟩
      _ ≡⟨ {!!} ▹ ℕ-fromℕ<-≡ ⟩
      𝔽.fromℕ< {rix r₂} {!!} ≡⟨ {!!} ⟩
      ri sk r₂ ∎
      where
      rix = 𝔽.toℕ ∘ ri sk
      ℕ-fromℕ<-≡ : {m n f : ℕ}
                 → m ≡ n
                 → {mln : n ℕ.< f}
                 → {mlm : m ℕ.< f}
                 → 𝔽.fromℕ< mln ≡ 𝔽.fromℕ< mlm
      ℕ-fromℕ<-≡ d = DFP.fromℕ<-cong _ _ (≡.sym d) _ _
      open ≡.≡-Reasoning

    xor⍨₂ : ¬_ $ 𝔽.toℕ r₁ ≡ 0
          → ri sk r₂ ≡ ri sk r₃
          → ri sk' r₁ ≡ 𝔽.zero
    xor⍨₂ = {!!}

    xor-nth : ¬_ $ 𝔽.toℕ r₁ ≡ 0
            → (i : ℕ)
            → (_≡_
                (bitn (𝔽.toℕ $ ri sk' r₁) i)
                (if
                  (_≡ᵇ_
                    (_⍨ bitn i $ 𝔽.toℕ $ ri sk r₂)
                    (_⍨ bitn i $ 𝔽.toℕ $ ri sk r₃))
                  (𝔽.# 0)
                  (𝔽.# 1)))
    xor-nth N i = begin
      bitn (𝔽.toℕ $ ri sk' r₁) i ≡⟨ ≡.refl ⟩
      _ ≡⟨ (cong
             (_⍨ bitn i ∘ 𝔽.toℕ)
             (≡.sym
               (RPc-Sd.dr'
                 (Veritas-S.rpcsd! sk N)
                 𝔽.zero))) ⟩
      bitn (𝔽.toℕ $ 𝔣 *r₂ *r₃ mod ℕ.suc b) i ≡⟨ ≡.refl ⟩
      bi (𝔽.toℕ $ 𝔣 *r₂ *r₃ mod ℕ.suc b) ≡⟨ ≡.refl ⟩
      _ ≡⟨ DFP.toℕ-fromℕ< (ℕ.m%n<n (𝔣 *r₂ *r₃) b) ▹ cong bi ⟩
      bi (𝔣 *r₂ *r₃ % ℕ.suc b) ≡⟨ {!!} ▹ cong bi ⟩
      bi (𝔣 *r₂ *r₃) ≡⟨ ≡.refl ⟩
      bitn (𝔣 *r₂ *r₃) i ≡⟨ ≡.refl ⟩
      _ ≡⟨ 𝔣.xor-nth *r₂ *r₃ i ⟩
      if B (𝔽.# 0) (𝔽.# 1) ∎
      where
      bi = _⍨ bitn i
      ri' = 𝔽.toℕ ∘₂ ri
      *r₂ = ri' sk r₂
      *r₃ = ri' sk r₃
      Bf = _⍨ bitn i ∘ 𝔽.toℕ ∘ ri sk
      B = Bf r₂ ≡ᵇ Bf r₃
      open ≡.≡-Reasoning

    rpcs : RPc-S 𝕃.[ r₁ ] sk sk'
    rpcs = Veritas-S.rpcs sk

    rpcsd : RPc-Sd 𝕃.[ r₁ , {!!} ] sk sk'
    rpcsd = {!!}

xor = xor.xor
\end{code}
\end{document}
