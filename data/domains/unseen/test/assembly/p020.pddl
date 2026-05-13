(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green purple red
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright green)
    (is-upright purple)
    (is-upright red)
    (inserted gray)
    (inserted green)
    (inserted purple)
    (not (inserted red))

    (depends-on green gray)
    (depends-on green gray)
    (depends-on purple gray)
    (depends-on purple gray)
    (depends-on red gray)
    (depends-on red gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted purple)
      (inserted red)
    )
  )
)
