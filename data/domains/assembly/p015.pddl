(define (problem assembly)
  (:domain assembly)

  (:objects
    green orange pink red
  )

  (:init
    (arm-empty)

    (is-upright green)
    (is-upright orange)
    (not (is-upright pink))
    (is-upright red)
    (not (inserted green))
    (not (inserted orange))
    (not (inserted pink))
    (inserted red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted red)
    )
  )
)
