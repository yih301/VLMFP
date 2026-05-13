(define (problem assembly)
  (:domain assembly)

  (:objects
    brown pink purple
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright pink)
    (is-upright purple)
    (inserted brown)
    (not (inserted pink))
    (inserted purple)

    (depends-on pink brown)
    (depends-on pink brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted pink)
      (inserted purple)
    )
  )
)
