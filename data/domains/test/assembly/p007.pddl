(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (is-upright gray)
    (not (is-upright yellow))
    (inserted brown)
    (inserted gray)
    (not (inserted yellow))

    (depends-on brown yellow)
    (depends-on brown yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted yellow)
    )
  )
)
