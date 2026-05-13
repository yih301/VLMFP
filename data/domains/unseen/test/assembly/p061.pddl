(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray green orange
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright gray)
    (is-upright green)
    (is-upright orange)
    (not (inserted blue))
    (inserted brown)
    (inserted gray)
    (inserted green)
    (inserted orange)

    (depends-on blue orange)
    (depends-on blue orange)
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
      (inserted orange)
    )
  )
)
