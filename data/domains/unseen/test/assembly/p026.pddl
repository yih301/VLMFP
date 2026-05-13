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
    (is-upright green)
    (is-upright yellow)
    (not (inserted blue))
    (inserted brown)
    (inserted gray)
    (inserted green)
    (inserted yellow)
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
