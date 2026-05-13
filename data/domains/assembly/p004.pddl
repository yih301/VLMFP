(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green purple
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright green))
    (is-upright purple)
    (inserted blue)
    (not (inserted green))
    (inserted purple)

    (depends-on blue purple)
    (depends-on blue purple)
    (depends-on purple green)
    (depends-on purple green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted purple)
    )
  )
)
