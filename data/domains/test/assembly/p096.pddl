(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown green pink red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright green)
    (is-upright pink)
    (is-upright red)
    (inserted blue)
    (not (inserted brown))
    (inserted green)
    (not (inserted pink))
    (inserted red)

    (depends-on blue green)
    (depends-on blue green)
    (depends-on brown green)
    (depends-on brown green)
    (depends-on red brown)
    (depends-on red brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted green)
      (inserted pink)
      (inserted red)
    )
  )
)
