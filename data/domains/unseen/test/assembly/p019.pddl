(define (problem assembly)
  (:domain assembly)

  (:objects
    green orange purple
  )

  (:init
    (arm-empty)

    (not (is-upright green))
    (is-upright orange)
    (is-upright purple)
    (not (inserted green))
    (inserted orange)
    (inserted purple)

    (depends-on green purple)
    (depends-on green purple)
    (depends-on orange purple)
    (depends-on orange purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted orange)
      (inserted purple)
    )
  )
)
