(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray green red
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (is-upright green)
    (is-upright red)
    (inserted brown)
    (inserted gray)
    (not (inserted green))
    (inserted red)

    (depends-on brown red)
    (depends-on brown red)
    (depends-on green gray)
    (depends-on green gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted green)
      (inserted red)
    )
  )
)
