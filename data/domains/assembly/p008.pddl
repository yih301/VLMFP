(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown green yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright green)
    (not (is-upright yellow))
    (not (inserted blue))
    (inserted brown)
    (not (inserted green))
    (not (inserted yellow))

    (depends-on brown green)
    (depends-on brown green)
    (depends-on green blue)
    (depends-on green blue)
    (depends-on yellow green)
    (depends-on yellow green)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted green)
      (inserted yellow)
    )
  )
)
