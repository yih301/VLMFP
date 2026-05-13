(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green red
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright green)
    (is-upright red)
    (inserted gray)
    (not (inserted green))
    (inserted red)

    (depends-on green gray)
    (depends-on green gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted red)
    )
  )
)
