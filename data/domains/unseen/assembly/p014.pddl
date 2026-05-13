(define (problem assembly)
  (:domain assembly)

  (:objects
    green purple
  )

  (:init
    (arm-empty)

    (is-upright green)
    (not (is-upright purple))
    (inserted green)
    (not (inserted purple))

    (depends-on purple green)
    (depends-on purple green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted purple)
    )
  )
)
