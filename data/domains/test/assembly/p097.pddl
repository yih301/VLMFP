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
    (not (inserted blue))
    (not (inserted brown))
    (not (inserted gray))
    (inserted green)

    (depends-on blue brown)
    (depends-on blue brown)
    (depends-on gray brown)
    (depends-on gray brown)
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
