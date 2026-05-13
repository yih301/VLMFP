(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green pink red
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (not (is-upright green))
    (is-upright pink)
    (is-upright red)
    (inserted gray)
    (not (inserted green))
    (inserted pink)
    (inserted red)

    (depends-on green pink)
    (depends-on green pink)
    (depends-on gray green)
    (depends-on gray green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted pink)
      (inserted red)
    )
  )
)
