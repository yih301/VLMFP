(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (not (is-upright green))
    (inserted blue)
    (inserted gray)
    (not (inserted green))

    (depends-on blue green)
    (depends-on blue green)
    (depends-on gray blue)
    (depends-on gray blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
    )
  )
)
