(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green orange pink purple red
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright green)
    (is-upright orange)
    (not (is-upright pink))
    (is-upright purple)
    (is-upright red)
    (inserted gray)
    (inserted green)
    (inserted orange)
    (not (inserted pink))
    (inserted purple)
    (inserted red)

    (depends-on gray orange)
    (depends-on gray orange)
    (depends-on green gray)
    (depends-on green gray)
    (depends-on pink red)
    (depends-on pink red)
    (depends-on purple orange)
    (depends-on purple orange)
    (depends-on red orange)
    (depends-on red orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted red)
    )
  )
)
