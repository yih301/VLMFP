(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green orange pink red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright green)
    (is-upright orange)
    (is-upright pink)
    (is-upright red)
    (inserted blue)
    (not (inserted green))
    (inserted orange)
    (not (inserted pink))
    (inserted red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted red)
    )
  )
)
