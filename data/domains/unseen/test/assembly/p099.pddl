(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green pink red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright green))
    (is-upright pink)
    (is-upright red)
    (inserted blue)
    (not (inserted green))
    (inserted pink)
    (inserted red)

    (depends-on blue green)
    (depends-on blue green)
    (depends-on green red)
    (depends-on green red)
    (depends-on pink red)
    (depends-on pink red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted pink)
      (inserted red)
    )
  )
)
