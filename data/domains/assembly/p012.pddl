(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green orange purple
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright gray))
    (not (is-upright green))
    (not (is-upright orange))
    (is-upright purple)
    (inserted blue)
    (not (inserted gray))
    (not (inserted green))
    (not (inserted orange))
    (not (inserted purple))

    (depends-on orange green)
    (depends-on orange green)
    (depends-on purple green)
    (depends-on purple green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted purple)
    )
  )
)
