(define (problem assembly)
  (:domain assembly)

  (:objects
    blue gray green orange pink purple yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright gray)
    (is-upright green)
    (is-upright orange)
    (is-upright pink)
    (is-upright purple)
    (not (is-upright yellow))
    (inserted blue)
    (not (inserted gray))
    (inserted green)
    (inserted orange)
    (not (inserted pink))
    (inserted purple)
    (not (inserted yellow))

    (depends-on gray orange)
    (depends-on gray orange)
    (depends-on yellow orange)
    (depends-on yellow orange)
    (depends-on blue gray)
    (depends-on blue gray)
    (depends-on green yellow)
    (depends-on green yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted yellow)
    )
  )
)
