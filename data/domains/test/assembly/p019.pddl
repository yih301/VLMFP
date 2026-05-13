(define (problem assembly)
  (:domain assembly)

  (:objects
    orange purple red yellow
  )

  (:init
    (arm-empty)

    (not (is-upright orange))
    (is-upright purple)
    (is-upright red)
    (is-upright yellow)
    (not (inserted orange))
    (not (inserted purple))
    (not (inserted red))
    (inserted yellow)

    (depends-on orange purple)
    (depends-on orange purple)
    (depends-on purple yellow)
    (depends-on purple yellow)
    (depends-on red yellow)
    (depends-on red yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted orange)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
