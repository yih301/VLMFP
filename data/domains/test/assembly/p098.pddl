(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green orange pink
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright gray)
    (is-upright green)
    (is-upright orange)
    (is-upright pink)
    (not (inserted blue))
    (inserted gray)
    (not (inserted green))
    (not (inserted orange))
    (not (inserted pink))

    (depends-on blue orange)
    (depends-on blue orange)
    (depends-on green orange)
    (depends-on green orange)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on gray pink)
    (depends-on gray pink)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted pink)
    )
  )
)
