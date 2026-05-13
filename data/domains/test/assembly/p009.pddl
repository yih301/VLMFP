(define (problem assembly)
  (:domain assembly)

  (:objects
    blue orange red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright orange)
    (is-upright red)
    (inserted blue)
    (not (inserted orange))
    (inserted red)

    (depends-on orange red)
    (depends-on orange red)
    (depends-on red blue)
    (depends-on red blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted orange)
      (inserted red)
    )
  )
)
