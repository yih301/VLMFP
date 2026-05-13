(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray green
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright gray)
    (is-upright green)
    (inserted blue)
    (not (inserted brown))
    (inserted gray)
    (inserted green)

    (depends-on blue green)
    (depends-on blue green)
    (depends-on brown green)
    (depends-on brown green)
    (depends-on gray green)
    (depends-on gray green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted green)
    )
  )
)
