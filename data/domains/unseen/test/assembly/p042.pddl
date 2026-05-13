(define (problem assembly)
  (:domain assembly)

  (:objects
    blue orange pink purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (not (is-upright orange))
    (not (is-upright pink))
    (is-upright purple)
    (not (is-upright red))
    (not (is-upright yellow))
    (not (inserted blue))
    (not (inserted orange))
    (not (inserted pink))
    (inserted purple)
    (not (inserted red))
    (not (inserted yellow))

    (depends-on blue red)
    (depends-on blue red)
    (depends-on orange blue)
    (depends-on orange blue)
    (depends-on pink orange)
    (depends-on pink orange)
    (depends-on yellow red)
    (depends-on yellow red)
    (depends-on purple red)
    (depends-on purple red)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted orange)
      (inserted pink)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
