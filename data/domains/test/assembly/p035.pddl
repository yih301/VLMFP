(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green orange pink red
  )

  (:init
    (arm-empty)

    (not (is-upright brown))
    (is-upright green)
    (is-upright orange)
    (is-upright pink)
    (not (is-upright red))
    (not (inserted brown))
    (not (inserted green))
    (inserted orange)
    (inserted pink)
    (not (inserted red))

    (depends-on brown pink)
    (depends-on brown pink)
    (depends-on green pink)
    (depends-on green pink)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on red pink)
    (depends-on red pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted red)
    )
  )
)
