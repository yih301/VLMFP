(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green pink red
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (not (is-upright green))
    (is-upright pink)
    (is-upright red)
    (inserted brown)
    (not (inserted green))
    (inserted pink)
    (inserted red)

    (depends-on brown red)
    (depends-on brown red)
    (depends-on pink brown)
    (depends-on pink brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted pink)
      (inserted red)
    )
  )
)
