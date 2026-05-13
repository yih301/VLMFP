(define (problem assembly)
  (:domain assembly)

  (:objects
    blue orange purple yellow
  )

  (:init
    (arm-empty)

    (not (is-upright blue))
    (is-upright orange)
    (is-upright purple)
    (is-upright yellow)
    (not (inserted blue))
    (inserted orange)
    (inserted purple)
    (inserted yellow)

    (depends-on blue purple)
    (depends-on blue purple)
    (depends-on orange blue)
    (depends-on orange blue)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted orange)
      (inserted purple)
      (inserted yellow)
    )
  )
)
