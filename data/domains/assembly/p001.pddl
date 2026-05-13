(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown gray green yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright brown)
    (is-upright gray)
    (not (is-upright green))
    (is-upright yellow)
    (not (inserted blue))
    (inserted brown)
    (inserted gray)
    (not (inserted green))
    (not (inserted yellow))

    (depends-on yellow brown)
    (depends-on yellow brown)
    (depends-on blue yellow)
    (depends-on blue yellow)
    (depends-on green yellow)
    (depends-on green yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted yellow)
    )
  )
)
