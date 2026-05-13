(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown green red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright brown))
    (not (is-upright green))
    (is-upright red)
    (is-upright yellow)
    (inserted blue)
    (not (inserted brown))
    (not (inserted green))
    (inserted red)
    (not (inserted yellow))

    (depends-on green blue)
    (depends-on green blue)
    (depends-on brown green)
    (depends-on brown green)
    (depends-on yellow blue)
    (depends-on yellow blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted green)
      (inserted red)
      (inserted yellow)
    )
  )
)
