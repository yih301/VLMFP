(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown green orange pink red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright green)
    (is-upright orange)
    (not (is-upright pink))
    (is-upright red)
    (not (is-upright yellow))
    (not (inserted blue))
    (not (inserted brown))
    (not (inserted green))
    (inserted orange)
    (not (inserted pink))
    (inserted red)
    (not (inserted yellow))

    (depends-on brown orange)
    (depends-on brown orange)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on blue yellow)
    (depends-on blue yellow)
    (depends-on red green)
    (depends-on red green)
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
      (inserted yellow)
    )
  )
)
