(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green orange purple
  )

  (:init
    (arm-empty)

    (not (is-upright gray))
    (is-upright green)
    (is-upright orange)
    (is-upright purple)
    (not (inserted gray))
    (inserted green)
    (inserted orange)
    (inserted purple)

    (depends-on gray orange)
    (depends-on gray orange)
    (depends-on green orange)
    (depends-on green orange)
    (depends-on purple gray)
    (depends-on purple gray)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted purple)
    )
  )
)
