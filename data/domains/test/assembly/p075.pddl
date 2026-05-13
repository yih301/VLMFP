(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green pink
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright green)
    (not (is-upright pink))
    (inserted brown)
    (not (inserted green))
    (not (inserted pink))

    (depends-on brown green)
    (depends-on brown green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted pink)
    )
  )
)
