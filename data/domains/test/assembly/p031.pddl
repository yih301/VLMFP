(define (problem assembly)
  (:domain assembly)

  (:objects
    pink yellow
  )

  (:init
    (arm-empty)

    (is-upright pink)
    (is-upright yellow)
    (inserted pink)
    (not (inserted yellow))
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted pink)
      (inserted yellow)
    )
  )
)
