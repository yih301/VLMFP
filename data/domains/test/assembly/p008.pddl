(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown green red
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright brown)
    (is-upright green)
    (is-upright red)
    (not (inserted blue))
    (inserted brown)
    (inserted green)
    (inserted red)

    (depends-on brown blue)
    (depends-on brown blue)
    (depends-on green brown)
    (depends-on green brown)
    (depends-on red blue)
    (depends-on red blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted green)
      (inserted red)
    )
  )
)
