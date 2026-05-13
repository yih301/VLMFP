(define (problem assembly)
  (:domain assembly)

  (:objects
    gray green orange red yellow
  )

  (:init
    (arm-empty)

    (is-upright gray)
    (is-upright green)
    (is-upright orange)
    (is-upright red)
    (is-upright yellow)
    (inserted gray)
    (not (inserted green))
    (inserted orange)
    (inserted red)
    (inserted yellow)

    (depends-on gray red)
    (depends-on gray red)
    (depends-on green orange)
    (depends-on green orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted gray)
      (inserted green)
      (inserted orange)
      (inserted red)
      (inserted yellow)
    )
  )
)
