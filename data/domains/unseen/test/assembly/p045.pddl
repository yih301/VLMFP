(define (problem assembly)
  (:domain assembly)

  (:objects
    green orange pink
  )

  (:init
    (arm-empty)

    (is-upright green)
    (is-upright orange)
    (not (is-upright pink))
    (inserted green)
    (inserted orange)
    (not (inserted pink))

    (depends-on green orange)
    (depends-on green orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted green)
      (inserted orange)
      (inserted pink)
    )
  )
)
