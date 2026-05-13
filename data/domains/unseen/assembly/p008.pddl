(define (problem assembly)
  (:domain assembly)

  (:objects
    brown gray orange yellow
  )

  (:init
    (arm-empty)

    (is-upright brown)
    (not (is-upright gray))
    (is-upright orange)
    (is-upright yellow)
    (inserted brown)
    (not (inserted gray))
    (inserted orange)
    (inserted yellow)

    (depends-on brown yellow)
    (depends-on brown yellow)
    (depends-on gray orange)
    (depends-on gray orange)
    (depends-on orange yellow)
    (depends-on orange yellow)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted brown)
      (inserted gray)
      (inserted orange)
      (inserted yellow)
    )
  )
)
