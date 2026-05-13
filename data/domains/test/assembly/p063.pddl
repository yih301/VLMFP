(define (problem assembly)
  (:domain assembly)

  (:objects
    green orange red
  )

  (:init
    (arm-empty)

    (is-upright green)
    (is-upright orange)
    (not (is-upright red))
    (inserted green)
    (not (inserted orange))
    (not (inserted red))
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted orange)
      (inserted red)
    )
  )
)
