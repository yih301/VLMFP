(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green purple red yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright green)
    (is-upright purple)
    (is-upright red)
    (is-upright yellow)
    (inserted brown)
    (inserted green)
    (not (inserted purple))
    (inserted red)
    (not (inserted yellow))

    (depends-on purple brown)
    (depends-on purple brown)
    (depends-on green brown)
    (depends-on green brown)
    (depends-on red purple)
    (depends-on red purple)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted purple)
      (inserted red)
      (inserted yellow)
    )
  )
)
