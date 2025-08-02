;; PredictaSTX: Advanced Prediction Market Platform
;; 
;; Summary: A sophisticated decentralized prediction market protocol
;; enabling users to speculate on Bitcoin price movements with
;; automated settlement and transparent reward distribution.
;;
;; Description: PredictaSTX revolutionizes price prediction markets by
;; creating a trustless environment where participants can stake STX
;; tokens on Bitcoin price direction. The platform features dynamic
;; market creation, oracle-based resolution, proportional reward
;; distribution, and built-in fee mechanisms. Smart contract automation
;; ensures fair payouts while maintaining complete transparency in
;; market operations and user participation.

;; CONSTANTS & ERROR CODES

(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-invalid-prediction (err u102))
(define-constant err-market-closed (err u103))
(define-constant err-already-claimed (err u104))
(define-constant err-insufficient-balance (err u105))
(define-constant err-invalid-parameter (err u106))

;; DATA VARIABLES

(define-data-var oracle-address principal 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
(define-data-var minimum-stake uint u1000000) ;; 1 STX minimum
(define-data-var fee-percentage uint u2) ;; 2% platform fee
(define-data-var market-counter uint u0)

;; DATA MAPS

(define-map markets
  uint
  {
    start-price: uint,
    end-price: uint,
    total-up-stake: uint,
    total-down-stake: uint,
    start-block: uint,
    end-block: uint,
    resolved: bool
  }
)

(define-map user-predictions
  {market-id: uint, user: principal}
  {
    prediction: (string-ascii 4),
    stake: uint,
    claimed: bool
  }
)