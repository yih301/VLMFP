(define (problem assembly)
  (:domain assembly)

  (:objects
    blue green orange pink red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright green)
    (not (is-upright orange))
    (not (is-upright pink))
    (is-upright red)
    (is-upright yellow)
    (not (inserted blue))
    (inserted green)
    (not (inserted orange))
    (not (inserted pink))
    (not (inserted red))
    (not (inserted yellow))

    (depends-on blue orange)
    (depends-on blue orange)
    (depends-on pink red)
    (depends-on pink red)
    (depends-on yellow orange)
    (depends-on yellow orange)
    (depends-on green blue)
    (depends-on green blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted green)
      (inserted orange)
      (inserted pink)
      (inserted red)
      (inserted yellow)
    )
  )
)
