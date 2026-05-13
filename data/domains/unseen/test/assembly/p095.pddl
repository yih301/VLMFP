(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green purple red
  )

  (:init
    (arm-empty)

    (not (is-upright brown))
    (is-upright green)
    (is-upright purple)
    (is-upright red)
    (not (inserted brown))
    (inserted green)
    (inserted purple)
    (inserted red)

    (depends-on brown purple)
    (depends-on brown purple)
    (depends-on red brown)
    (depends-on red brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted purple)
      (inserted red)
    )
  )
)
