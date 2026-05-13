(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green orange pink red
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright green)
    (not (is-upright orange))
    (not (is-upright pink))
    (is-upright red)
    (inserted gray)
    (not (inserted green))
    (not (inserted orange))
    (not (inserted pink))
    (inserted red)

    (depends-on green red)
    (depends-on green red)
    (depends-on orange red)
    (depends-on orange red)
    (depends-on red gray)
    (depends-on red gray)
    (depends-on pink red)
    (depends-on pink red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted red)
    )
  )
)
