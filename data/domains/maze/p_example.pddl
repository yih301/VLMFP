
(define (problem maze) (:domain maze)
  (:objects
        pos-1-1 - position
        pos-1-2 - position
        pos-1-3 - position
        pos-2-1 - position
        pos-2-2 - position
        pos-2-3 - position
        pos-3-1 - position
        pos-3-2 - position
        pos-3-3 - position
  )
  (:init 
    (at pos-2-1)
    (is-goal pos-3-3)
    (move-dir-left pos-1-2 pos-1-1)
    (move-dir-left pos-1-3 pos-1-2)
    (move-dir-left pos-2-2 pos-2-1)
    (move-dir-left pos-2-3 pos-2-2)
    (move-dir-left pos-3-2 pos-3-1)
    (move-dir-left pos-3-3 pos-3-2)
    (move-dir-right pos-1-1 pos-1-2)
    (move-dir-right pos-1-2 pos-1-3)
    (move-dir-right pos-2-1 pos-2-2)
    (move-dir-right pos-2-2 pos-2-3)
    (move-dir-right pos-3-1 pos-3-2)
    (move-dir-right pos-3-2 pos-3-3)
    (move-dir-up pos-2-1 pos-1-1)
    (move-dir-up pos-2-2 pos-1-2)
    (move-dir-up pos-2-3 pos-1-3)
    (move-dir-up pos-3-1 pos-2-1)
    (move-dir-up pos-3-2 pos-2-2)
    (move-dir-up pos-3-3 pos-2-3)
    (move-dir-down pos-1-1 pos-2-1)
    (move-dir-down pos-1-2 pos-2-2)
    (move-dir-down pos-1-3 pos-2-3)
    (move-dir-down pos-2-1 pos-3-1)
    (move-dir-down pos-2-2 pos-3-2)
    (move-dir-down pos-2-3 pos-3-3)
  )
  (:goal (at pos-3-2))
)
