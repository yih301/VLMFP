(define (problem assembly)
  (:domain assembly)

  (:objects
    blue brown orange pink yellow
  )

  (:init
    (arm-empty)

    (is-upright blue)
    (is-upright brown)
    (is-upright orange)
    (is-upright pink)
    (is-upright yellow)
    (inserted blue)
    (inserted brown)
    (inserted orange)
    (inserted pink)
    (not (inserted yellow))

    (depends-on brown orange)
    (depends-on brown orange)
    (depends-on orange blue)
    (depends-on orange blue)
    (depends-on yellow brown)
    (depends-on yellow brown)
  )

  (:goal
    (and
      ;; All blocks should be inserted
      (inserted blue)
      (inserted brown)
      (inserted orange)
      (inserted pink)
      (inserted yellow)
    )
  )
)
