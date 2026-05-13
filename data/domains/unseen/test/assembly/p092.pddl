(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green orange pink purple red
  )

  (:init
    (arm-empty)

    (not (is-upright gray))
    (is-upright green)
    (is-upright orange)
    (not (is-upright pink))
    (is-upright purple)
    (not (is-upright red))
    (not (inserted gray))
    (not (inserted green))
    (not (inserted orange))
    (not (inserted pink))
    (inserted purple)
    (not (inserted red))

    (depends-on green gray)
    (depends-on green gray)
    (depends-on orange green)
    (depends-on orange green)
    (depends-on pink green)
    (depends-on pink green)
    (depends-on purple gray)
    (depends-on purple gray)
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
