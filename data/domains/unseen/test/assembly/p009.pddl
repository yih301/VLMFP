(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green orange pink yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright gray))
    (is-upright green)
    (not (is-upright orange))
    (is-upright pink)
    (not (is-upright yellow))
    (inserted blue)
    (not (inserted gray))
    (not (inserted green))
    (not (inserted orange))
    (not (inserted pink))
    (not (inserted yellow))

    (depends-on gray yellow)
    (depends-on gray yellow)
    (depends-on green yellow)
    (depends-on green yellow)
    (depends-on orange yellow)
    (depends-on orange yellow)
    (depends-on blue gray)
    (depends-on blue gray)
    (depends-on pink green)
    (depends-on pink green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted yellow)
    )
  )
)
