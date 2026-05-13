(define (problem assembly)
  (:domain assembly)

  (:objects
    brown green purple yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (not (is-upright green))
    (not (is-upright purple))
    (not (is-upright yellow))
    (inserted brown)
    (not (inserted green))
    (not (inserted purple))
    (not (inserted yellow))

    (depends-on yellow green)
    (depends-on yellow green)
    (depends-on purple green)
    (depends-on purple green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted green)
      (inserted purple)
      (inserted yellow)
    )
  )
)
