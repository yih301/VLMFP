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
    (not (is-upright pink))
    (not (inserted blue))
    (inserted gray)
    (not (inserted green))
    (inserted orange)
    (not (inserted pink))

    (depends-on gray blue)
    (depends-on gray blue)
    (depends-on orange pink)
    (depends-on orange pink)
    (depends-on green pink)
    (depends-on green pink)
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
