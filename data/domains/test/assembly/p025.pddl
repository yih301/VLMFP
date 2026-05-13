(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green orange pink red
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright green)
    (is-upright orange)
    (is-upright pink)
    (is-upright red)
    (not (inserted blue))
    (not (inserted green))
    (inserted orange)
    (inserted pink)
    (inserted red)

    (depends-on blue pink)
    (depends-on blue pink)
    (depends-on green pink)
    (depends-on green pink)
    (depends-on orange pink)
    (depends-on orange pink)
    (depends-on red green)
    (depends-on red green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted red)
    )
  )
)
