(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown green orange pink red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright brown))
    (is-upright green)
    (not (is-upright orange))
    (not (is-upright pink))
    (is-upright red)
    (inserted blue)
    (not (inserted brown))
    (not (inserted green))
    (not (inserted orange))
    (not (inserted pink))
    (inserted red)

    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on green brown)
    (depends-on green brown)
    (depends-on orange blue)
    (depends-on orange blue)
    (depends-on pink blue)
    (depends-on pink blue)
    (depends-on red orange)
    (depends-on red orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted red)
    )
  )
)
