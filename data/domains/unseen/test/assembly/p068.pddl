(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green orange pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright green)
    (not (is-upright orange))
    (is-upright pink)
    (is-upright purple)
    (not (is-upright yellow))
    (not (inserted gray))
    (not (inserted green))
    (not (inserted orange))
    (not (inserted pink))
    (inserted purple)
    (not (inserted yellow))

    (depends-on green gray)
    (depends-on green gray)
    (depends-on pink green)
    (depends-on pink green)
    (depends-on purple orange)
    (depends-on purple orange)
    (depends-on yellow orange)
    (depends-on yellow orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
