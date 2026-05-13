(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown orange purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright orange)
    (is-upright purple)
    (is-upright red)
    (is-upright yellow)
    (inserted blue)
    (inserted brown)
    (not (inserted orange))
    (not (inserted purple))
    (not (inserted red))
    (inserted yellow)

    (depends-on blue yellow)
    (depends-on blue yellow)
    (depends-on brown yellow)
    (depends-on brown yellow)
    (depends-on orange blue)
    (depends-on orange blue)
    (depends-on purple yellow)
    (depends-on purple yellow)
    (depends-on red orange)
    (depends-on red orange)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted orange)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
