(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green pink red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright green)
    (is-upright pink)
    (not (is-upright red))
    (inserted blue)
    (inserted green)
    (inserted pink)
    (not (inserted red))

    (depends-on green pink)
    (depends-on green pink)
    (depends-on red blue)
    (depends-on red blue)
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
