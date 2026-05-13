(define (problem assembly)
  (:domain assembly)

  (:objects
    brown pink
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright pink)
    (inserted brown)
    (not (inserted pink))
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted pink)
    )
  )
)
